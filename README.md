# Papyrix Font and Theme Tool

AI-assisted Windows GUI for preparing Papyrix reader assets. The application converts `TTF` and `OTF` fonts into Papyrix `.epdfont` folders, creates `.theme` files, and can export both directly into the `config/fonts` and `config/themes` structure of a device SD card.

## Short Description

English:

Papyrix Font and Theme Tool is an AI-assisted Windows utility for converting desktop fonts into Papyrix-compatible `.epdfont` packages and creating `.theme` files through a graphical interface.

Русский:

Papyrix Font and Theme Tool — это Windows-утилита с графическим интерфейсом для конвертации шрифтов `TTF/OTF` в `.epdfont` и создания `.theme` файлов для Papyrix. Проект подготовлен и опубликован при участии ИИ.

## Features

- Convert regular, bold, and italic fonts
- Generate a single size or the standard `12`, `14`, `16`, `18` point sets
- Enable optional `2-bit` grayscale output
- Include Thai, Arabic, and Hebrew glyph ranges
- Create `.theme` files for Papyrix
- Export fonts and themes directly into an SD card folder structure
- Build a portable Windows package that runs without Python

## Source And Credits

The bundled `fontconvert.py` is based on `scripts/fontconvert.py` from the following project:

- [bigbag/papyrix-reader](https://github.com/bigbag/papyrix-reader)

## AI Disclosure

- The GUI application, packaging, documentation, and publication materials in this repository were created with AI assistance.

## Project Files

- `papyrix_font_theme_gui.py` - main Tkinter GUI
- `fontconvert.py` - bundled Papyrix font converter
- `requirements.txt` - Python dependency list for source mode
- `Start-PapyrixFontThemeTool.cmd` - Windows launcher for source mode
- `Build-PapyrixFontThemeTool.cmd` - build script for the portable package
- `README_PORTABLE.md` - release package readme copied into the portable build

## Dependencies

Source mode:

- Python `3.12+`
- Tkinter
- `freetype-py`

Build-time only:

- `pyinstaller`

Portable release on another PC:

- no Python installation required
- no `freetype-py` installation required
- no local `papyrix-reader` checkout required
- only Windows `x64` and the font files you want to convert

Install source dependencies:

```powershell
python -m pip install -r .\requirements.txt
```

Install the build dependency:

```powershell
python -m pip install pyinstaller
```

## Run From Source

Double-click:

- `Start-PapyrixFontThemeTool.cmd`

Or use a terminal:

```powershell
python .\papyrix_font_theme_gui.py
```

## Fonts Tab

Fill in:

- optional `External repo`
- `Family name`
- `Regular font`
- optional `Bold font`
- optional `Italic font`
- `Output dir`

Options:

- `2-bit grayscale`
- `Generate 12, 14, 16, 18pt`
- `Single size`
- `Thai glyphs`
- `Arabic glyphs`
- `Hebrew glyphs`

The app prefers the bundled `fontconvert.py` from its own folder. If it is missing, the `External repo` field can still point to a local `papyrix-reader` checkout.

## Themes Tab

Use it to:

- choose the directory with generated font folders
- create a theme filename and display name
- configure colors and layout
- assign reader fonts for small, medium, and large text sizes
- save the `.theme` file
- export the selected theme and font folders directly into the SD card structure

Theme filename rules follow the Papyrix documentation:

- only letters, digits, hyphens, and underscores
- extension must be `.theme`

## Build Portable Package

```powershell
.\Build-PapyrixFontThemeTool.cmd
```

The build output is created in:

- `dist\PapyrixFontThemeToolPortable\`
- `dist\PapyrixFontThemeToolPortable.zip`

The portable folder can be copied to another Windows `x64` PC and launched directly from `PapyrixFontThemeToolPortable.exe`.
