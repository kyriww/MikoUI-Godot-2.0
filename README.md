# Miko.UI (Godot) 2.0
*All-in-one UI asset for **Godot 4***


## Content

- [About](#about)
- [Installation](#installation)
- [How To Use](#how-to-use)
- [Credit](#credit)
- [Image Showcase](#image-showcase)


## About

Miko.UI 2.0 is an all-in-one asset for Godot 4, that allows you to add all essential UI and systems (main menu, settings, saves, etc) in several clicks. 
It has:
- Main Menu
- Pause Menu, that adds automatically onto all non-main scenes
- Settings (resolution, gamma, saturation, contrast, volume, controls, etc)
- Save system (based on PackedScene)
- Custom loading screen
- Toast messages
- Closed Captions

*Note that this is version 2.0*

## Installation

To install Miko.UI, you either need to follow these steps, or create your project based on project from this repo.

1. Add `res://addons/miko.ui/addon/scripts/managers/miko.gd` to Globals and enable it.
2. Enable Miko.UI in Addons.
3. Add `res://addons/miko.ui/addon/ui/menus/main_menu.tscn` to your main menu scene - it is a full UI template for main menu. Additionally, you can turn off the watermark by clicking the checkbox in inspector.
4. Next, you need to set up langs and levels. Make sure that the plugin is enabled, and then create two files of types MikoConfigLangs and MikoConfigLevels.
5. In MikoConfigLangs files, create languages you want to be available to switch between. If you have only one languages, you can add only one entry.
6. In MikoConfigLevels, create new entry of type MikoConfigLevel. Fill title, add the image and attach scene.
7. Navigate to Project Settings, and search for "Miko.UI". There, you will find two fields. Insert your config files locations in there.
8. Make sure you have an audiobus so volume setting could work.

**Done!**

## How To Use

### Toast Messages
To show a toast message, either Alert or Info, use `Miko.info(string)` and `Miko.alert(string)` accordingly.

### Closed Captions
To show a Closed Caption, for example when something with sound happened, you need to use `Miko.show_caption(text: String)`

Also, the base translation for the UI is located in `res://addons/miko.ui/addon/base.en.translation`

## Credit
- [QiNuoTu](https://github.com/QiNuoTu) - carousel container.


## Image Showcase

![Main Menu](screenshots/1.png)
![Settings at Video](screenshots/2.png)
![Settings at Input](screenshots/3.png)
![Load Save Menu](screenshots/4.png)
![Level Select Menu](screenshots/5.png)
![Pause Menu](screenshots/6.png)
