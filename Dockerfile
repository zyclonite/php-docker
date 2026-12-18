FROM dunglas/frankenphp:1.14.2-php8-alpine

RUN install-php-extensions \
	mbstring \
	bcmath \
	mongodb/mongodb \
	sockets \
	gd
