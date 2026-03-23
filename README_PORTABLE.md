# Papyrix Font and Theme Tool Portable

Desktop GUI for two Papyrix tasks:

- convert `TTF` and `OTF` fonts into `.epdfont` folders
- create `.theme` files for `/config/themes/`

The portable package includes a bundled `fontconvert.py`, so it can run without a local `papyrix-reader` repository.

## Files

- `.\PapyrixFontThemeToolPortable.exe` - main executable
- `.\fontconvert.py` - bundled Papyrix font converter
- `.\README.md` - this instruction
- `.\_internal\...` - bundled runtime and required libraries

## Run

Run:

- `.\PapyrixFontThemeToolPortable.exe`

To move the tool to another PC, copy the whole `.\PapyrixFontThemeToolPortable\` folder or use the archive `.\PapyrixFontThemeToolPortable.zip`.

## Dependencies

Portable version on another PC does not require:

- Python
- `freetype-py`
- local `papyrix-reader`

Required:

- Windows x64
- `TTF` or `OTF` fonts to convert

## Notes

- This folder is the working portable package
- The `.\build\...` folder is a temporary PyInstaller build directory and must not be used for launch

## Source

The bundled font converter is based on `scripts/fontconvert.py` from:

- `https://github.com/bigbag/papyrix-reader`
