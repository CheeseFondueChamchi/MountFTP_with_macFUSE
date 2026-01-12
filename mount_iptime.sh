#!/bin/bash
sleep 10
mkdir -p /Users/hjl/iptime
/usr/local/bin/rclone mount iptime:/ /Users/hjl/iptime --vfs-cache-mode full &
