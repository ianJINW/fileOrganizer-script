# File Organizer Script

A simple **Bash script** to automatically organize files from a source folder into categorized subfolders (Pictures, Documents, Videos, Music, and Others).  
It helps clean up and sort large amounts of files based on file type.

## 📦 Features

- Moves images to a `Pictures` folder  
- Moves documents to a `Documents` folder  
- Moves video files to a `Videos` folder  
- Moves audio files to a `Music` folder  
- All other files go to `Others`  
- Creates destination folders if they don’t exist

## 🛠️ Requirements

- Bash (Linux, macOS, WSL on Windows, etc.)
- Standard Unix utilities (`mv`, `mkdir`, `ls`)

## 🚀 Usage

1. Make the script executable (only once):

   ```bash
   chmod +x fileOrganizer.sh

2. Run the script with a source and a destination directory:

   ```bash 
    ./fileOrganizer.sh /path/to/source /path/to/destination

## �^=^z^`  Notes

1. The script only moves regular files (not directories).
2. If two files have the same name, they might overwrite unless you handle that manually.

