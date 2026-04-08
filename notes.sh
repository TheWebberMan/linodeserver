#!/bin/sh

FILE="notes.txt"

# Ensure file exists
[ ! -f "$FILE" ] && touch "$FILE"

case "$1" in
  add)
    shift
    echo "$*" >> "$FILE"
    echo "Note added"
    ;;

  list)
    nl -w2 -s'. ' "$FILE"
    ;;

  search)
    shift
    grep -i "$*" "$FILE"
    ;;

  delete)
    read -p "Enter line number to delete: " num
    sed -i "${num}d" "$FILE"
    echo "Deleted"
    ;;

  *)
    echo "Usage:"
    echo "  ./notes.sh add \"text\""
    echo "  ./notes.sh list"
    echo "  ./notes.sh search \"word\""
    echo "  ./notes.sh delete"
    ;;
esac
