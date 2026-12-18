FROM dunglas/frankenphp:1.14.2-php8-alpine

ARG MONGODB_VER=2.6.0

RUN install-php-extensions \
	mbstring \
	bcmath \
	sockets \
	gd \
 && apk add --no-cache openssl icu-libs libsasl snappy zstd-libs \
 && apk add --no-cache --virtual .mongo-build $PHPIZE_DEPS \
      openssl-dev icu-dev cyrus-sasl-dev snappy-dev zstd-dev zlib-dev \
 && curl -fsSL -o /tmp/mongodb.tgz \
      https://github.com/mongodb/mongo-php-driver/releases/download/${MONGODB_VER}/mongodb-${MONGODB_VER}.tgz \
 && tar xzf /tmp/mongodb.tgz -C /tmp \
 && cd /tmp/mongodb-${MONGODB_VER} \
 && phpize \
 && ./configure --with-mongodb-ssl=openssl --with-mongodb-sasl=cyrus \
 && make -j"$(nproc)" \
 && make install \
 && docker-php-ext-enable mongodb \
 && cd / && rm -rf /tmp/mongodb* \
 && apk del .mongo-build
