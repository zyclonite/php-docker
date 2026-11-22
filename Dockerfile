FROM dunglas/frankenphp:1.14.0-php8-alpine

RUN install-php-extensions \
	mbstring \
	mongodb \
	bcmath \
	sockets \
	gd
