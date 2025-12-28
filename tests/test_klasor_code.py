"""
Tests for klasor_code module
"""

import unittest
import tempfile
import shutil
from pathlib import Path
import sys
import os

# Add src to path for testing without installation
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '..', 'src')))

from klasor_code import KlasorManager


class TestKlasorManager(unittest.TestCase):
    """Test cases for KlasorManager class"""
    
    def setUp(self):
        """Set up test fixtures"""
        self.test_dir = tempfile.mkdtemp()
        self.manager = KlasorManager(self.test_dir)
    
    def tearDown(self):
        """Clean up test fixtures"""
        shutil.rmtree(self.test_dir, ignore_errors=True)
    
    def test_create_folder(self):
        """Test creating a simple folder"""
        folder_path = self.manager.create_folder("test_folder")
        
        self.assertTrue(folder_path.exists())
        self.assertTrue(folder_path.is_dir())
        self.assertEqual(folder_path.name, "test_folder")
    
    def test_create_nested_folder(self):
        """Test creating nested folders"""
        folder_path = self.manager.create_folder("parent/child", nested=True)
        
        self.assertTrue(folder_path.exists())
        self.assertTrue(folder_path.is_dir())
    
    def test_list_folders(self):
        """Test listing folders"""
        self.manager.create_folder("folder1")
        self.manager.create_folder("folder2")
        
        # Create a test file
        test_file = Path(self.test_dir) / "test.txt"
        test_file.touch()
        
        # List only folders
        folders = self.manager.list_folders(include_files=False)
        self.assertEqual(len(folders), 2)
        self.assertIn("folder1", folders)
        self.assertIn("folder2", folders)
        self.assertNotIn("test.txt", folders)
        
        # List folders and files
        all_items = self.manager.list_folders(include_files=True)
        self.assertEqual(len(all_items), 3)
        self.assertIn("test.txt", all_items)
    
    def test_folder_exists(self):
        """Test checking if folder exists"""
        self.manager.create_folder("existing_folder")
        
        self.assertTrue(self.manager.folder_exists("existing_folder"))
        self.assertFalse(self.manager.folder_exists("non_existing_folder"))
    
    def test_organize_by_extension(self):
        """Test organizing files by extension"""
        # Create a test folder with files
        test_folder = self.manager.create_folder("test_organize")
        
        (test_folder / "file1.txt").touch()
        (test_folder / "file2.txt").touch()
        (test_folder / "image.png").touch()
        (test_folder / "document.pdf").touch()
        
        organized = self.manager.organize_by_extension("test_organize")
        
        self.assertEqual(len(organized['.txt']), 2)
        self.assertEqual(len(organized['.png']), 1)
        self.assertEqual(len(organized['.pdf']), 1)
    
    def test_get_folder_size(self):
        """Test calculating folder size"""
        # Create a test folder with files
        test_folder = self.manager.create_folder("test_size")
        
        # Create files with known sizes
        file1 = test_folder / "file1.txt"
        file1.write_text("Hello World!")  # 12 bytes
        
        file2 = test_folder / "file2.txt"
        file2.write_text("Test")  # 4 bytes
        
        size = self.manager.get_folder_size("test_size")
        self.assertEqual(size, 16)
    
    def test_organize_nonexistent_folder(self):
        """Test organizing a non-existent folder raises error"""
        with self.assertRaises(ValueError):
            self.manager.organize_by_extension("non_existent")
    
    def test_get_size_nonexistent_folder(self):
        """Test getting size of non-existent folder raises error"""
        with self.assertRaises(ValueError):
            self.manager.get_folder_size("non_existent")


if __name__ == "__main__":
    unittest.main()
