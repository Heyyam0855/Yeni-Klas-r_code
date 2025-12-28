"""
Klasör Code - A simple folder management utility
This module provides functionality for folder operations
"""

import os
import shutil
from pathlib import Path
from typing import List, Optional


class KlasorManager:
    """Manager class for folder operations"""
    
    def __init__(self, base_path: Optional[str] = None):
        """
        Initialize the KlasorManager
        
        Args:
            base_path: Base path for operations. Defaults to current directory.
        """
        self.base_path = Path(base_path) if base_path else Path.cwd()
    
    def create_folder(self, folder_name: str, nested: bool = False) -> Path:
        """
        Create a new folder
        
        Args:
            folder_name: Name of the folder to create
            nested: If True, creates nested directories
            
        Returns:
            Path object of the created folder
        """
        folder_path = self.base_path / folder_name
        
        if nested:
            folder_path.mkdir(parents=True, exist_ok=True)
        else:
            folder_path.mkdir(exist_ok=True)
        
        return folder_path
    
    def list_folders(self, include_files: bool = False) -> List[str]:
        """
        List all folders in the base path
        
        Args:
            include_files: If True, includes files in the listing
            
        Returns:
            List of folder/file names
        """
        items = []
        
        for item in self.base_path.iterdir():
            if include_files or item.is_dir():
                items.append(item.name)
        
        return sorted(items)
    
    def folder_exists(self, folder_name: str) -> bool:
        """
        Check if a folder exists
        
        Args:
            folder_name: Name of the folder to check
            
        Returns:
            True if folder exists, False otherwise
        """
        folder_path = self.base_path / folder_name
        return folder_path.exists() and folder_path.is_dir()
    
    def organize_by_extension(self, source_folder: str) -> dict:
        """
        Organize files in a folder by their extensions
        
        Args:
            source_folder: Name of the folder to organize
            
        Returns:
            Dictionary mapping extensions to list of files
        """
        source_path = self.base_path / source_folder
        
        if not source_path.exists() or not source_path.is_dir():
            raise ValueError(f"Folder '{source_folder}' does not exist")
        
        organized = {}
        
        for file_path in source_path.iterdir():
            if file_path.is_file():
                ext = file_path.suffix.lower() or '.no_extension'
                
                if ext not in organized:
                    organized[ext] = []
                
                organized[ext].append(file_path.name)
        
        return organized
    
    def get_folder_size(self, folder_name: str) -> int:
        """
        Calculate the total size of a folder in bytes
        
        Args:
            folder_name: Name of the folder
            
        Returns:
            Total size in bytes
        """
        folder_path = self.base_path / folder_name
        
        if not folder_path.exists() or not folder_path.is_dir():
            raise ValueError(f"Folder '{folder_name}' does not exist")
        
        total_size = 0
        
        for item in folder_path.rglob('*'):
            if item.is_file():
                total_size += item.stat().st_size
        
        return total_size


def main():
    """Main function demonstrating klasor_code usage"""
    print("Klasör Code - Folder Management Utility")
    print("=" * 40)
    
    # Create a manager for current directory
    manager = KlasorManager()
    
    # List existing folders
    print("\nExisting folders:")
    folders = manager.list_folders()
    for folder in folders:
        print(f"  - {folder}")
    
    # Create example folders
    print("\nCreating example folders...")
    manager.create_folder("example_folder_1")
    manager.create_folder("example_folder_2/nested", nested=True)
    
    print("Folders created successfully!")
    
    # List folders again
    print("\nUpdated folder list:")
    folders = manager.list_folders()
    for folder in folders:
        print(f"  - {folder}")


if __name__ == "__main__":
    main()
