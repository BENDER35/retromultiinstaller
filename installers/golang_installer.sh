#!/bin/bash
../commonscripts/instalator.sh golang-go git
../commonscripts/gitinstaller.sh https://github.com/charmbracelet/glow.git
cd glow
go build
