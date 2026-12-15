## Praktikum 13

Selles praktikumis sain ülevaate Linuxi käsureaskriptide loomisest. Lisaks sai skripte parandada kasutades _shellcheck_'i ning ka luua skripte kasutades lokaalset ai-d.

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
```
#!/bin/bash

aste () {
  tulemus=1
  loendur=0

  while [ $loendur -lt $2 ];
  do
    tulemus=$(($tulemus * $1))
    loendur=$(($loendur + 1))
  done

  echo "$tulemus"
}

vastus=$(aste 9 5)
echo "$vastus"
```


<img width="958" height="1123" alt="image" src="https://github.com/user-attachments/assets/24864332-ba1a-447f-b772-ec9cb454107d" />

### Ül 13-7
Promt:


<img width="952" height="1125" alt="image" src="https://github.com/user-attachments/assets/bca369eb-71a7-4b60-b745-7cc41a035ba1" />

Lahendus:


<img width="949" height="1122" alt="image" src="https://github.com/user-attachments/assets/49ade20d-e486-4c6e-bc8a-2ac1b2ff2cbb" />
<img width="955" height="1123" alt="image" src="https://github.com/user-attachments/assets/cf7846c0-a1be-4725-961b-7dd670b48a92" />
<img width="951" height="1128" alt="image" src="https://github.com/user-attachments/assets/720d5011-d139-4d8a-b102-5088ab58243e" />

### Ül 13-8

<img width="955" height="1126" alt="image" src="https://github.com/user-attachments/assets/f4cafa10-3572-414f-80bd-be9fed39a6fe" />

### Ül 13-9

Mudeli vastus:


<img width="958" height="1126" alt="image" src="https://github.com/user-attachments/assets/207c0a09-0084-4015-9fbd-c1c4bbc7d1dc" />

Edukas käivitamine:

<img width="957" height="1123" alt="image" src="https://github.com/user-attachments/assets/81de8722-05db-443f-b522-4d6de644ce5b" />
