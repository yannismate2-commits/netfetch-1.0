
#!/usr/bin/env bash

CYAN='\033[96m'
GREEN='\033[92m'
YELLOW='\033[93m'
RED='\033[91m'
WHITE='\033[97m'
GRAY='\033[90m'
RESET='\033[0m'
BOLD='\033[1m'

get_ip() {
    ip -"$1" route get "$2" 2>/dev/null |
    awk '{for(i=1;i<=NF;i++) if($i=="src"){print $(i+1); exit}}'
}

public_ip() {
    curl -"$1" -s --max-time 4 https://api.ipify.org 2>/dev/null ||
    echo "Unavailable"
}

ping_info() {
    local result
    result=$(ping -c 4 -W 2 "$1" 2>/dev/null)

    local loss avg
    loss=$(echo "$result" | grep -oP '[\d.]+(?=% packet loss)' | tail -1)
    avg=$(echo "$result" | grep -oP '=\s*[\d.]+/[\d.]+' | tail -1 | cut -d/ -f2)

    echo "${avg:-N/A} ms|${loss:-N/A}%"
}

interface=$(ip route show default | awk 'NR==1 {print $5}')
ssid=$(iw dev "$interface" link 2>/dev/null | awk -F': ' '/SSID:/ {print $2}')
signal=$(iw dev "$interface" link 2>/dev/null | awk '/signal:/ {print $2}')
freq=$(iw dev "$interface" link 2>/dev/null | awk '/freq:/ {print $2}')

if [[ -n "$freq" ]]; then
    if (( freq < 2500 )); then
        band="2.4 GHz"
    elif (( freq < 5925 )); then
        band="5 GHz"
    else
        band="6 GHz"
    fi
else
    band="N/A"
fi

if [[ "$signal" =~ ^-?[0-9]+$ ]]; then
    bars=$(( (signal + 90) / 10 ))
    (( bars < 0 )) && bars=0
    (( bars > 5 )) && bars=5
else
    bars=0
fi

bar=""
for ((i=0; i<5; i++)); do
    if (( i < bars )); then
        bar+="${GREEN}■${RESET}"
    else
        bar+="${GRAY}□${RESET}"
    fi
done

ipv4=$(get_ip 4 1.1.1.1)
ipv6=$(get_ip 6 2606:4700:4700::1111)

pub4=$(public_ip 4)
pub6=$(public_ip 6)

ping4=$(ping_info 1.1.1.1)
ping6=$(ping_info 2606:4700:4700::1111)

printf "\n"
printf "${CYAN}${BOLD}"
cat <<'LOGO'
       _   _      _   _____     _       _
      | \ | | ___| |_|  ___|__ | |_ ___| |__
      |  \| |/ _ \ __| |_ / _ \| __/ __| '_ \
      | |\  |  __/ |_|  _| (_) | || (__| | | |
      |_| \_|\___|\__|_|  \___/ \__\___|_| |_|
LOGO
printf "${RESET}\n"

show() {
    printf " ${CYAN}%-15s${RESET} %b\n" "$1" "$2"
}

show "Network" "${GREEN}${ssid:-Ethernet / Unknown}${RESET}"
show "Interface" "${WHITE}${interface:-Unknown}${RESET}"
show "IPv4" "${ipv4:-Unavailable}"
show "IPv6" "${ipv6:-Unavailable}"
show "Public IPv4" "$pub4"
show "Public IPv6" "$pub6"
show "Ping IPv4" "${ping4%%|*}"
show "Loss IPv4" "${ping4#*|}"
show "Ping IPv6" "${ping6%%|*}"
show "Loss IPv6" "${ping6#*|}"
show "Signal" "$bar ${bars}/5 (${signal:-N/A} dBm)"
show "Frequency" "$band"

printf "\n${GRAY}NetFetch 1.0 | Linux Network Information${RESET}\n\n"
