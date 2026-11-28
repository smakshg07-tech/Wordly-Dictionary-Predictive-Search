#!/bin/sh
# Compiles and starts the Dictionary application (Linux / Mac). Run from the project folder: ./run.sh
mkdir -p bin
javac -encoding UTF-8 -cp "lib/*" -d bin $(find src -name "*.java") || exit 1
java -cp "bin:lib/*" com.dictionary.Main
