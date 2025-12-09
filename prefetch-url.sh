#!/usr/bin/env bash

echo "Pilih Opsi nix prefatch"
echo "1. URL"
echo "2. GIT"
echo "3. UNPACK"
echo "4. PRINT-PATH"

read -p "Pilih opsi: " OPSI_PREFETCH
echo ""

case $OPSI_PREFETCH in
  1)
    echo "Kamu Memilih Opsi URL"
    read -p "Masukan Url: " URL
    nix-prefetch-url $URL 
    ;;
  2)
    echo "Kamu Memilih Opsi GIT"
    echo "Repository Milik Sendiri? (y/n)"
    read MY_REPO
    echo ""

    if [[ $MY_REPO == "y" || $MY_REPO == "Y" ]];then
        read -p "Masukan Url Repository (Tanpa https://github.com): " URL

        OUTPUT_FILE=$(mktemp)

        nix-prefetch-git git@github.com:$URL > $OUTPUT_FILE 2>&1 &
        PID=$!

        echo -n "Prefetching"

        while kill -0 $PID 2> /dev/null;do
            echo -n "."
            sleep 0.4
        done

        echo ""
        cat "$OUTPUT_FILE"
        rm "$OUTPUT_FILE"

    elif [[ $MY_REPO == "n" || $MY_REPO == "N" ]];then
        read -p "Masukan Url Repository: " URL

        OUTPUT_FILE=$(mktemp)

        nix-prefetch-git $URL > $OUTPUT_FILE 2>&1 &
        PID=$!

        echo -n "Prefetching"

        while kill -0 $PID 2> /dev/null;do
            echo -n "."
            sleep 0.4
        done

        echo ""
        cat "$OUTPUT_FILE"
        rm "$OUTPUT_FILE"
    fi
    ;;
  3)
    echo "Kamu Memilih Opsi UNPACK"
    read -p "Masukan Url: " URL
    nix-prefetch-url --unpack $URL 
    ;;
  4)
    echo "Kamu Memilih Opsi PRINT-PATH"
    read -p "Masukan Url: " URL
    nix-prefetch-url --print-path $URL 
    ;;
  *)
    echo "Pilihan tidak valid."
    exit 1
    ;;
esac
