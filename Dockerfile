FROM kalilinux/kali-rolling

# Set working directory
WORKDIR /root

# Install essential tools
RUN apt update && apt install -y kali-linux-headless

# Create persistent storage directory
RUN mkdir /persistent
RUN chown kali:kali /persistent

# Set default user
USER kali
