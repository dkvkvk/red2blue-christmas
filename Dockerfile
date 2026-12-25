FROM nginx:alpine
COPY site /usr/share/nginx/html
COPY default.conf /etc/nginx/conf.d/default.conf
RUN find /usr/share/nginx/html -type f \( -name '*.html' -o -name '*.css' -o -name '*.js' -o -name '*.svg' -o -name '*.json' \) -size +1k -exec sh -c 'gzip -9 -c "$1" > "$1.gz"' _ {} \;
EXPOSE 80
