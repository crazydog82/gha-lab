# 실습용 최소 앱: 정적 페이지 하나를 8080 포트로 내보낸다.
# root가 아닌 사용자로 도는 nginx 이미지를 쓴다.
FROM nginxinc/nginx-unprivileged:stable-alpine

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 8080
