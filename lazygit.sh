#!/bin/bash

# This script adds all files in the wiki folder of my joffreylgt.github.io project,
# commit them and push them all.
# It is created as a lazy way to send all modification to the server.

cd /Users/joffrey/Personal/Projects/joffreylgt.github.io.wiki
git add .
git commit -a -m "Update wiki with my newest notes"
git push

