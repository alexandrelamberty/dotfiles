# Zathura Configuration

This directory contains configuration files for Zathura, a lightweight and highly customizable document viewer.

## Requirements

This configuration is deployed from the parent dotfiles project with
[GNU Stow](https://www.gnu.org/software/stow/).

## Installation

List `config/zathura` in the profile, or run `stow --dir=config zathura` from the
repository root.

This script will back up any existing `.config/zathura` directory in your home directory, remove it, and then create a new symbolic link to the configuration files in this directory.

## Structure

The main configuration files are stored in the `.config/zathura` directory, which is placed in the user's home directory. This directory contains settings for various document formats supported by Zathura.

1. `zathurarc`: The main configuration file for Zathura.
2. `pdf-mupdf.conf`: Configuration specific to PDF documents using the MuPDF backend.
3. `ps-poppler.conf`: Configuration specific to PostScript documents using the Poppler backend.
4. `djvu-gtk.conf`: Configuration specific to DjVu documents using the GTK backend.
5. `cbz.conf`: Configuration specific to CBZ (Comic Book Zip) files.
6. `epub.conf`: Configuration specific to EPUB documents.
7. `synctex.conf`: Configuration for SyncTeX support.
8. `plugins/`: Directory containing additional plugins for Zathura.
9. `scripts/`: Directory containing custom scripts for Zathura.
10. `colors/`: Directory containing color schemes for Zathura.

## References

- <https://wiki.archlinux.org/index.php/Zathura>
- <https://pwmt.org/projects/zathura/>
