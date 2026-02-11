for files in ~/Gits/ThemeChanger/themes/*
do
    mv $files/*.png $files/$(basename "$files").png
done
