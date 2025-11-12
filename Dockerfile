# 编译镜像
FROM debian:13.1-slim AS build

## 复制文件到临时目录
COPY ./freekill-asio-static /freekill-asio-static
COPY docker-entrypoint.sh /usr/local/bin

## 重命名目录
RUN mv /freekill-asio-static /app

WORKDIR /app

## 删除日志文件
RUN rm -f /app/freekill.log

## 设置权限
RUN chmod -R 777 /app
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

## 重命名数据目录
RUN mv /app/server /app/server-bak && \
    mv /app/packages /app/packages-bak

# 最终镜像

FROM debian:13.1-slim

WORKDIR /app

COPY --from=build /app /app
COPY --from=build /usr/local/bin/docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["docker-entrypoint.sh"]

# 暴露端口
EXPOSE 9527

# 添加标签
LABEL 原项目地址="https://github.com/Qsgs-Fans/freekill-asio"
LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/freekill"
LABEL Gitee主页="https://gitee.com/firfe/freekill"
