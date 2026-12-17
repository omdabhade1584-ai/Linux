#!/bin/bash

case "$1" in
    start)
        sudo systemctl start nginx
        echo "Nginx started."
        ;;
    stop)
        sudo systemctl stop nginx
        echo "Nginx stopped."
        ;;
    restart)
        sudo systemctl restart nginx
        echo "Nginx restarted."
        ;;
    status)
        sudo systemctl status nginx --no-pager
        ;;
    *)
        echo "Usage: $0 {start|stop|restart|status}"
        exit 1
        ;;
esac
