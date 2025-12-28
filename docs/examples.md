# Klasör Code Examples

This document provides practical examples of using the Klasör Code utility.

## Example 1: Basic Folder Creation

```python
from src.klasor_code import KlasorManager

# Initialize manager
manager = KlasorManager()

# Create a single folder
manager.create_folder("documents")

# Create multiple folders
for folder in ["images", "videos", "music"]:
    manager.create_folder(folder)
```

## Example 2: Working with Nested Folders

```python
from src.klasor_code import KlasorManager

manager = KlasorManager()

# Create a project structure
manager.create_folder("project/src/components", nested=True)
manager.create_folder("project/src/utils", nested=True)
manager.create_folder("project/tests", nested=True)
manager.create_folder("project/docs", nested=True)
```

## Example 3: Listing and Organizing

```python
from src.klasor_code import KlasorManager

manager = KlasorManager()

# List all folders
print("Folders:")
for folder in manager.list_folders():
    print(f"  - {folder}")

# List folders and files
print("\nAll items:")
for item in manager.list_folders(include_files=True):
    print(f"  - {item}")
```

## Example 4: File Organization

```python
from src.klasor_code import KlasorManager
from pathlib import Path

# Setup
manager = KlasorManager()
downloads = manager.create_folder("downloads")

# Create some sample files
(downloads / "document1.pdf").touch()
(downloads / "document2.pdf").touch()
(downloads / "image1.jpg").touch()
(downloads / "image2.png").touch()
(downloads / "video.mp4").touch()

# Organize by extension
organized = manager.organize_by_extension("downloads")

print("Files organized by extension:")
for ext, files in organized.items():
    print(f"\n{ext}:")
    for file in files:
        print(f"  - {file}")
```

## Example 5: Folder Size Analysis

```python
from src.klasor_code import KlasorManager

manager = KlasorManager()

# Get sizes of multiple folders
folders = manager.list_folders()

print("Folder sizes:")
for folder in folders:
    try:
        size = manager.get_folder_size(folder)
        size_kb = size / 1024
        print(f"{folder}: {size_kb:.2f} KB")
    except ValueError:
        print(f"{folder}: (not a folder)")
```

## Example 6: Custom Base Path

```python
from src.klasor_code import KlasorManager
from pathlib import Path

# Work with a specific directory
home = Path.home()
manager = KlasorManager(home / "Documents")

# All operations now relative to Documents folder
manager.create_folder("MyProject")
manager.create_folder("MyProject/data", nested=True)

print(f"Working in: {manager.base_path}")
print(f"Folders: {manager.list_folders()}")
```

## Example 7: Checking Before Creating

```python
from src.klasor_code import KlasorManager

manager = KlasorManager()

folder_name = "backup"

if not manager.folder_exists(folder_name):
    print(f"Creating {folder_name}...")
    manager.create_folder(folder_name)
else:
    print(f"{folder_name} already exists!")
```

## Example 8: Complete Project Setup

```python
from src.klasor_code import KlasorManager

def setup_python_project(project_name):
    """Setup a complete Python project structure"""
    manager = KlasorManager()
    
    # Create project folders
    folders = [
        f"{project_name}/src",
        f"{project_name}/tests",
        f"{project_name}/docs",
        f"{project_name}/data",
        f"{project_name}/config",
    ]
    
    for folder in folders:
        manager.create_folder(folder, nested=True)
        print(f"Created: {folder}")
    
    print(f"\n✓ Project '{project_name}' structure created successfully!")

# Usage
setup_python_project("my_new_project")
```
