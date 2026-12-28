"""Optional Open-Meteo line for the Aurora Fastfetch preset on macOS."""

import json
import os
from pathlib import Path
import subprocess
import sys
import time

CONDITIONS = [
    (0, "Clear"), (1, "Mostly clear"), (2, "Partly cloudy"), (3, "Overcast"),
    (48, "Fog"), (55, "Drizzle"), (57, "Freezing drizzle"), (65, "Rain"),
    (67, "Freezing rain"), (77, "Snow"), (82, "Rain showers"),
    (86, "Snow showers"), (99, "Thunderstorm"),
]


def render(data):
    temp = float(data["temperature_2m"])
    code = int(data["weather_code"])
    if not -80 < temp < 65:
        raise ValueError("Invalid temperature")
    description = next((name for limit, name in CONDITIONS if code <= limit), "")
    return f"{temp:.0f}°C  {description}".rstrip()


def main():
    coords = os.getenv("AURORA_COORDS")
    if not coords:
        return
    lat, lon = map(float, coords.split(","))
    if not (-90 <= lat <= 90 and -180 <= lon <= 180):
        return
    folder = Path.home() / "Library/Caches/aurora-fastfetch"
    folder.mkdir(parents=True, exist_ok=True)
    cache = folder / f"{lat}_{lon}.json"
    lock = cache.with_suffix(".lock")

    if sys.argv[1:] == ["--refresh"]:
        url = (f"https://api.open-meteo.com/v1/forecast?latitude={lat}&longitude={lon}"
               "&current=temperature_2m,weather_code")
        raw = subprocess.check_output(["/usr/bin/curl", "-qfsS", "--max-time", "6", url])
        current = json.loads(raw)["current"]
        render(current)
        lock.write_text(json.dumps(current))
        lock.replace(cache)
        return

    try:
        age = time.time() - cache.stat().st_mtime
        result = render(json.loads(cache.read_text()))
    except (OSError, ValueError, TypeError, KeyError):
        age = float("inf")
    if age < 7200:
        status = result if age < 900 else result + " · cached"
        print(status + " · Open-Meteo")
    else:
        print("Updating… · Open-Meteo")
    if age >= 900:
        # Keep terminal startup independent of the network. Retry failures after a minute.
        if lock.exists() and time.time() - lock.stat().st_mtime > 60:
            lock.unlink()
        try:
            lock.touch(exist_ok=False)
        except FileExistsError:
            return
        subprocess.Popen([sys.executable, __file__, "--refresh"], start_new_session=True,
                         stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                         stderr=subprocess.DEVNULL)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, TypeError, KeyError, subprocess.CalledProcessError):
        pass
