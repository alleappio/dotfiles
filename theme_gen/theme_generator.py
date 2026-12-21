#!/bin/python3
import argparse
import os
import shutil
import tomllib
from pathlib import Path

THEMES_GEN_DIR = Path(__file__).resolve().parent
DEFAULT_MODULES = ("somewm","kitty","neovim","tmux","quickshell","sway",)
MODULE_TARGETS = {
    "kitty": (("kitty/theme.conf", "kitty/theme.conf"),),
    "neovim": (("neovim/theme.lua", "nvim/lua/plugins/theme.lua"),),
    "somewm": (("somewm/theme.lua", "somewm/theme/theme_config.lua"),),
    "sway": (("sway/theme.conf", "sway/theme.conf"),),
    "quickshell": (("quickshell/Theme.qml", "quickshell/Theme/Theme.qml"),),
    "tmux": (("tmux/colors.conf", "tmux/tmux-colors.conf"),),
}
# "alacritty": (("alacritty/theme.toml", "alacritty/theme.toml"),),
    # "foot": (("foot/theme.ini", "foot/theme.ini"),),
    # "gtklock": (("gtklock/style.css", "gtklock/style.css"),),
    # "hypr": (
            #     ("hypr/theme.conf", "hypr/hyprland/theme.conf"),
            #     ("hypr/theme.lua", "hypr/hyprland/theme.lua"),
            # ),
    # "mango": (("mango/theme.toml", "mango/theme.toml"),),


def hex_to_rgb(hex: str) -> str:
    hex = hex.lstrip("#")
    r, g, b = int(hex[0:2], 16), int(hex[2:4], 16), int(hex[4:6], 16)
    return f"{r},{g},{b}"

def check_output_file(file_path):
    path = Path(file_path)

    # Create parent directories if they don't exist
    path.parent.mkdir(parents=True, exist_ok=True)

    # Create the file if it doesn't exist (touch)
    path.touch(exist_ok=True)

    return path

def fill_template(template_file, colors, output_file):
    with open(template_file, "r") as f:
        template = f.read()

    output = template.format_map(colors)

    check_output_file(output_file)
    with open(output_file, "w") as f:
        f.write(output)


def apply_theme(output_dir, modules):
    config_dir = Path.home() / ".config"
    for module in modules:
        print(f"updating {module}...")
        for source, destination in MODULE_TARGETS[module]:
            target = config_dir / destination
            target.parent.mkdir(parents=True, exist_ok=True)
            print(f"{output_dir}/{source}")
            print(f"{target}")
            shutil.copyfile(output_dir / source, target)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("colorscheme")
    parser.add_argument(
        "--apply",
        action="store_true",
        help="apply the generated theme to the default modules",
    )
    parser.add_argument(
        "--module",
        action="append",
        choices=MODULE_TARGETS,
        help="also apply this module; may be repeated",
    )
    parser.add_argument(
        "--exclude-module",
        action="append",
        choices=MODULE_TARGETS,
        help="exclude a module from this run; may be repeated",
    )
    args = parser.parse_args()

    if not args.apply and (args.module or args.exclude_module):
        parser.error("--module and --exclude-module require --apply")
    excluded = set(args.exclude_module or ())
    included = set(args.module or ())
    if excluded & included:
        parser.error("a module cannot be both included and excluded")

    colorscheme_name = args.colorscheme
    if Path(colorscheme_name).name != colorscheme_name:
        parser.error("colorscheme must be a theme name")
    colorscheme_file = THEMES_GEN_DIR / "themes" / f"{colorscheme_name}.toml"
    if not colorscheme_file.is_file():
        parser.error(f"unknown theme: {colorscheme_name}")
    templates_dir = THEMES_GEN_DIR / "templates"
    output_dir = THEMES_GEN_DIR / "outputs" / colorscheme_name

    with open(colorscheme_file, "rb") as f:
        colorscheme = tomllib.load(f)

    colorscheme["primary_color"] = colorscheme[f"{colorscheme["primary_color_name"]}_color"]
    for key in colorscheme:
        if isinstance(colorscheme[key], list):
            colorscheme[key] = "\n".join(colorscheme[key])

    colorscheme_cp = colorscheme.copy()
    for i in colorscheme_cp:
        if i.endswith("_color"):
            colorscheme[f"{i}_strip_hashtag"] = colorscheme[i].lstrip("#")
    del colorscheme_cp

    colors = {
        "scheme_id":          colorscheme_name,
        "scheme_name":        colorscheme_name,
        "background_rgb":          hex_to_rgb(colorscheme["background_color"]),
        "background_alt_rgb":      hex_to_rgb(colorscheme["background_alt_color"]),
        "foreground_rgb":          hex_to_rgb(colorscheme["foreground_color"]),
        "foreground_inactive_rgb": hex_to_rgb(colorscheme["foreground_color"]),
        "red_rgb":                 hex_to_rgb(colorscheme["red_color"]),
        "green_rgb":               hex_to_rgb(colorscheme["green_color"]),
        "yellow_rgb":              hex_to_rgb(colorscheme["yellow_color"]),
        "blue_rgb":                hex_to_rgb(colorscheme["blue_color"]),
        "purple_rgb":              hex_to_rgb(colorscheme["magenta_color"]),
        "accent_rgb":              hex_to_rgb(colorscheme["primary_color"]),
        "hover_rgb":               hex_to_rgb(colorscheme["background_alt_color"]),
    }
    colors = colors | colorscheme
    templates = os.listdir(templates_dir)
    for i in templates:
        a = i.split(".")
        app_name = a[0].split("_")[0]
        extension = a[1]
        template_file = templates_dir / i
        output_file = output_dir / ".".join(["/".join(a[0].split("_")), a[1]])
        fill_template(template_file, colors, output_file)

    if args.apply:
        modules = list(DEFAULT_MODULES)
        for module in args.module or ():
            if module not in modules:
                modules.append(module)
        for module in args.exclude_module or ():
            if module in modules:
                modules.remove(module)
        apply_theme(output_dir, modules)


if __name__ == '__main__':
    main()
