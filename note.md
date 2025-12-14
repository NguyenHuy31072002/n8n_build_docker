# 1. Tạo Docker network
docker network create ocr-network

# 2. Kết nối n8n vào network
docker network connect ocr-network n8n

# 3. Kết nối FastAPI app vào network
docker network connect ocr-network fastapi_app_huynk

# 4. Kiểm tra xem đã kết nối chưa
docker network inspect ocr-network
```

## **Trong n8n, đổi URL thành:**
```
http://fastapi_app_huynk:8000/extract