# Praktikum 11

Selles praktikumis õppsin, kuidas toimub IP-pakettide marsruutimine (ruutimine), looma ja ühendama virtuaalvõrke,
IPv4-aadresside, võrgumaskide (CIDR), võrguaadresside ja leviaadresside (broadcast) arvutamist ning seadistamist Linuxis.
Lisaks veel diagnostikavahenditega (ip, ping, mtr) tuvastada ja lahendada võrguühenduse tõrkeid.

Probleem tekkis käsitsi loodud NatNetworkiga. See ei saanud internetiga ühendust (Destination Host Unreachable) ning pidin ruuter1 Adapter 1 tüübiks valima NAT. Kuna see muudatusu sai
tehtud, siis ül 11-4 andis _mtr www.neti.ee_ 4. hüppes ????. Selle lahenduseks pidin kasutama TCP-režiimi lippu -T(_sudo mtr -T www.neti.ee_)
### Ül 11-1
Ruuter1: <br> address 192.168.58.1 <br>
         netmask 255.255.255.0 <br>
         network 192.168.58.0<br>
         broadcast 192.168.58.255<br>
<br>Ruuter2:
(eth0)<br>address 192.168.58.2<br>
        netmask 255.255.255.0<br>
        network 192.168.58.0<br>
        broadcast 192.168.58.255<br>
<br>(eth1)<br>address 192.168.59.65<br>
        netmask 255.255.255.192<br>
        network 192.168.59.64<br>
        broadcast 192.168.59.127<br>
<br>Klient:<br>address 192.168.59.66
      <br>  netmask 255.255.255.192
       <br> network 192.168.59.64
       <br> broadcast 192.168.59.127
<br><img width="955" height="305" alt="ops_11 1" src="https://github.com/user-attachments/assets/70d87f0c-29de-4cd6-ac6c-402f53c7f2e7" />

### Ül 11-2
Test 1 (ruuter1 -> 192.168.58.2): <br>Õnnestus (4 packets transmitted, 4 recived, 0% packet loss, time 3037ms)
<br>Test 2 (ruuter1 -> 8.8.8.8):<br> Õnnestus (7 packets transmitted, 7 recived, 0% packet loss, time 6030ms)
<br>Test 3 (ruuter2 -> 192.168.59.66):<br> Õnnestus (8 packets transmitted, 8 recived, 0% packet loss, time 7064ms)
<br>Test 4 (ruuter2 -> 8.8.8.8): <br> Ei õnnestunud (connect: Network is unreachable)
<br> <br>Masinal ruuter2 on otseühendus ainult kahe privaatse sisevõrguga (192.168.58.0/24 ja 192.168.59.64/26) ning tal puudub seadistatud vaikelüüs (default gateway). Kuna tema marsruutimistabelis ei ole teekonda välisvõrkudesse, ei tea ruuter2, et aadressile 8.8.8.8 suunatud paketid tuleb edastada masinale ruuter1 (192.168.58.1) ning tuleb veateade Network is unreachable.

### Ül 11-3
Enne NAT-i (MASQUERADE) sisselülitamist jõudsid ruuter2 ja klient paketid küll läbi ruuter1 internetti, kuid nende lähteaadressideks olid privaatsed sisevõrgu IP-aadressid (192.168.58.2 ja 192.168.59.66). Kuna privaatseid IP-aadresse avalikus internetis ei marsruudita, ei teadnud sihtserver (8.8.8.8), kuhu vastuspaketid tagasi saata. 
NAT-i aktiveerimisel asendab ruuter1 väljuvate pakettide privaatse lähteaadressi oma välisliidese (eth0) IP-aadressiga, tänu millele oskab sihtserver vastused ruuter1-le tagasi saata ja ruuter1 need omakorda õigele sisevõrgu masinale.

### Ül 11-4
<img width="439" height="322" alt="ops_11 4" src="https://github.com/user-attachments/assets/6ffa8f88-8173-4a93-8ab2-4e545786ebcc" /> <br>
<img width="439" height="322" alt="ops_11 41" src="https://github.com/user-attachments/assets/7a7149a4-9319-412e-8d86-24c1d62ae403" />

