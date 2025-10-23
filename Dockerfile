FROM quay.io/keycloak/keycloak:latest

USER root

# Copy just your custom theme
COPY custom /opt/keycloak/themes/custom

USER 1000

ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
CMD ["start-dev", "--http-port=8080", "--http-relative-path=/"]

