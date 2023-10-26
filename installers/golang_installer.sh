#!/bin/bash
../commonscripts/instalator.sh golang-go git
git clone https://github.com/charmbracelet/glow.git
cd glow
go build
