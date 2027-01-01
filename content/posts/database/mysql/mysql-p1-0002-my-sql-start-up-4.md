---
url: mysql-p1-0002
title: My sql start up
chapters:
  - My sql start up
subtitle: My sql start up
description: In this post We know about ****
categories:
  - புகைப்படம்
tags:
  - NoTags
companies: []
date: 2007-10-05 18:00:00
lastmod: 2007-10-05 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
---

checking all
Create &amp; Self-Host Websites in 60 Seconds!

With Advanced, High-Performance Web Server Software using Apache, PHP, MySQL - for Windows WampDeveloper Pro enables professionals, average users, and businesses to rapidly create &amp; deploy websites using Apache (web server), PHP (language), and MySQL (database).

With WampDeveloper Pro creating websites is a 1-click process.

A complete web development and website hosting platform on which to create standards-based dynamic HTML + CSS + JavaScript sites running on PHP and MySQL!
Performance Optimized. Secured. And Fully Supported!
Built on standards and best-practices, with 7+ years of web-development and website hosting experience! (since 2003)
Now comes standard with WordPress, Drupal, Joomla, Magento, phpBB and MediaWiki (1-click install in any website and URL)!
Host websites after a simple 60 seconds 1-click installation!
System Tab - Control Apache, MySQL, and other Services. Get web server status reports. IP information. And much more.
Websites Tab - Add and manage websites with a single click.
Local DNS Tab - Select DNS settings for your websites.
Web Applications Tab - Automatically install WordPress, Drupal, Joomla, Magento, phpBB3, and MediaWiki.
Proxy Pass Tab - Proxy specific requests to backend Tomcat, IIS, and Nginx servers.
Components Tab - Select versions of Apache, PHP, and MySQL to use with a single click.

MySQL 5.1.56 for Windows XP/Vista/7

Building a Web Server, for Windows Requirements

None

Download

Package(win32 binary, non-installer version) : Select mysql-noinstall-5.1.56-win32.zip

Our Configuration

%SYSTEMROOT% : C:\Windows
Install to : C:\www\mysql

Setup

Unpack as C:\www\mysql-5.1.56-win32
Rename directory C:\www\mysql-5.1.56-win32 to C:\www\mysql
Copy MySQL configuration file C:\www\mysql\my-medium.ini (or your choice of one of the other included my-*.ini files) to your %SYSTEMROOT% directory
Rename file %SYSTEMROOT%\my-medium.ini (or the copied over my-*.ini file) to my.ini
Edit %SYSTEMROOT%\my.ini

Under Sections &quot;[client]&quot; and &quot;[mysqld]&quot;, edit...

socket = C:/www/tmp/mysql.sock
Under Section &quot;[mysqld]&quot;, insert...

basedir = C:/www/mysql/
datadir = C:/www/mysql/data/

MySQL Server Binaries MySQL ships with a number of server binaries to choose from. For standard/typical use and functionality, the preference is for server binary 'mysqld'.

mysqld.exe: Support for symbolic links, InnoDB and BDB transactional tables, and named pipes.
mysql-debug.exe: Compiled with full debugging and automatic memory allocation checking, symbolic links, and InnoDB and BDB transactional tables.

Startup MySQL can be installed as a Service (automatic or manual start-up) or started as a standalone console application. The MySQL server can be configured to listen (and communicate) on all interfaces (0.0.0.0), the loopback (127.0.0.1), or any other address. The MySQL server can also be configured to skip networking (TCP/IP) and/or connect via named-pipes (sockets).

Install the MySQL process as a Service.

[Default] Listen on all interfaces (0.0.0.0)...

For MySQL automatic start (but not this first time): mysqld --install Or for MySQL manual start only: mysqld --install-manual
Other options (edit my.ini), section '[mysqld]', insert...

