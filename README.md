# FISH ＜＞＜ GALLERY

Static image gallery hosted on GitHub Pages at https://gallery.theziver.com.

## Adding and deleting images

- Put images in one of the top-level folders. Supported extensions: jpg, jpeg, png, gif, webp, bmp, svg.
- To delete an image, rename it to `DELETE_<original name>` and push to `main`. CI removes the file and its thumbnail.
- Files over 100 KB get a `.webp` thumbnail when ImageMagick is available.

## Updating locally

Requirements: Node.js, and ImageMagick (recommended) or .NET for compression.

Run `RUN.bat`. It compresses images, converts `.jpeg` to `.jpg` unless a same-named `.jpg` already exists, makes thumbnails, and regenerates `manifest.js`.

Pushing to `main` also runs the manifest workflow in GitHub Actions.

New submissions are handled on https://database.theziver.com/files and reviewed at https://database.theziver.com/admin.
