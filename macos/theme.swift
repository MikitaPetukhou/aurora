import Foundation
import AppKit

let fm = FileManager.default
let source = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
let testing = CommandLine.arguments.dropFirst() == ["test"]
let library = testing ? fm.temporaryDirectory.appendingPathComponent(UUID().uuidString)
                      : fm.homeDirectoryForCurrentUser.appendingPathComponent("Library")
let base = library.appendingPathComponent("Application Support/Aurora Night")
let backup = base.appendingPathComponent("restore.plist")
let palette = "Aurora Night.clr"
let originalIcons = ["Aurora","Code","Documents","Downloads","Archive","Sakura"].map { $0 + ".icns" }
let additions = ["Desktop","Movies","Applications","Public"].map { $0 + ".icns" }
let icons = originalIcons + additions
let files = [palette] + icons
func target(_ name: String) -> URL {
    name == palette ? library.appendingPathComponent("Colors/" + name)
                    : base.appendingPathComponent("Folders/" + name)
}
func exists(_ url: URL) -> Bool {
    fm.fileExists(atPath:url.path) || (try? fm.destinationOfSymbolicLink(atPath:url.path)) != nil
}
struct Failure: Error, CustomStringConvertible {
    let description: String
    init(_ message: String) { description = message }
}
typealias Settings = [String: NSObject]
let theme: Settings = [
    "AppleInterfaceStyle": "Dark" as NSString,
    "AppleInterfaceStyleSwitchesAutomatically": false as NSNumber,
    "AppleAccentColor": 4 as NSNumber,
    "AppleHighlightColor": "0.560784 0.733333 0.831373 Other" as NSString
]
var mock: Settings = ["AppleAccentColor": 6 as NSNumber, "AppleInterfaceStyleSwitchesAutomatically": true as NSNumber]
func read(_ key: String) -> NSObject? {
    if testing { return mock[key] }
    return CFPreferencesCopyValue(key as CFString, kCFPreferencesAnyApplication,
                                  kCFPreferencesCurrentUser, kCFPreferencesAnyHost) as? NSObject
}
func apply(_ values: Settings, keys: [String]) throws {
    if keys.isEmpty { return }
    for key in keys {
        if testing { mock[key] = values[key] }
        else {
            CFPreferencesSetValue(key as CFString, values[key], kCFPreferencesAnyApplication,
                                  kCFPreferencesCurrentUser, kCFPreferencesAnyHost)
        }
    }
    if !testing && !CFPreferencesSynchronize(kCFPreferencesAnyApplication, kCFPreferencesCurrentUser, kCFPreferencesAnyHost) {
        throw Failure("Could not save preferences. Run restore.sh to retry recovery.")
    }
    for key in keys where read(key) != values[key] { throw Failure("Could not update " + key) }
}
func loadBackup() throws -> (Settings, Settings, [String:Data]) {
    guard exists(backup) else { throw Failure("No Aurora backup found.") }
    let raw = try PropertyListSerialization.propertyList(from: Data(contentsOf:backup), format:nil)
    guard let state = raw as? [String:Any], let old = state["before"] as? Settings,
          let installed = state["after"] as? Settings, let assets = state["assets"] as? [String:Data],
          [Set(files), Set([palette] + originalIcons)].contains(Set(assets.keys)), Set(installed.keys) == Set(theme.keys)
    else { throw Failure("Invalid backup. No changes made.") }
    return (old, installed, assets)
}
func addIcons() throws {
    let (old, installed, assets) = try loadBackup()
    if assets.count == files.count { print("Icon set already up to date."); return }
    var updated = assets
    for name in additions {
        guard !exists(target(name)) else { throw Failure("Already exists: " + target(name).path) }
        updated[name] = try Data(contentsOf:source.appendingPathComponent("folders/" + name))
    }
    let data = try PropertyListSerialization.data(fromPropertyList:["before":old,"after":installed,"assets":updated],format:.binary,options:0)
    var written = [String]()
    do {
        for name in additions {
            try updated[name]!.write(to:target(name),options:.withoutOverwriting)
            written.append(name)
        }
        try data.write(to:backup,options:.atomic)
    } catch {
        for name in written where (try? Data(contentsOf:target(name))) == updated[name] {
            try fm.removeItem(at:target(name))
        }
        throw error
    }
    print("Added:",written.joined(separator:", "))
}
func restore() throws {
    let (old, installed, assets) = try loadBackup()
    var keys = [String]()
    for key in installed.keys {
        if read(key) == installed[key] { keys.append(key) }
        else if read(key) != old[key] { print("Keeping changed setting:",key) }
    }
    try apply(old,keys:keys)
    for name in assets.keys where exists(target(name)) {
        let url = target(name)
        if try url.resourceValues(forKeys:[.isRegularFileKey]).isRegularFile == true,
           try Data(contentsOf:url) == assets[name] {
            try fm.removeItem(at:url)
        } else { print("Keeping changed file:",url.path) }
    }
    try fm.removeItem(at:backup)
    print("Aurora settings restored.")
}
func install(dryRun: Bool = false) throws {
    guard !exists(backup) else { throw Failure("Aurora already has a backup. Run restore.sh first.") }
    var assets = [String:Data]()
    for name in files {
        guard !exists(target(name)) else { throw Failure("Already exists: " + target(name).path) }
        assets[name] = try Data(contentsOf:source.appendingPathComponent((name == palette ? "colors/" : "folders/") + name))
    }
    var before = Settings()
    for key in theme.keys.sorted() {
        before[key] = read(key)
        print(key, before[key]?.description ?? "(unset)", "→", theme[key]!)
    }
    print("Palette:",target(palette).path)
    print(icons.count, "icons:",target(icons[0]).deletingLastPathComponent().path)
    print("Optional Aurora Ice pointer: ./macos/install.sh --cursor-only (guided setup)")
    if dryRun { return }
    let data = try PropertyListSerialization.data(fromPropertyList:["before":before,"after":theme,"assets":assets],format:.binary,options:0)
    for dir in Set([base] + files.map { target($0).deletingLastPathComponent() }) {
        try fm.createDirectory(at:dir,withIntermediateDirectories:true)
    }
    try data.write(to:backup,options:.withoutOverwriting)
    do {
        for name in files { try assets[name]!.write(to:target(name),options:.withoutOverwriting) }
        try apply(theme,keys:Array(theme.keys))
    } catch {
        try restore()
        throw error
    }
    print("Installed. Backup:",backup.path)
}
func test() throws {
    defer { try? fm.removeItem(at:library) }
    let original = mock
    try install(dryRun:true)
    precondition(!exists(library) && mock == original)
    try install()
    precondition(mock == theme && files.allSatisfy { exists(target($0)) })
    do { try install(); fatalError("Reinstall allowed") } catch is Failure {}
    try restore()
    precondition(mock == original && files.allSatisfy { !exists(target($0)) })
    try install()
    mock["AppleAccentColor"] = 2 as NSNumber
    try Data("edited".utf8).write(to:target(palette))
    try restore()
    precondition(mock["AppleAccentColor"] == 2 as NSNumber && exists(target(palette)))
    do { try install(); fatalError("Collision allowed") } catch is Failure {}
    try fm.removeItem(at:target(palette))
    mock = original
    for upgrade in [false,true] {
        try install()
        let (old, installed, assets) = try loadBackup()
        let legacy = assets.filter { !additions.contains($0.key) }
        let data = try PropertyListSerialization.data(fromPropertyList:["before":old,"after":installed,"assets":legacy],format:.binary,options:0)
        try data.write(to:backup)
        for name in additions { try fm.removeItem(at:target(name)) }
        if upgrade {
            try addIcons()
            try addIcons()
            precondition(files.allSatisfy { exists(target($0)) })
        }
        try restore()
        precondition(mock == original && files.allSatisfy { !exists(target($0)) })
    }
    print("Tests passed.")
}
do {
    switch Array(CommandLine.arguments.dropFirst()) {
    case ["install","--cursor-only"], ["install","--cursor-only","--dry-run"]:
        print("Aurora Ice · Accessibility → Display → Pointer")
        print("Choose RGB Sliders → sRGB. Fill: A4CFE6 (Ice). Outline: 080F16 (Night).")
        print("Note your current colors first. Reset Colors restores the system defaults.")
        if !CommandLine.arguments.contains("--dry-run") {
            guard NSWorkspace.shared.open(URL(string:"x-apple.systempreferences:com.apple.preference.universalaccess?Seeing_Display")!)
            else { throw Failure("Open System Settings → Accessibility → Display manually.") }
        }
        exit(0)
    case ["install","--add-icons"]: try addIcons(); exit(0)
    case ["test"]: try test()
    case ["install"]: try install()
    case ["install","--dry-run"]: try install(dryRun:true)
    case ["restore"]: try restore()
    default: throw Failure("Use install.sh [--cursor-only | --add-icons] [--dry-run] or restore.sh")
    }
    if !testing && !CommandLine.arguments.contains("--dry-run") {
        print("Log out and back in to refresh the appearance.")
    }
} catch {
    fputs("Aurora: \(error)\n",stderr)
    exit(1)
}