Listen on loopback only (127.0.0.1)...
bind-address=127.0.0.1
Do not use TCP/IP (IP addresses and ports) for connections, use named-pipes...
bind-address=localhost skip-networking enable-named-pipe [Note option socket=C:/www/tmp/mysql.sock (default is &#039;socket=MySQL&#039; for mysql and php) under sections &#039;[client]' and '[mysqld]'; Make sure the specifed dir exists; Make sure to fill php.ini options mysql[i].default_socket = C:/www/tmp/mysql.sock and mysql[i].default_host = localhost; Use mysql[i]_connect('localhost:/www/tmp/mysql.sock', 'user', 'password')]
Start the MySQL Service...
...&gt; NET START MySQL
Start MySQL as a standalone console application.

C:\www\mysql\bin&gt; mysqld --standalone --console
[option &#039;--standalone&#039;: Dummy option to start as a standalone server; can be omitted and have the same effect]
[option &#039;--console&#039;: Write error output on screen (as opposed to error log)]
Other command line arguments...

IP address to bind to: --bind-address=127.0.0.1
Bypass TCP/IP with named pipes: --skip-networking --enable-named-pipe --socket=mysql.sock
[option &#039;--skip-networking&#039;: do not use TCP/IP -- only valid for localhost]
[option &#039;--enable-named-pipe&#039;: allows connections to other NT machines without being dependant on a specific network layer (TCP/IP or IPX)]
[option &#039;--socket=...&#039;: name of nt-pipe/socket to use for option &#039;--enable-named-pipe&#039;]

Cleanup

Create a password for the 'root' mysql account...

C:\www\mysql\bin&gt; mysqladmin -u root password set-root-password-here
Delete all insecure users...

Access the MySQL prompt...

C:\www\mysql\bin&gt; mysql -u root -p
Display all databases, accounts, and access controls to individual databases...

mysql&gt; SHOW DATABASES;
mysql&gt; SELECT User, Host, Password FROM mysql.user;
mysql&gt; SELECT Host, Db, User, Select_priv FROM mysql.db;
Remove all initial accounts except 'root@localhost'; remove 'test' database and privileges set...

Remove anonymous users: mysql&gt; DELETE FROM mysql.user WHERE User='';
Remove remote root: mysql&gt; DELETE FROM mysql.user WHERE User='root' AND Host != 'localhost';
Remove test database: mysql&gt; DROP DATABASE test;
Remove privileges on test database: mysql&gt; DELETE FROM mysql.db WHERE Db = 'test' OR Db = 'test\\_%';
mysql&gt; FLUSH PRIVILEGES;
Exit.

mysql&gt; quit;

Running MySQL All commands are run from the command line and directory C:\www\mysql\bin (unless the mentioned dir is under the PATH)

Enter the command-line interface...
&gt; mysql -u root -p
Stop the MySQL Service (one of two ways)...
&gt; NET STOP MySQL
&gt; mysqladmin -u root -p shutdown
Uninstall the MySQL Service...
&gt; mysqld --remove
Shutdown the standalone console MySQL application (one of two ways)...
&gt; mysqladmin -u root -p shutdown [Note that this is done from another cmd.exe window]
Ctrl-C under the cmd.exe window it was started from

Help All commands are run from the command line and directory C:\www\mysql\bin (unless the mentioned dir is under the PATH)

Display the MySQL command-line interface (shell) options...
&gt; mysql --help
Display mysqld options...
&gt; mysqld --help
Display MySQL version information...
&gt; mysqladmin -V
See what values a running MySQL server is using...
&gt; mysqladmin -u &lt;user&gt; -p&lt;password&gt; variables
Display information...
&gt; mysqladmin -u &lt;user&gt; -p&lt;password&gt; version status proc
Update password for MySQL user 'root' (from the MySQL shell)...
mysql&gt; UPDATE mysql.user SET Password=PASSWORD('root-password') WHERE User='root';
mysql&gt; FLUSH PRIVILEGES;

