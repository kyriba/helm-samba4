FROM alpine:3.19

RUN apk add --update \
    samba-common-tools \
    samba-client \
    samba-server \
    && rm -rf /var/cache/apk/*

# Create non-root user for samba
RUN addgroup -S samba && adduser -S -G samba samba

ADD samba4/scripts/k8s.sh /scripts/k8s.sh
RUN chmod +x /scripts/k8s.sh

EXPOSE 445/tcp

# Note: entrypoint runs as root initially to set up users/symlinks,
# then smbd handles its own privilege management
ENTRYPOINT [ "/scripts/k8s.sh" ]
CMD []
