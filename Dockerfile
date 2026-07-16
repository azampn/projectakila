FROM centos

MAINTAINER vikash@gmail.com

# Update CentOS repository
RUN cd /etc/yum.repos.d/ && \
    sed -i 's/mirrorlist/#mirrorlist/g' CentOS-* && \
    sed -i 's|#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' CentOS-*

# Install required packages
RUN yum install -y java httpd zip unzip

# Copy the local ZIP file into the image
COPY nexus.zip /var/www/html/

# Set working directory
WORKDIR /var/www/html/

# Extract the ZIP file
RUN unzip -q nexus.zip

# Copy the extracted files to the document root
# (Replace "nexus" with the extracted folder name if it is different)
RUN cp -rvf nexus/* . && \
    rm -rf nexus nexus.zip

# Expose HTTP port
EXPOSE 80

# Start Apache in the foreground
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]