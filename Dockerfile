FROM dunglas/frankenphp:1.14.2-php8-alpine

RUN install-php-extensions --install-composer \
	mbstring \
	bcmath \
	mongodb \
	sockets \
	gd
