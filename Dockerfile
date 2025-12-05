FROM debian:13

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install required packages
RUN apt-get update && apt-get install -y \
    mono-complete \
    libusb-1.0-0 \
    libusb-1.0-0-dev \
    libgdiplus

# Create udev rules for QA40x devices (TODO: Must be done on the host!)
# RUN echo 'SUBSYSTEM=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="4e37", MODE="0666"' > /etc/udev/rules.d/51-qa402.rules && \
#     echo 'SUBSYSTEM=="usb", ATTRS{idVendor}=="16c0", ATTRS{idProduct}=="4e39", MODE="0666"' > /etc/udev/rules.d/51-qa403.rules && \
#     echo 'SUBSYSTEM=="usb", ATTRS{idVendor}=="1fc9", ATTRS{idProduct}=="0022", MODE="0666"' > /etc/udev/rules.d/51-qa40xBootloader.rules

# Create application directory
WORKDIR /app

# Copy the QA40x application
COPY QA40x/ /app/QA40x

# Set working directory to the application
WORKDIR /app/QA40x

# Patch v1.201 X11 bug:
# Disable window state persistence to prevent BadAlloc errors.
# This renames the settings properties so they can't be loaded at startup.
# This makes the UE start up but the buttons are missing,
# So maybe the patch just raises an exception before the buttons are loaded.
# To be investigated...

#RUN sed -i 's/MainWindowSize/XainWindowSize/g' /app/QA40x/QA40x.exe && \
#    sed -i 's/MainWindowLocation/XainWindowLocation/g' /app/QA40x/QA40x.exe

# Set display environment variable (will be overridden by docker run)
ENV DISPLAY=:0

# Run the application
CMD ["mono", "QA40x.exe"]
