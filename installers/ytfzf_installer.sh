#!/bin/bash
../commonscripts/instalator.sh jq curl mpv fzf ytfzf
../installers/ytdlp_installer.sh
../commonscripts/createshortcuts.sh ytfzf
# https://linux-os.net/ytfzf-navega-por-youtube-desde-el-terminal-y-visualiza-los-videos-con-mpv-o-descargalos-con-yt-dlp/
