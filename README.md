This is a simple resizing script meant to resize all images in a given directory, and also convert them to a given format, or jpg by default

The intended use is by using an external script (or on macOS, a .command file) that sources this script. The script will pull the desired horizontal resolution from the calling filename, e.g. resize_1024.command. Note that the calling file must have the format text_number.extension, or text_number_format.extension. Typically this will take the form of something like `resize_1024_webp.command` when used as a macOS command script. If no format is specified, it will by default convert to jpg

The calling resize command should have a colocated directory called "Input" with the images to be resized inside, and another directory "Output" for the resulting images

Example calling resize command:

```
#!/usr/bin/env bash

source "path/to/resize.sh"
```
