FROM alpine:3.22

RUN apk add wine curl unzip gnutls bash

WORKDIR /app

# Download the Plugin Encryption Tool - Since it is Q-SYS's own tool, we won't host it here, instead we'll use the GitHub repository.
RUN curl -L -o qsys-plugin-encryption.zip https://github.com/qsys-plugins/PluginEncryptionTool/archive/refs/heads/main.zip

RUN unzip qsys-plugin-encryption.zip

COPY encrypt.sh .

# Make the encryption script executable
RUN chmod +x encrypt.sh

# Run the encryption script
CMD ["bash", "encrypt.sh"]

