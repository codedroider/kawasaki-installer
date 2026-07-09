#!/bin/bash

for arg in "$@"
do
    case $arg in
        -dir=*)
        TARGET_DIR="${arg#*=}"
        shift
        ;;
    esac
done

if [ -z "$TARGET_DIR" ]; then
    echo "Error: Directory not specified. Example: $0 -dir=/path/to/folder"
    exit 1
fi

if [ ! -d "$TARGET_DIR" ]; then
    echo "Error: Directory '$TARGET_DIR' does not exist."
    exit 1
fi

echo "Searching for .apk files in: $TARGET_DIR"

cd "$TARGET_DIR" || exit 1

count=0
for apk in *.apk; do
    [ -e "$apk" ] || continue
    
    echo "----------------------------------------"
    echo "Installing: $apk..."
    
    adb install -r "$apk"
    
    if [ $? -eq 0 ]; then
        echo "Success: $apk"
        ((count++))
    else
        echo "Failed: $apk"
    fi
done

echo "----------------------------------------"
echo "Done! Total installed: $count"