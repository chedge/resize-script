This is a simple resizing script meant to resize all images in a given directory, and also convert them to jpg

The intended use is by using an external script (or on macOS, a .command file) that sources this script. The script will pull the desired horizontal resolution from the calling filename, e.g. resize_1024.command. Note that the calling file must have the format text_number.extension

The calling resize command should have a colocated directory called "Input" with the images to be resized inside. The resulting images will be put into a new directory called "Output"

Example calling resize command:

```
#!/usr/bin/env bash

source "path/to/resize.sh"_
```
