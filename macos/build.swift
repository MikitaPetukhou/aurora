import AppKit

let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
let json = try Data(contentsOf: root.appendingPathComponent("../palette/aurora-night.json"))
let palette = try JSONDecoder().decode([String:String].self, from: json)
func color(_ key: String, _ alpha: CGFloat = 1) -> NSColor {
    let n = Int(palette[key]!.dropFirst(), radix: 16)!
    return NSColor(srgbRed: CGFloat(n >> 16)/255, green: CGFloat(n >> 8 & 255)/255,
                   blue: CGFloat(n & 255)/255, alpha: alpha)
}
let file = root.appendingPathComponent("colors/Aurora Night.clr")
let keys = ["abyss","night","midnight","slate","storm","mist","aurora","ice","snow","frost","pine","sakura","lavender"]
precondition(Set(keys) == Set(palette.keys))
func paletteMatches() -> Bool {
    guard let saved = NSColorList(name:"Aurora Night", fromFile:file.path),
          saved.allKeys == keys.map({ $0.capitalized }) else { return false }
    return keys.allSatisfy { saved.color(withKey:$0.capitalized) == color($0) }
}
if !paletteMatches() {
    // An installed list with the same name can be read-only.
    let list = NSColorList(name: "")
    for key in keys { list.setColor(color(key), forKey:key.capitalized) }
    try list.write(to:file)
    precondition(paletteMatches())
}

let names = ["Aurora","Code","Documents","Downloads","Archive","Sakura","Desktop","Movies","Applications","Public"]
func draw(_ index: Int) {
    func panel(_ rect: NSRect, _ radius: CGFloat, _ top: String, _ bottom: String) {
        let path = NSBezierPath(roundedRect: rect, xRadius: radius, yRadius: radius)
        NSGradient(starting: color(bottom), ending: color(top))!.draw(in: path, angle: 90)
        color("ice", 0.6).setStroke()
        path.lineWidth = 5
        path.stroke()
    }
    let back = NSBezierPath()
    back.move(to: NSPoint(x: 54,y: 260))
    back.line(to: NSPoint(x: 54,y: 822))
    back.curve(to: NSPoint(x: 146,y: 914), controlPoint1: NSPoint(x: 54,y: 877), controlPoint2: NSPoint(x: 91,y: 914))
    back.line(to: NSPoint(x: 351,y: 914))
    back.curve(to: NSPoint(x: 575,y: 813), controlPoint1: NSPoint(x: 435,y: 914), controlPoint2: NSPoint(x: 475,y: 813))
    back.line(to: NSPoint(x: 878,y: 813))
    back.curve(to: NSPoint(x: 970,y: 721), controlPoint1: NSPoint(x: 933,y: 813), controlPoint2: NSPoint(x: 970,y: 776))
    back.line(to: NSPoint(x: 970,y: 260))
    back.close()
    NSGradient(starting: color("storm"), ending: color("aurora"))!.draw(in: back, angle: 90)
    panel(NSMakeRect(88, 350, 848, 403), 55, "ice", "mist")
    panel(NSMakeRect(44, 104, 936, 612), 94, "storm", "night")
    let accent = color(index == 5 ? "sakura" : "ice")
    accent.set()
    func line(_ points: [(CGFloat,CGFloat)]) {
        let path = NSBezierPath()
        path.lineWidth = 30
        path.lineCapStyle = .round
        path.lineJoinStyle = .round
        for (i,p) in points.enumerated() {
            let pt = NSPoint(x:p.0,y:p.1)
            if i == 0 { path.move(to: pt) } else { path.line(to: pt) }
        }
        path.stroke()
    }
    func frame(_ box: NSRect, radius: CGFloat) {
        let path = NSBezierPath(roundedRect: box, xRadius: radius, yRadius: radius)
        path.lineWidth = 30
        path.stroke()
    }
    switch index {
    case 0:
        line([(290,304),(459,526),(560,391),(617,463),(734,304)])
        line([(405,454),(453,435),(501,467)])
        NSBezierPath(ovalIn: NSMakeRect(565,505,85,85)).fill()
    case 1:
        line([(412,503),(305,410),(412,317)])
        line([(612,503),(719,410),(612,317)])
        line([(554,548),(470,272)])
    case 2:
        line([(400,264),(400,556),(550,556),(624,482),(624,264),(400,264)])
        line([(550,556),(550,482),(624,482)])
        for y: CGFloat in [404,342] { line([(462,y),(561,y)]) }
    case 3:
        line([(512,555),(512,343)])
        line([(410,443),(512,341),(614,443)])
        line([(343,328),(343,265),(681,265),(681,328)])
    case 4:
        line([(346,538),(678,538),(678,463),(346,463),(346,538)])
        line([(372,463),(372,282),(652,282),(652,463)])
        line([(473,388),(551,388)])
    case 5:
        for i in 0..<5 {
            var t = AffineTransform()
            t.translate(x:512,y:410)
            t.rotate(byDegrees: CGFloat(i)*72)
            let petal = NSBezierPath(ovalIn: NSMakeRect(-55,29,110,148))
            petal.transform(using: t)
            petal.fill()
        }
        color("snow").setFill()
        NSBezierPath(ovalIn: NSMakeRect(490,388,44,44)).fill()
    case 6: // Desktop
        frame(NSMakeRect(321,336,382,222), radius: 25)
        line([(512,336),(512,265)])
        line([(435,265),(589,265)])
    case 7: // Movies
        frame(NSMakeRect(330,271,364,278), radius: 24)
        line([(330,467),(694,467)])
        for x: CGFloat in [386,486,586] { line([(x,467),(x+50,549)]) }
        let play = NSBezierPath()
        play.move(to: NSPoint(x:475,y:425))
        play.line(to: NSPoint(x:571,y:369))
        play.line(to: NSPoint(x:475,y:313))
        play.close()
        play.fill()
    case 8: // Applications
        for x: CGFloat in [366,536] {
            for y: CGFloat in [264,434] {
                frame(NSMakeRect(x,y,122,122), radius: 29)
            }
        }
    case 9: // Public
        for (x,y,r) in [(451.0,475.0,68.0),(620.0,461.0,53.0)] {
            let head = NSBezierPath(ovalIn:NSMakeRect(x-r,y-r,2*r,2*r))
            head.lineWidth = 30
            head.stroke()
        }
        let shoulders = NSBezierPath()
        shoulders.lineWidth = 30
        shoulders.lineCapStyle = .round
        shoulders.move(to:NSPoint(x:310,y:277))
        shoulders.curve(to:NSPoint(x:592,y:277),controlPoint1:NSPoint(x:310,y:399),controlPoint2:NSPoint(x:592,y:399))
        shoulders.move(to:NSPoint(x:610,y:359))
        shoulders.curve(to:NSPoint(x:716,y:285),controlPoint1:NSPoint(x:671,y:359),controlPoint2:NSPoint(x:716,y:332))
        shoulders.stroke()
    default: preconditionFailure("Missing folder artwork")
    }
}

