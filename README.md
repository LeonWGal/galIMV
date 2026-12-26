<h1 align="center">galIMV 2.0.0</h1>

<p align="center">Gallery edition · C++ / Qt Quick<br /><strong>English</strong> · <a href="README.ru.md">Русский</a></p>

![galIMV · Obsidian · Cyan](docs/screenshots/readme/en/gallery-dark.png)

<p align="center">
  <img src="docs/assets/badges/cpp.svg" alt="C++20" height="26" />
  <img src="docs/assets/badges/qt-qml.svg" alt="Qt 6.8 and QML" height="26" />
  <img src="docs/assets/badges/cmake.svg" alt="CMake 3.21 or later" height="26" />
  <img src="docs/assets/badges/windows.svg" alt="Windows" height="26" />
  <img src="docs/assets/badges/locales.svg" alt="20 interface languages" height="26" />
  <img src="docs/assets/badges/license.svg" alt="MIT license" height="26" />
</p>
<p align="center">
  <img src="docs/assets/badges/a1111.svg" alt="Automatic1111 parameter text" height="26" />
  <img src="docs/assets/badges/comfyui.svg" alt="ComfyUI graphs" height="26" />
  <img src="docs/assets/badges/novelai.svg" alt="NovelAI JSON" height="26" />
</p>

Explore AI image collections and read the prompts and generation metadata stored in your files. Open a folder, narrow down the gallery, and inspect an image without leaving the grid.

## Start with a collection

**Windows x64 · 2.0.0** · [EXE](https://github.com/LeonWGal/galIMV/releases/download/v2.0.0/galIMV-2.0.0-Windows-x64-Portable.exe) · [ZIP](https://github.com/LeonWGal/galIMV/releases/download/v2.0.0/galIMV-2.0.0-Windows-x64-Portable.zip) · [SHA-256](https://github.com/LeonWGal/galIMV/releases/download/v2.0.0/SHA256SUMS.txt)

1. Run `galIMV-2.0.0-Windows-x64-Portable.exe`, or extract the ZIP and open `galIMV.exe` from its `galIMV` folder.
2. Select **Open** (`Ctrl+O`) and choose an image folder. The gallery scans it in the background.
3. Select a thumbnail. Its preview, prompt, and available generation details appear in the inspector.

## Find the image you need

Use the workspace to:

- **Browse a collection.** Use the masonry gallery, sorting, grouping, and multiple selection.
- **Filter with tags.** Search prompts and tags; use tag categories and the exclude field to narrow the results.
- **Keep context.** Resize or hide the inspector while continuing to browse the grid.

## Read the generation details

Inspect positive and negative prompts, model names, image dimensions, and the generation parameters present in the file. Copy prompts from the inspector.

<p align="center"><img src="docs/screenshots/readme/en/metadata.png" alt="Prompts and generation details in the galIMV inspector" /></p>

The parser reads PNG text chunks, Automatic1111-style parameter text, ComfyUI API graphs, NovelAI prompt JSON, and companion `.txt` files. Available fields depend on what the image contains.

## Make the workspace yours

Choose from 12 Lobe accents and eight pairs of undertones. The first screenshot pairs Obsidian with Cyan. The one below pairs Faded paper with Orange. Glass follows the undertone. You can turn glass and Aurora on or off independently.

![galIMV · Faded paper · Orange](docs/screenshots/readme/en/gallery-light.png)

![Material undertones and accent colors in galIMV settings](docs/screenshots/readme/en/appearance.png)

## Useful shortcuts

These shortcuts cover the main actions:

| Shortcut | Action |
| --- | --- |
| `Ctrl+O` | Open a folder |
| `Ctrl+F` | Focus search |
| `B / I` | Toggle the left panel / inspector |
| `Ctrl+A` | Select all images |
| `Ctrl+,` | Open settings |
| `Space` | Preview the selected image |

## Build from source

You need a Qt-compatible C++20 compiler, Qt 6.8+, CMake 3.21+, Ninja, and zlib. Include Qt Quick, Quick Controls, Quick Dialogs, Concurrent, and Qt Test in the Qt SDK. Add Qt and compiler tools to `PATH`.

From the project folder, run:

```powershell
cmake -S . -B build -G Ninja `
  -DCMAKE_BUILD_TYPE=Release `
  "-DCMAKE_PREFIX_PATH=QT_PREFIX" "-DZLIB_ROOT=ZLIB_PREFIX"
cmake --build build
cmake --install build --prefix dist
```

Replace `QT_PREFIX` with your Qt SDK directory and `ZLIB_PREFIX` with the directory containing zlib headers and libraries. The installed application is `dist/bin/galIMV.exe`.

## Files and documentation

The application reads local images. Settings and cache are in `%LOCALAPPDATA%/LeonWGal/galIMV`; temporary files are in `%TEMP%/LeonWGal/galIMV`.

See the [shared interface guide](docs/shared-ui.md) for icons, palettes, component sizes, and checks.

Open a test image and confirm that its preview and metadata appear in the inspector. Then select your theme and interface language.

---

**LeonWGal** · [MIT license](LICENSE)
