FROM dunglas/frankenphp:1.14.2-php8-alpine

ARG MONGODB_VER=2.6.0

RUN curl -fsSL -o /tmp/mongodb.tgz \
      https://github.com/mongodb/mongo-php-driver/releases/download/${MONGODB_VER}/mongodb-${MONGODB_VER}.tgz \
 && mkdir /tmp/mongodb \
 && tar xzf /tmp/mongodb.tgz -C /tmp/mongodb \
 && install-php-extensions \
	mbstring \
	bcmath \
	sockets \
	gd \
	/tmp/mongodb \
 && rm -rf /tmp/mongodb /tmp/mongodb.tgz
