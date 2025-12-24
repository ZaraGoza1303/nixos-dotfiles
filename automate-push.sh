#!/usr/bin/env bash

echo "Yakin ingin push? (Y/n)"
read OK_STATE

if [[ "$OK_STATE" == "y" || "$OK_STATE" == "Y" ]];then
    echo ""
    echo "Ingin push semua file/folder? (Y/n)"
    read PUSH_CONDITION
    echo ""

    if [[ "$PUSH_CONDITION" == "y" || "$PUSH_CONDITION" == "Y" ]];then
        git add .
    elif 
        [[ "$PUSH_CONDITION" == "n" || "$PUSH_CONDITION" == "N" ]];then
        echo "Masukan File/Folder nya:"
        read -e TARGET_PATH

        if [[ ! -e "$TARGET_PATH" ]];then
            echo "Error: path tidak valid."
            exit 1
        else
            git add "$TARGET_PATH"
            echo "Berhasil menambahkan: $TARGET_PATH"
            echo ""
        fi
    else
        echo "Input tidak valid, Pilih (y/n)"
        exit 1
    fi

    read -p "Masukan Commit Message: " COMMIT

    if [[ -z "$COMMIT" ]];then
        echo "Commit tidak boleh kosong"
        exit 1
    fi

    git commit -m "$COMMIT" > /dev/null 2>&1
    echo "Berhasil Commit: $COMMIT"
    echo ""

    echo -n "Sedang Melakukan Push Ke Repository "
    git push origin main > /dev/null 2>&1 &
    PID=$!

    while kill -0 $PID 2> /dev/null;do
        echo -n "."
        sleep 0.2
    done

    wait $PID
    EXIT_STATUS=$?

    if [[ $EXIT_STATUS -eq 0 ]];then
        echo ""
        echo "Berhasil Push File/Folder Ke Repository!"
        exit 0
    else
        echo ""
        echo "Gagal Push, Periksa Koneksi Internet."
        exit 1
    fi

else
    echo "Bye"
    exit 1
fi
