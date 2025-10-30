#!/bin/bash

# Multi-Function Nmap Tool for Beginners
# Creator: [ADESH TAMANG]

# Function to display the main menu
show_menu() {
    clear
    echo "=========================================================="
    echo "       Nmap Scanner Tool - Select Scan Type"
    echo "           Creator: [Adesh]"
    echo "=========================================================="
    echo "1. Fast Scan (-sS -sV -sC): Quick check for top 1000 ports."
    echo "2. Comprehensive Scan (-A -T4 -p-): Slow but provides maximum detail (OS, Version, Scripts)."
    echo "3. UDP Scan (-sU): Scan for UDP services (like DNS, SNMP, slower)."
    echo "4. Stealth Scan (-sN -sF -sX): Try to evade basic firewall logging."
    echo "5. Host Discovery Only (-sn -Pn): Check if hosts are ALIVE without port scanning."
    echo "6. Exit"
    echo "=========================================================="
}

# Function to execute the selected Nmap command
run_scan() {
    local TARGET="$1"
    local CHOICE="$2"
    local NMAP_COMMAND=""

    # Set Nmap command based on user choice
    case $CHOICE in
        1) 
            NMAP_COMMAND="nmap -v -sS -sV -sC -p 1-1000 $TARGET"
            echo "Running: Fast Scan (Top 1000 Ports)..."
            ;;
        2) 
            NMAP_COMMAND="nmap -v -A -T4 -p- $TARGET"
            echo "Running: Comprehensive Scan (ALL 65535 Ports)..."
            ;;
        3) 
            NMAP_COMMAND="nmap -v -sU --top-ports 200 $TARGET"
            echo "Running: UDP Scan (Top 200 UDP Ports, this can be very slow)..."
            ;;
        4) 
            NMAP_COMMAND="nmap -v -sN -sF -sX $TARGET"
            echo "Running: Stealth Scan (Null, FIN, Xmas)..."
            ;;
        5) 
            # Note: -Pn is often used with -sn when ping is blocked, 
            # but -sn alone is the official ping scan. We'll stick to basic -sn
            NMAP_COMMAND="nmap -sn $TARGET"
            echo "Running: Host Discovery (Ping Scan only)..."
            ;;
        *)
            echo "Invalid option. Please choose a number from 1 to 6."
            return 1
            ;;
    esac

    # Execute the command
    echo "----------------------------------------------------------"
    # Show the actual command being executed
    echo "Command: $NMAP_COMMAND"
    echo "----------------------------------------------------------"
    $NMAP_COMMAND
    
    echo -e "\n---> Scan Finished! Press Enter to continue... <---"
    read -r
}

# Main loop of the tool
while true; do
    show_menu
    read -p "Choose an option [1-6]: " MENU_CHOICE

    if [ "$MENU_CHOICE" == "6" ]; then
        echo "Exiting the Nmap Tool. Goodbye!"
        break
    fi

    # Only ask for target if a valid scan option is selected
    if [[ "$MENU_CHOICE" =~ ^[1-5]$ ]]; then
        read -p "Enter the Target IP or Hostname: " TARGET_IP

        if [ -z "$TARGET_IP" ]; then
            echo "Error: Target cannot be empty. Press Enter to return to menu."
            read -r
            continue
        fi
        
        run_scan "$TARGET_IP" "$MENU_CHOICE"
    else
        echo "Invalid choice. Press Enter to try again."
        read -r
    fi

done
