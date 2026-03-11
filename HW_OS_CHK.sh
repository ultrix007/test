OS_TEMP=$(rpm -qa | grep -i release | grep -E -vi "note|dvd" | grep -E -i "sles|redhat|cent" | awk -F- {' print $1 '} | tr [a-z] [A-Z] | sort -u 2> /dev/null)
PRODUCT=$(dmidecode | grep -i "product name" | awk -F':' '{print $2}' | sort -u 2> /dev/null)   

if [ -z "$OS_TEMP" ]; then
  OS_TEMP=$(cat /etc/*-release | grep -i "name" | awk -F'=' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$OS_TEMP" ]; then
  OS_TEMP=$(cat /etc/*-issue | grep -i "name" | awk -F'=' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$OS_TEMP" ]; then
  OS_TEMP=$(uname -s | tr [a-z] [A-Z])
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "system product name" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "system model" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "system information" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "system" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "baseboard product" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "baseboard" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "board product" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "board" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "manufacturer" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "vendor" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "system" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "bios" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "bios version" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi
if [ -z "$PRODUCT" ]; then
  PRODUCT=$(dmidecode | grep -i "bios revision" | awk -F':' '{print $2}' | sort -u 2> /dev/null)
fi 
