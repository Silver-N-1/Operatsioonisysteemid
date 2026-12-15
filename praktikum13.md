## Praktikum 13

### Ül 13-3
```
#!/bin/sh
read -p "Sisesta nimi: " sisse1
read -p "Sisesta eriala: " sisse2
read -p "Sisesta matriklinumber: " sisse3
echo "Nimi: $sisse1, eriala: $sisse2, martiklinumber : $sisse3"
```

<img width="985" height="1123" alt="image" src="https://github.com/user-attachments/assets/676de560-a0c8-4e25-8fd3-146ce9ee81d0" />

### Ül 13-4
```
#!/bin/bash
txt="${1#.}"
csv="${2#.}"
for fail in *;
do
    if [ -f "$fail" ]&& [[ "$fail" == *.* ]] && [ "${fail##*.}" = "$txt" ]; then
        mv "$fail" "${fail/%$txt/$csv}"
    fi
done
```

<img width="981" height="1122" alt="image" src="https://github.com/user-attachments/assets/86bf1ab8-3663-40c8-a460-c1cbe7e5e92d" />

### Ül 13-5

```
#!/bin/bash
protsess="$1"
IFS=$'\n'
# Eraldaja muutmine tühikust reavahetuseks

for line in $(ps -A)
do

    pid=$(echo " "$line | tr -s ' ' | cut -d ' ' -f2)
    nimi=$(echo " "$line | tr -s ' ' | cut -d ' ' -f5-)
    if [ "$protsess" = "$nimi" ]; then
        echo "$pid $nimi"
    fi
done
```
<img width="982" height="1120" alt="image" src="https://github.com/user-attachments/assets/ffa797c0-2ab7-4006-96bf-29a294bdb7cd" />

### Ül 13-6

