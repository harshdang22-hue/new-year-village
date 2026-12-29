FROM node:20-alpine
WORKDIR /app
COPY new-year-village-railway.zip ./
RUN apk add --no-cache unzip && unzip -o new-year-village-railway.zip && rm new-year-village-railway.zip
ENV NODE_ENV=production
CMD ["node", "server.js"]






