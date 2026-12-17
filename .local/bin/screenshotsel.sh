#!/bin/sh
maim -s | tee ~/Pictures/Screenshots/$(date +%F-%H_%M_%S).png | xclip -selection clipboard -t image/png
