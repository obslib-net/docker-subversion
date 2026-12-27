
FROM debian:oldstable AS build

ARG BUILD_TARGET=r2_supervisord
ARG BUILD_VERSION=undefined

COPY settings/source_version.sh                                         /usr/local/src/source_version.sh
COPY settings/source_get.sh                                             /usr/local/src/source_get.sh
COPY ${BUILD_TARGET}/${BUILD_VERSION}/source_version_custom.sh          /usr/local/src/source_version_custom.sh
COPY ${BUILD_TARGET}/build_target.sh                                    /usr/local/src/build_target.sh

RUN  chmod 755 /usr/local/src/*.sh                                            \
 &&  /usr/local/src/build_target.sh

COPY ${BUILD_TARGET}/resources/                                         /usr/local/
RUN  chmod 755 /usr/local/subversion/bin/entrypoint_svnserve.sh               \
               /usr/local/subversion/bin/entrypoint_httpd.sh                  \
               /usr/local/subversion/bin/entrypoint.sh

FROM debian:oldstable-slim AS install
COPY --from=build /usr/local/subversion                                 /usr/local/subversion

RUN set -eux                                                                  \
 && apt-get update                                                            \
 && apt-get install -y                                                        \
        libsasl2-2                                                            \
        libldap-2.5-0                                                         \
        supervisor                                                            \
 && apt-get -y clean                                                          \
 && rm -rf /var/lib/apt/lists/*                                               \
 && mkdir -p /var/svn                                                         \
 && ldconfig

ENV LD_LIBRARY_PATH=/usr/local/subversion/lib

EXPOSE 80 3690

CMD ["/usr/bin/supervisord", "-c", "/usr/local/subversion/etc/supervisor/supervisord.conf"]
