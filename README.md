# Subversion server

This project provides Docker images for [Subversion](https://subversion.apache.org/), an open-source version control system.
The images are built from the source code of the latest stable packages.
The latest Subversion version included is **1.14.5**.

# Project
* Where to file issues: https://github.com/obslib-net/docker-subversion/issues
* Supported architectures: i386, amd64, arm32v7, arm64v8
* DockerHub: https://hub.docker.com/r/obslib/subversion

## build source code list and version
### Dependencies
| **Name** | **Version** | **Image Update** | **Remark** |
|:---:|:---:|:---:|:---:|
| base-image          | -      | -              | debian:oldstable-slim |
| zlib                | 1.4    | **2026-12-27** | |
| expat               | 2.8.5  | **2026-12-27** | |
| libressl            | 4.3.6  | **2026-12-27** | httpd_svn only |
| apr                 | 1.7.6  |   2025-07-05   | |
| apr-util            | 1.6.6  | **2026-12-27** | |
| pcre2               | 10.50  | **2026-12-27** | httpd_svn only |
| httpd               | 2.4.72 | **2026-07-27**	| httpd_svn only |
| sqlite-amalgamation | 3.55.0 | **2026-07-27** | |
| subversion          | 1.14.5 |   2024-12-22   | |

### subversion module version
  Subversion 1.10.x end of life.
  The currently available version is 1.14.X

## service type
| **service type** | ** github URL **                                                                                 | ** summary (protocol) **                  |
|:-----------------|:-------------------------------------------------------------------------------------------------|:------------------------------------------|
| r0_svnserve      | [r0_svnserve](https://github.com/obslib-net/docker-subversion/tree/main/r0_svnserve)             | subversion standalone server (use svn://) |
| r1_httpd_svn     | [r1_httpd_svn](https://github.com/obslib-net/docker-subversion/tree/main/r1_httpd_svn)           | httpd(apache) + mod_dav_svn (use http://) |

# How to use this image
## use svn:// (r0_svnserve)

```
docker run -it -p 3690:3690 -v /var/svn:/var/svn -d --name svnserve obslib/subversion:svnserve-latest-0
```

[Please see here for details.](https://github.com/obslib-net/docker-subversion/blob/main/docs/r0_svnserve.md)

## use http:// (r1_httpd_svn)
```
docker run -it -p 80:80 -v /var/svn:/var/svn -d --name httpd_svn obslib/subversion:httpd_svn-latest-1
```

[Please see here for details.](https://github.com/obslib-net/docker-subversion/blob/main/docs/r1_httpd_svn.md)

