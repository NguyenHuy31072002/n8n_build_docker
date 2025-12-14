FROM node:18-alpine

# Cài đặt dependencies cần thiết
RUN apk add --update --no-cache \
    python3 \
    py3-pip \
    build-base \
    cairo-dev \
    jpeg-dev \
    pango-dev \
    giflib-dev \
    pixman-dev

# Tạo thư mục làm việc
WORKDIR /data

# Cài đặt n8n globally
RUN npm install -g n8n

# Expose port
EXPOSE 5678

# Tạo user không phải root (sử dụng user node có sẵn)
RUN chown -R node:node /data

USER node

# Chạy n8n
CMD ["n8n"]