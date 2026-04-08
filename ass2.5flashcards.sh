#!/bin/sh
word="Hello"

echo "Translate this word:"
echo "$word"

sleep 3

echo "Answer:"

trans -b :da "$word"
