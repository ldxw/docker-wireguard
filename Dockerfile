FROM eclipse-temurin:17-jre-jammy

# 安装 wireguard-tools 和必要的依赖
RUN apt-get update && apt-get install -y --no-install-recommends \
    wireguard-tools \
    iproute2 \
    net-tools \
    iptables \
    curl \
    && rm -rf /var/lib/apt/lists/*

VOLUME /tmp
RUN sh -c 'touch /cloud.jar'
ENV TZ=Asia/Shanghai
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

ENTRYPOINT [ "sh", "-c","java $JAVA_OPTS -Djava.security.egd=file:/dev/./urandom -jar /cloud.jar" ]
