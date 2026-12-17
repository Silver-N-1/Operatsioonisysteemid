#$nr:	küsimuse number
#$param: mis parameetriga tegemist (võimalikult lühidalt)
#$sisu:	väljastatav sisu
function valjasta{
	param ($nr, $param, $sisu)
	$fail = ".\silver_n6gols.txt"
	$aeg = Get-Date -Format "HH:mm:ss.fff"
	if($sisu -eq $null){
		$rida = "$nr.	$aeg	${param}:	NULL"
		Write-Output $rida
		$rida | Out-File -FilePath $fail -Append
	}elseif($sisu.GetType().Name -eq "Object[]"){
		$rida = "$nr.	$aeg	${param}:"
		Write-Output $rida $sisu
		$rida | Out-File -FilePath $fail -Append
		$sisu | Out-File -FilePath $fail -Append
	}else{
		$rida = "$nr.	$aeg	${param}:	$sisu"
		Write-Output $rida
		$rida | Out-File -FilePath $fail -Append
	}
}

[int]$aegA = (Get-Date).Millisecond
Valjasta 0 "ALGUS" ("Aeg: "+(Get-Date -Format "dddd MM/dd/yyyy HH:mm K"))


[int]$aegL = (Get-Date).Millisecond
$ajakulu = ($aegL - $aegA)
Valjasta "*" "TEHTUD" "$ajakulu`n`n"


#Ül 1
$info = "Host: $(hostname), Powershell version: $($PSVersionTable.PSVersion), OS Versioon: $((Get-WmiObject Win32_OperatingSystem).Version)"
Valjasta 1 "INFO" "$info `n`n"

#Ül 2
$vork = Get-WmiObject Win32_NetworkAdapterConfiguration | Where-Object { $_.IPEnabled -and $_.DefaultIPGateway }
Valjasta 2 "Võrk" ("IP: $($vork.IPAddress)" + "`n" + "Mask: $($vork.IPSubnet)" + ", VaikeLüüs: $($vork.DefaultIPGateway)" + ", DHCP: $($vork.DHCPEnabled)" +", MAC: $($vork.MACAddress) `n`n")

#Ül 3
$ram = Get-WmiObject Win32_ComputerSystem
$cpu = Get-WmiObject Win32_Processor
Valjasta 3 "Arvuti kirjeldus" "Protsessori kirjeldus: $($cpu.Name), RAM: $([math]::Round($ram.TotalPhysicalMemory / 1GB,2)) GB `n`n"

#Ül 4

$kaart = Get-WmiObject Win32_VideoController

Valjasta 4 "Graafikakaart" "Nimi: $($kaart.Name), Draiveri versioon: $($kaart.DriverVersion), `nDraiveri kuupäev: $($kaart.DriverDate), Ekraani eraldusvõime: $($kaart.VideoModeDescription)`n`n"

#Ül 5
$maht = (Get-Disk).Size / 1GB
$tabel = (Get-Disk).PartitionStyle
$cketas = Get-WmiObject Win32_LogicalDisk -Filter "DeviceID='C:'"
$vaba = [math]::Round($cketas.FreeSpace / 1GB, 2)

Valjasta 5 "Kõvakettad" "Partitsioonitabel: $tabel, Kogumaht: $maht GB, C:-ketta vaba ruum: $vaba GB`n`n"

#Ül 6

$draiver = Get-WmiObject –Class Win32_PnpSignedDriver | Where-Object {$_.DeviceID –like „PCI*“} | Select-Object Description, DriverProviderName, DriverVersion | Sort-Object Description | Format-Table –AutoSize
Valjasta 6 "PCI-siinil draiverite info" $draiver + "`n`n"

#Ül 7

$kasutajad = Get-WmiObject Win32_UserAccount | Select-Object Name, Description, LocalAccount, Disabled
Valjasta 7 "Kasutajad" $kasutajad + "`n`n"

#Ül 8

Valjasta 8 "Protsesside arv" "Käimasolevate protsesside arv: $((Get-Process).Count) `n`n"

#Ül 9
$protsessid = Get-Process | Where-Object { $_.StartTime } | Sort-Object StartTime -Descending
$viimased10 = $protsessid | Select-Object -First 10 ProcessName, Id, StartTime | Format-Table -AutoSize

Valjasta 9 "Protsessid" $viimased10 + "`n`n"

#Ül 10
$kuupaev = Get-Date -Format "dd.MM.yyyy HH:mm:ss.fff" 

Valjasta 10 "Kuupäev" $kuupaev
