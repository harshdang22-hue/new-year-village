FROM node:20-alpine
WORKDIR /app
COPY new-year-village-railway.zip ./
RUN apk add --no-cache unzip && unzip -o new-year-village-railway.zip && rm new-year-village-railway.zip && find /app -maxdepth 3 -type f | head -n 100
ENV NODE_ENV=production
CMD ["sh", "-c", "cd \"$(dirname \"$(find /app -name server.js | head -n 1)\")\" && node server.js"]
# Railway deploy
