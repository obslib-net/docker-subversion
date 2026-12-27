# Subversion httpd server

## applicaion path
* httpd : /usr/local/httpd

## container setting
* repository path : /var/svn/repos

### container setting - httpd_svn
* http protocol listening on port : 80 (repository url : http://container/repos)
* mod_dav_svn settings : /var/svn/repos/conf/httpd-svn.conf (mod_dav_svn path setting)
* mod_authz_svn settings : /var/svn/repos/conf/svnserve.conf (mod_authz_svn module AuthzSVNAccessFile directive)

# How to use this image
## use http:// (r1_httpd_svn)
### initial setting (create repos)
* directory access permission : 33 (www-data user)

host side.
```
sudo mkdir -p /var/svn
docker pull obslib/subversion:httpd_svn-latest-1
docker run -it  --rm -v /var/svn:/var/svn --name httpd_svn obslib/subversion:httpd_svn-latest-1 /bin/bash
```

container side.
```
/usr/local/subversion/bin/svnadmin create /var/svn/repos
cp /usr/local/httpd/conf/httpd-svn.conf /var/svn/repos/conf/httpd-svn.conf
chown -R www-data:www-data /var/svn
```


### execute
```
docker run -it -p 80:80 -v /var/svn:/var/svn -d --name httpd_svn obslib/subversion:httpd_svn-latest-1
```

# container setting details
## httpd - mod_dav_svn
<details>

http protocol server (use http://)

## authentication
* password file : /var/svn/repos/conf/.htpasswd
```
docker exec -it httpd_svn bash
```
```
/usr/local/httpd/bin/htpasswd  -c /var/svn/repos/conf/.htpasswd harry
New password: harryssecret
Re-type new password: harryssecret
Adding password for user harry
exit
```

* ldap (optional)
    please edit /var/svn/repos/conf/httpd-svn.conf
</details>
