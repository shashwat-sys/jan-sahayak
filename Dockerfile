# Jan Sahayak — static single-file app served over HTTP.
#
# Why a server at all, when it is one HTML file: Chrome treats file:// as an
# insecure origin and blocks getUserMedia and the Web Speech API there. Opening
# index.html by double-clicking it gives a silent, microphone-less app. Served
# on http://localhost it is a secure context and both work.

FROM nginx:1.27-alpine

# Small config: no caching, so a judge who reloads always sees the current build.
RUN printf '%s\n' \
  'server {' \
  '  listen 80;' \
  '  server_name localhost;' \
  '  root /usr/share/nginx/html;' \
  '  index index.html;' \
  '  add_header Cache-Control "no-store";' \
  '  add_header Permissions-Policy "microphone=(self)";' \
  '  location / { try_files $uri $uri/ /index.html; }' \
  '}' > /etc/nginx/conf.d/default.conf

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
HEALTHCHECK --interval=10s --timeout=3s --retries=3 \
  CMD wget -qO- http://localhost/ >/dev/null || exit 1

CMD ["nginx", "-g", "daemon off;"]
