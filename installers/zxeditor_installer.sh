#!/bin/bash
../installers/wine_installer.sh
sudo apt -y install wget
wget -c https://download.informer.com/win-1193120558-2e27cbc1-60110365-675e166bb94b1f0517-adbb01959bb0a23ef-385511952-1193456239/zx-editor_second_edition_2.0_setup.exe -O zxeditor.exe
wine ./zxeditor.exe
rm -f zxeditor.exe