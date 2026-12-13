# 실습용 최소 앱: 정적 페이지 하나를 8080 포트로 내보낸다.
# root 가 아닌 사용자(UID 101)로 도는 nginx 이미지를 쓴다.
#
# Trivy 게이트 대응
#   1) 베이스 이미지를 최신 계열(mainline)로 올린다  → nginx 자체의 취약점
#   2) OS 패키지를 최신으로 올린다(apk upgrade)       → zlib, busybox 등 Alpine 패키지의 취약점
FROM nginxinc/nginx-unprivileged:mainline-alpine

# 패키지 업그레이드는 root 권한이 필요하다. 끝나면 다시 일반 사용자로 돌아간다.
USER root
RUN apk upgrade --no-cache
USER 101

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 8080
