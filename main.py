import os
import sys
from pathlib import Path
from PySide6.QtWidgets import QApplication
from PySide6.QtGui import QIcon
from koro_ide.window import MainWindow


def resource_path(relative_path: str) -> str:
    """Resolve bundled assets in development and PyInstaller builds."""
    base = getattr(sys, "_MEIPASS", str(Path(__file__).resolve().parent))
    return os.path.join(base, relative_path)


def main():
    app = QApplication(sys.argv)
    app.setApplicationName("KORO IDE")
    app.setOrganizationName("KORO")
    app.setWindowIcon(QIcon(resource_path("assets/koro_icon.ico")))
    app.setStyle("Fusion")
    window = MainWindow()
    window.setWindowIcon(QIcon(resource_path("assets/koro_icon.ico")))
    window.show()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
