# Icône

`app-icon.svg` est la source de l'icône (grain de café, provisoire). Pour régénérer les images utilisées par Xcode (1024 × 1024 sans transparence, et les tailles du Mac) :

```sh
D=../ChcuCafe/Assets.xcassets/AppIcon.appiconset
rsvg-convert -w 1024 -h 1024 app-icon.svg | magick - -background "#3B2314" -alpha remove -alpha off $D/AppIcon.png
for s in 16 32 64 128 256 512; do magick $D/AppIcon.png -resize ${s}x${s} $D/mac-$s.png; done
```

(`brew install librsvg imagemagick` si besoin.)
