#!/bin/bash
sudo apt install golang-go git
git clone https://github.com/charmbracelet/glow.git
cd glow
go build