func render(_ pixels: Int, _ columns: Int = 1, _ rows: Int = 1, index: Int = 0) -> Data {
    let bitmap = NSBitmapImageRep(bitmapDataPlanes:nil, pixelsWide:pixels*columns, pixelsHigh:pixels*rows,
        bitsPerSample:8, samplesPerPixel:4, hasAlpha:true, isPlanar:false, colorSpaceName:.deviceRGB,
        bytesPerRow:0, bitsPerPixel:0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)!
    let ctx = NSGraphicsContext.current!.cgContext
    if columns * rows > 1 {
        color("midnight").setFill()
        NSRect(origin:.zero,size:bitmap.size).fill()
    }
    for i in 0..<(columns*rows) {
        ctx.saveGState()
        ctx.translateBy(x:CGFloat(i%columns*pixels),y:CGFloat((rows-1-i/columns)*pixels))
        let scale = CGFloat(pixels)/1024
        ctx.scaleBy(x:scale,y:scale)
        if columns * rows > 1 { ctx.translateBy(x:102,y:102); ctx.scaleBy(x:0.8,y:0.8) }
        draw(index+i)
        ctx.restoreGState()
    }
    NSGraphicsContext.restoreGraphicsState()
    return bitmap.representation(using:.png,properties:[:])!
}
// Each ICNS entry includes its four-byte type and big-endian size.
func chunk(_ type: String, _ data: Data) -> Data {
    var length = UInt32(data.count + 8).bigEndian
    return Data(type.utf8) + withUnsafeBytes(of: &length) { Data($0) } + data
}
for (i,name) in names.enumerated() {
    var entries = Data()
    for (type,size) in [("icp4",16),("icp5",32),("icp6",64),("ic07",128),("ic08",256),
                        ("ic09",512),("ic10",1024),("ic11",32),("ic12",64),("ic13",256),("ic14",512)] {
        entries += chunk(type, render(size,index:i))
    }
    let output = root.appendingPathComponent("folders/\(name).icns")
    try chunk("icns",entries).write(to:output)
    precondition(NSImage(contentsOf:output)?.isValid == true)
}
try render(224,5,2).write(to:root.appendingPathComponent("preview.png"))
