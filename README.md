# Klasör Code - Folder Management Utility

A simple and efficient Python-based folder management utility that provides functionality for creating, organizing, and managing folders.

## Features

- 📁 Create folders (simple and nested)
- 📋 List folders and files
- 🔍 Check folder existence
- 📊 Organize files by extension
- 📏 Calculate folder sizes
- 🎯 Simple and intuitive API

## Project Structure

```
Yeni-Klas-r_code/
├── src/
│   ├── __init__.py
│   └── klasor_code.py       # Main module with KlasorManager class
├── tests/
│   ├── __init__.py
│   └── test_klasor_code.py  # Unit tests
├── docs/                     # Documentation (future)
├── .gitignore
├── requirements.txt
└── README.md
```

## Installation

No external dependencies are required for basic functionality.

```bash
# Clone the repository
git clone https://github.com/Heyyam0855/Yeni-Klas-r_code.git
cd Yeni-Klas-r_code

# Optional: Install in development mode
pip install -e .
```

## Usage

### Basic Usage

```python
from src.klasor_code import KlasorManager

# Create a manager for current directory
manager = KlasorManager()

# Create a simple folder
manager.create_folder("my_folder")

# Create nested folders
manager.create_folder("parent/child/grandchild", nested=True)

# List all folders
folders = manager.list_folders()
print(folders)

# Check if folder exists
if manager.folder_exists("my_folder"):
    print("Folder exists!")
```

### Organizing Files

```python
# Organize files by extension
organized = manager.organize_by_extension("my_folder")
for ext, files in organized.items():
    print(f"{ext}: {files}")
```

### Getting Folder Size

```python
# Get folder size in bytes
size = manager.get_folder_size("my_folder")
print(f"Folder size: {size} bytes")
```

### Running the Demo

```bash
cd src
python klasor_code.py
```

## Testing

Run the unit tests:

```bash
cd tests
python test_klasor_code.py
```

Or use Python's unittest discovery:

```bash
python -m unittest discover tests
```

## API Reference

### KlasorManager

The main class for folder operations.

#### Methods

- `__init__(base_path=None)` - Initialize the manager with optional base path
- `create_folder(folder_name, nested=False)` - Create a new folder
- `list_folders(include_files=False)` - List folders in base path
- `folder_exists(folder_name)` - Check if a folder exists
- `organize_by_extension(source_folder)` - Organize files by extension
- `get_folder_size(folder_name)` - Calculate folder size in bytes

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is open source and available under the MIT License.

## Author

Created by Heyyam0855
