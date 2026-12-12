import sys
from pathlib import Path
import webview

def resource_path(name):
    if getattr(sys, "frozen", False) and hasattr(sys, "_MEIPASS"):
        return Path(sys._MEIPASS) / name
    return Path(__file__).resolve().parent / name

def main():
    page = resource_path("index.html")
    webview.create_window(
        "Momentum — Personal Command Center",
        page.as_uri(),
        width=1440,
        height=920,
        min_size=(900, 650),
        background_color="#f4f3ed"
    )
    webview.start()

if __name__ == "__main__":
    main()
