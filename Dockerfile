FROM wordpress:6.7-php8.2-apache
# Create custom PHP configuration for large file uploads
RUN echo "upload_max_filesize = 2048M" > /usr/local/etc/php/conf.d/uploads.ini && \
 echo "post_max_size = 2048M" >> /usr/local/etc/php/conf.d/uploads.ini && \
 echo "memory_limit = 2048M" >> /usr/local/etc/php/conf.d/uploads.ini && \
 echo "max_execution_time = 900" >> /usr/local/etc/php/conf.d/uploads.ini && \
 echo "max_input_time = 900" >> /usr/local/etc/php/conf.d/uploads.ini && \
 echo "request_timeout = 900" >> /usr/local/etc/php/conf.d/uploads.ini
# Increase Apache timeout
RUN echo "TimeOut 900" >> /etc/apache2/apache2.conf
# Ensure modules are enabled
RUN a2enmod rewrite && a2enmod headers
