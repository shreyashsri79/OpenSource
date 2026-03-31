## The Open Source Audit — Project Report

**Student Name**: Shreyash Neeraj  
**Registration Number**: 24BCE10061  
**Course**: Open Source Software (OSS NGMC)  
**Chosen Software**: Apache HTTP Server (`httpd`)  

---

## 1. Introduction 

It is a backbone of modern computing systems, powering servers, operating systems, and developer tools around the world.

This report audits Apache HTTP Server (httpd) from a philosophical as well as a practical viewpoint. It covers various issues including origin, licensing, ethics, Linux usage, and a general place in the world of FOSS.

It is worth noting that Apache httpd is compared with some alternative systems in order to make a better choice in terms of openness and commercial viability.

This report is divided into four main parts:

Part A - Origin, licensing, ethics  
Part B - Linux usage  
Part C - Ecosystem  
Part D - Open source vs. alternative systems  
Part E - Shell scripting work

---

## Part A — Origin and Philosophy 

### A1. The problem Apache HTTP Server was created to solve

Prior to Apache, web servers such as NCSA HTTPd were difficult to scale and take a long time to improve. There were long delays in bug fixes, and implementing new features required significant code changes with no collaborative environment.

Apache was born as a collaborative patch system, which addressed:

Slow development cycles → faster development through collaboration
Inflexibility in architecture → a modular system (plug-and-play)
Vendor lock-in → completely open system

### A2. The license — what it actually says

The Apache HTTP Server is covered under the Apache License 2.0, which is a permissive open-source license.

The Apache License 2.0 complies with the four basic freedoms of free software:
- The software can be used for any purpose.
- The source code can be examined to see how the software works.
- The source code can be modified according to the needs of the user.
- The software can be redistributed in its original and modified forms.

The Apache License 2.0 is not a copyleft license, unlike the GPL, which forces developers to release their modified source code under the GPL license itself. Companies can use, modify, and distribute Apache, along with their proprietary software, without revealing their modifications.

The Apache License 2.0 offers a significant advantage over other open-source licenses in that it contains a patent grant clause, which grants users the right to use any patents filed on their contributions.

The Apache License 2.0 offers a balance of flexibility and protection, unlike other open-source licenses. The GPL offers strong protection to open-source software, but this protection forces developers to release their modified source code under the GPL license itself. 
### A3. The ethics of open source

However, open source also raises ethical issues.

One of the arguments for open source is that it promotes transparency and security. This is because, since the source codes are open, they can be audited and improved by a large number of people. It also promotes education, allowing people to learn from real-world systems.

However, not all software can be open source. There are some applications that need to be restricted because of security, intellectual property, and business issues.

The ethics of making money from open source is a complex topic. There are a number of companies that create businesses using open source software such as Apache and Linux. This is ethical if they contribute to the open source community in some way, such as through codes, money, or infrastructure support. However, if they profit from open source and contribute nothing to the community, then they are being unethical.

The phrase "standing on the shoulders of giants" describes how we, as developers, create new things on the shoulders of those who have created things before us. This is because open source promotes innovation, allowing people to create things without restrictions, thus allowing them to solve more complex problems. Even though, at

---

## Part B — Linux Footprint 

The Apache HTTP Server integrates well with the Linux operating system and can be installed as a package.

For the Fedora Linux distribution, Apache can be installed by running the following command:

sudo dnf install httpd

The files installed by Apache can be found in the following directories:

* Configuration files: /etc/httpd/. This directory includes the main configuration file, httpd.conf, and other configuration files in the conf.d/ directory.
* Logs: /var/log/httpd/. This directory includes the access and error logs.
* Main binary: /usr/sbin/httpd.

The Apache HTTP Server runs under a non-root account, which is named apache. This improves security because the account has restricted permissions, which can limit the impact of possible security vulnerabilities.

The Apache HTTP Server can be controlled using the systemctl command. The commands to start, stop, and monitor the server include:

sudo systemctl start httpd

sudo systemctl stop httpd

sudo systemctl status httpd

Linux distributions manage updates and security patches through their package managers. Updates to Apache are provided by maintainers and can be installed using commands like dnf upgrade. This ensures that systems remain secure and up to date without requiring manual compilation.

---

## Part C — The FOSS Ecosystem 

A broader ecosystem of open-source tools and technologies includes Apache HTTP Server.

It relies on elements like libraries like OpenSSL for secure communication and the Apache Portable Runtime (APR), which offers a standard interface for system-level operations. The interconnectedness of open-source software is demonstrated by these dependencies.

The LAMP stack, which consists of Linux, Apache, MySQL or MariaDB, PHP, Python, or Perl, was developed in large part thanks to Apache. This stack served as the basis for numerous early web applications and fueled the internet's explosive expansion.

Apache can serve as a load balancer, reverse proxy, or web server in contemporary architectures. It can handle a variety of use cases thanks to its modular design, from serving static files to handling dynamic content through various modules.

---

## Part D — Open Source vs Proprietary -


Apache can be compared with proprietary alternatives like Microsoft IIS or commercial web platforms.

Apache is free to use and modify. Proprietary solutions often come with licensing fees or subscriptions. When it comes to security, anyone can inspect and audit Apache's source code. In contrast, proprietary systems depend on internal reviews by the vendor.

Support models also vary. Apache relies on community support and third-party services, while proprietary systems usually offer official support and service agreements. This can make proprietary solutions more attractive for organizations needing guaranteed reliability.

Apache gives users full freedom to modify and customize the software, which makes it very flexible. Proprietary systems, however, generally limit modifications to configuration options and do not allow access to the source code.

Overall, Apache is well suited for developers, startups, and environments where flexibility and cost are important. Organizations may prefer proprietary solutions in enterprise settings where official support and reliable performance are essential.

---

## Part E — Shell Scripts

The script named script1_system_identity.sh generates a system identity report which includes system details about its hostname and user identity and kernel version. The system operates through two methods which include variable usage and command substitution. The system allows open-source data to become visible to users through its system data accessibility.

The script named script2_foss_package_inspector.sh analyzes all installed packages on the system while it fetches their respective details. The system implements its functionality through looping structures and conditional execution paths. The demonstration shows that open-source systems enable users to examine the software which they have installed.

The script named script3_disk_and_permission_auditor.sh verifies both disk space usage and file access rights throughout the system. The system performs its functions through two main components which include file operations and conditional logic pathways. The system demonstrates how open systems need both visibility and control for their proper functioning.

The script named script4_log_file_analyzer.sh analyzes log files to obtain valuable data. The system implements its functionality through text processing tools combined with input output redirection methods. The system demonstrates how logs can be used to conduct both debugging and monitoring activities.

The script named script5_manifesto_generator.sh creates a basic manifesto document which uses existing text as its foundation. The system uses string handling functions together with output redirection capabilities. The system connects to open-source philosophy through its focus on sharing and cooperative work.

---

## Conclusion 

The audit delivered technical and philosophical findings about open-source software through its evaluation of the system. The Apache HTTP Server project shows how collaborative development procedures produce infrastructure that meets both reliability and scalability requirements. The licensing model of the system enables organizations to adopt the software while they retain fundamental usage rights.

The Apache system implementation on Linux systems provided me with better knowledge about system services together with package management and system configuration techniques. The software development process discovered essential values which need to be open together with transparent operations and active community participation.

Open source functions as a development approach that requires developers to share responsibility for their work while promoting common progress.

---
  

