#!/bin/bash

# Generate timestamp and log filename
timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
logfile="system_monitor_$timestamp.log"


# Function 1: Display CPU usage
cpu_usage() {
    echo "========== CPU USAGE =========="

    cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8 "%"}')

    echo "Current CPU Usage: $cpu"
    echo ""
}


# Function 2: Display memory usage
memory_usage() {
    echo "========== MEMORY USAGE =========="

    free -h

    echo ""
}


# Function 3: Display disk usage
disk_usage() {
    echo "========== DISK USAGE =========="

    df -h

    echo ""
}


# Function 4: Display top 5 processes by memory
top_processes() {
    echo "========== TOP 5 PROCESSES BY MEMORY =========="

    ps aux --sort=-%mem | head -n 6

    echo ""
}


# Function 5: Generate system report
system_report() {
    echo "========================================"
    echo "         SYSTEM MONITOR REPORT"
    echo "========================================"

    echo "Date and Time: $(date)"
    echo ""

    cpu_usage
    memory_usage
    disk_usage
    top_processes

    echo "========================================"
    echo "       END OF SYSTEM REPORT"
    echo "========================================"
}


# Main function
main() {
    echo "Starting System Monitor..."

    system_report | tee "$logfile"

    echo ""
    echo "System monitoring completed!"
    echo "Report saved to: $logfile"
}


# Run main function
main