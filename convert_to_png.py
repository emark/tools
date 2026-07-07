import subprocess
from pathlib import Path

html_dir = Path("/home/maxim/Downloads/check")
VIEWPORT = "600,800"

for html_file in sorted(html_dir.glob("*.html")):
    png_file = html_file.with_suffix(".png")
    subprocess.run([
        "google-chrome", "--headless", "--disable-gpu", "--no-sandbox",
        f"--screenshot={png_file}",
        f"--window-size={VIEWPORT}",
        f"file://{html_file.resolve()}"
    ], check=True, capture_output=True)
    print(f"Converted: {html_file.name} -> {png_file.name}")
