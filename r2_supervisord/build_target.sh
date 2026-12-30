#!/bin/bash

set -euxo pipefail

cd /usr/local/src

# SOURCE GET
. source_get.sh

if [ -z "${SUBVERSION_VERSION}" ]; then
    exit 1
fi

## INIT
LIBRARY_PREFIX=/usr/local/subversion
HTTPD_PREFIX=/usr/local/subversion
SUBVERSION_PREFIX=/usr/local/subversion

export CFLAGS="${CFLAGS} -I${LIBRARY_PREFIX}/include"
export LDFLAGS="${LDFLAGS} -L${LIBRARY_PREFIX}/lib"

## BASE
mkdir zlib
tar zxvf zlib.tar.gz -C ./zlib --strip-components=1
cd zlib
./configure --prefix=${LIBRARY_PREFIX}      \
            --shared
make
make install
cd ..

mkdir expat
tar zxvf expat.tar.gz -C ./expat --strip-components=1
cd expat
./configure --prefix=${LIBRARY_PREFIX}      \
            --without-xmlwf                 \
            --without-examples              \
            --without-tests
make
make install
cd ..

mkdir libressl
tar zxvf libressl.tar.gz -C ./libressl --strip-components=1
cd libressl
./configure --prefix=${LIBRARY_PREFIX}
make
make install
cd ..

## HTTPD
mkdir apr
tar zxvf apr.tar.gz -C ./apr --strip-components=1
cd apr
./configure --prefix=${HTTPD_PREFIX}                            \
            --with-installbuilddir=${HTTPD_PREFIX}/build
make
make install
cd ..

mkdir apr-util
tar zxvf apr-util.tar.gz -C ./apr-util --strip-components=1
cd apr-util
./configure --prefix=${HTTPD_PREFIX}                            \
            --with-apr=${HTTPD_PREFIX}                          \
            --with-expat=${HTTPD_PREFIX}                        \
            --with-crypto                                       \
            --with-openssl=${HTTPD_PREFIX}                      \
            --with-ldap
make
make install
cd ..

mkdir pcre2
tar zxvf pcre2.tar.gz -C ./pcre2 --strip-components=1
cd pcre2
./configure --prefix=${LIBRARY_PREFIX}          \
            --enable-jit                        \
            --enable-pcre2-16                   \
            --enable-pcre2-32                   \
            --enable-unicode
make
make install
cd ..

mkdir httpd
tar zxvf httpd.tar.gz -C ./httpd --strip-components=1
cd httpd
./configure --prefix=${HTTPD_PREFIX}                            \
            --with-apr-util=${HTTPD_PREFIX}                     \
            --with-apr=${HTTPD_PREFIX}                          \
            --with-ldap                                         \
            --with-openssl=${LIBRARY_PREFIX}                    \
            --with-pcre=${LIBRARY_PREFIX}/bin/pcre2-config      \
            --with-ssl=${LIBRARY_PREFIX}                        \
            --with-z=${LIBRARY_PREFIX}                          \
            --enable-authnz-ldap                                \
            --enable-ldap                                       \
            --enable-module=so                                  \
            --enable-so                                         \
            --enable-ssl                                        \
            --enable-mods-shared="reallyall"
make
make install
cd ..

${HTTPD_PREFIX}/bin/apxs -i -a -c -lsasl2 /usr/local/src/mod-authn-sasl/mod_authn_sasl.c

## SUBVERSION
mkdir sqlite-amalgamation
bsdtar zxvf sqlite-amalgamation.zip -C ./sqlite-amalgamation --strip-components=1

mkdir subversion
tar zxvf subversion.tar.gz -C ./subversion --strip-components=1
mv sqlite-amalgamation ./subversion/sqlite-amalgamation
cd subversion

./configure --prefix=${SUBVERSION_PREFIX}                       \
            --with-apache-libexecdir=${HTTPD_PREFIX}/modules    \
            --with-apr-util=${HTTPD_PREFIX}                     \
            --with-apr=${HTTPD_PREFIX}                          \
            --with-apxs=${HTTPD_PREFIX}/bin/apxs                \
            --with-expat=${LIBRARY_PREFIX}/include:${LIBRARY_PREFIX}/lib:expat  \
            --with-lz4=internal                                 \
            --with-sasl=/usr                                    \
            --with-utf8proc=internal                            \
            --with-zlib=${LIBRARY_PREFIX}
make
make install
cd ..

## config
rm -r -f /usr/local/subversion/share         \
         /usr/local/subversion/conf/extra    \
         /usr/local/subversion/conf/original \
         /usr/local/subversion/manual        \
         /usr/local/subversion/man
