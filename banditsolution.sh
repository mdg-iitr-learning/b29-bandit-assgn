LEVEL0
ssh bandit0@bandit.labs.overthewire.org -p 2220 
putting password bandit0
LEVEL 0-1
a.	cd ..
b.	ls
c.	cd bandit0
d.	ls
e.	cat readme
password acquired: ZjLjTmM6FvvyRnrb2rfNWOZOTa6ip5If
f.	exit session
listed file using ls, used cat to read contents of the file readme to get the password.
LEVEL1-2
ssh bandit1@bandit.labs.overthewire.org -p 2220
a.	cd ..
b.	cd bandit1
c.	ls
d.	cat ./-
password acquired: 263JGJPfgU6LtdEvgfWU1XP5yac29mFx
e.	exit session
file name had -, so i used ./ with cat to access the file.
LEVEL 2-3
ssh bandit2@bandit.labs.overthewire.org -p 2220
a.	cd ..
b.	cd bandit2
c.	ls
d.	cat ./--spaces\ in\ this\ filename—
passwords acquired: MNk8KNH3Usiio41PRUEoDFPqfxLPlSmx
e.	exit session
used \ because the file contained spaces.
LEVEL 3-4
ssh bandit3@bandit.labs.overthewire.org -p 2220
a.	cd..
b.	cd bandit3
c.	ls -a
d.	output is . .. …Hiding-From-You
e.	cat./…Hiding-From-You
password acquired: 2WmrDFRmJIq3IPxneAaMGhap0pFhF3NJ
f.	exit session
used ls -a to list all the files including the hidden ones.
LEVEL 4-5
ssh bandit4@bandit.labs.overthewire.org -p 2220
a.	cd ..
b.	cd bandit4
c.	ls inhere
d.	file ./*
e.	cat ./-file07
password acquired: 4oQYVPkxZOOEOO5pTW81FB8j8lxXGUQw
f.	exit session
as there were multiple files, used file command to check their types. Then identified the readable file.
LEVEL 5-6
ssh bandit5@bandit.labs.overthewire.org -p 2220
a.	cd ..
b.	cd bandit5
c.	ls 
d.	ls inhere
e.	find . -type f -size 1033c ! -executable
type f for only files
1033c for size 1033 bytes
!- executable – not executable
f.	cat ./inhere/maybehere07/.file2
password acquired: HWasnPhtq9AVKe0dmk45nxy20cvUa6EG
g.	exit session
used find command with conditions like file size, type and permissions to locate the required file.
LEVEL 6-7
ssh bandit6@bandit.labs.overthewire.org -p 2220
a.	find / -type f -user bandit7 -group bandit6 -size 33c 2>/dev/null
type f for only files
user bandit7- to specify owner
group- to specify group
size 33c- 33 bytes
2>/dev/null – to hide permission errors
File paths and name acquired:
/var/lib/dpkg/info/bandit7.password
b.	cat /var/lib/dpkg/info/bandit7.password
password acquired: morbNTDkSW6jIlUc0ymOdMaLnOlFVAaj
c.	exit session
since the file was not in the correct directory, used find to search the entire system with filters and redirected erros using /dev/null to avoid permission messages.
LEVEL 7-8
ssh bandit7@bandit.labs.overthewire.org -p 2220
a.	cd..
b.	cd bandit7
c.	ls
d.	grep millionth data.txt
password acquired: dfwvzFQi4mU0wfNbFOe9RoWskMLg7eEc
e.	exit session
used grep to search for millionth inside the file.
LEVEL 8-9
ssh bandit8@bandit.labs.overthewire.org -p 2220
a.	cd ..
b.	cd bandit8
c.	sort data.txt | uniq -u
uniq -u is used to show only unique line, sorting is necessary for that.
         Password acquired: 4CKMh1JI91bUIZZPXDqGanal4xvAg0JM
d.	exit session
used sort to sort the file and trhen used uniq -u to find the line that appears only once.
LEVEL 9-10
ssh bandit9@bandit.labs.overthewire.org -p 2220
a.	cd bandit9
b.	ls
c.	string data.txt | grep ====
password acquired: FGUW5ilLVJrxX9kMYMmlN4MgbpfMiqey
d.	exit session
used strings command to extract readable text. used grep to filter lines containing specific pattern.
LEVEL 10-11
ssh bandit10@bandit.labs.overthewire.org -p 2220
a.	cd ../
b.	cd bandit10
c.	ls
d.	base64 -d data.txt
password acquired: dtR173fZKb0RRsDFSGsg2RWnpNVj3qRr
e.	exit session
used base64 -d to decode the file.
LEVEL 11-12
ssh bandit11@bandit.labs.overthewire.org -p 2220
a.	cd ../
b.	cd bandit11
c.	ls
d.	cat data.txt | tr 'A-Za-z' 'N-ZA-Mn-za-m'
tr to translate characters
'A-Za-z' all alphabets
'N-ZA-Mn-za-m' shifted by 13
Password acquired: 7x16WNeHIi5YkIhWsfFIqoognUTyj9Q4
e.	exit session
used tr command to shift characters by 13 positions.
LEVEL 12-13
ssh bandit12@bandit.labs.overthewire.org -p 2220
a.	mkdir /tmp/gojo
b.	cp data.txt /tmp/gojo
c.	cd /tmp/gojo
d.	xxd -r data.txt > data_binary
e.	file data_binary
f.	mv data_binary data_binary.gz
g.	gunzip data_binary.gz
h.	file data_binary
i.	mv data_binary data_binary.bz2
j.	bzip2 -d data_binary.bz2
k.	file data_binary
l.	mv data_binary data_binary.gz
m.	gunzip data_binary.gz
n.	file data_binary
o.	tar -xf data_binary
p.	ls
q.	file data5.bin
r.	tar -xf data5.bin
s.	ls
t.	file data6.bin
u.	mv data6.bin data6.bin.bz2
v.	bzip2 -d data6.bin.bz2
w.	file data6.bin
x.	tar -xf data6.bin
y.	ls
z.	file data8.bin
aa.	mv data8.bin data8.bin.gz
bb.	gunzip data8.bin.gz
cc.	ls
dd.	file data8.bin
ee.	cat data8.bin
password acquired: FO5dwFsc0cbaIiH0h8J2eUks2vdTDwAn
ff.	exit session
used xxd -r to convert hexdump back to binary. then used file command to identify each compression format and extracted it step-by-step using tools like gunzip, bzip2, and tar.
LEVEL 13-14
ssh bandit13@bandit.labs.overthewire.org -p 2220
a.	cd ../
b.	cd bandit13
c.	ls
d.	we get HINT sshkey.private
e.	open windows powershell
f.	run scp -P 2220 bandit13@bandit.labs.overthewire.org:sshkey.private 
g.	enter bandit13 password
h.	ssh -i sshkey.private bandit14@bandit.labs.overthewire.org -p 2220 (logging in using the key)
i.	cat /etc/bandit_pass/bandit14 (to acquire password.)
password acquired: MU4VWeTyJk8ROof1qqmcBPaLh7lDCPvS
j.	exit session
found a private SSH key, downloaded it and used it to log in to lext level using ssh -i .
LEVEL 14-15
ssh bandit14@bandit.labs.overthewire.org -p 2220
a.	open windows powershell
b.	login  to bandit14
c.	nc localhost 30000
d.	enter password for bandit14
password acquired: 8xCjnmgoKbGLhHFAZlGE5Tmu4M2tKJQo
e.	exit session
used nc(netcat) to connect to the given port and entered the password.
LEVEL 15-16
ssh bandit15@bandit.labs.overthewire.org -p 2220
a.	open windows powershell
b.	login to bandit 15
c.	openssl s_client -connect localhost:30001
d.	enter password for bandit15
password acquired: kSkvUpMQ7lBYyCM4GBPvCvT1BfWRy0Dx
e.	exit session
used openssl s_client to connect securely to the given port.
LEVEL 16-17
ssh bandit16@bandit.labs.overthewire.org -p 2220
a.	nmap -sV -p 31000-32000 localhost (to see open ports)
b.	port 31790 is ssl/unknown
c.	openssl s_client -connect localhost:31790
-----BEGIN RSA PRIVATE KEY-----
MIIEogIBAAKCAQEAvmOkuifmMg6HL2YPIOjon6iWfbp7c3jx34YkYWqUH57SUdyJ
imZzeyGC0gtZPGujUSxiJSWI/oTqexh+cAMTSMlOJf7+BrJObArnxd9Y7YT2bRPQ
Ja6Lzb558YW3FZl87ORiO+rW4LCDCNd2lUvLE/GL2GWyuKN0K5iCd5TbtJzEkQTu
DSt2mcNn4rhAL+JFr56o4T6z8WWAW18BR6yGrMq7Q/kALHYW3OekePQAzL0VUYbW
JGTi65CxbCnzc/w4+mqQyvmzpWtMAzJTzAzQxNbkR2MBGySxDLrjg0LWN6sK7wNX
x0YVztz/zbIkPjfkU1jHS+9EbVNj+D1XFOJuaQIDAQABAoIBABagpxpM1aoLWfvD
KHcj10nqcoBc4oE11aFYQwik7xfW+24pRNuDE6SFthOar69jp5RlLwD1NhPx3iBl
J9nOM8OJ0VToum43UOS8YxF8WwhXriYGnc1sskbwpXOUDc9uX4+UESzH22P29ovd
d8WErY0gPxun8pbJLmxkAtWNhpMvfe0050vk9TL5wqbu9AlbssgTcCXkMQnPw9nC
YNN6DDP2lbcBrvgT9YCNL6C+ZKufD52yOQ9qOkwFTEQpjtF4uNtJom+asvlpmS8A
vLY9r60wYSvmZhNqBUrj7lyCtXMIu1kkd4w7F77k+DjHoAXyxcUp1DGL51sOmama
+TOWWgECgYEA8JtPxP0GRJ+IQkX262jM3dEIkza8ky5moIwUqYdsx0NxHgRRhORT
8c8hAuRBb2G82so8vUHk/fur85OEfc9TncnCY2crpoqsghifKLxrLgtT+qDpfZnx
SatLdt8GfQ85yA7hnWWJ2MxF3NaeSDm75Lsm+tBbAiyc9P2jGRNtMSkCgYEAypHd
HCctNi/FwjulhttFx/rHYKhLidZDFYeiE/v45bN4yFm8x7R/b0iE7KaszX+Exdvt
SghaTdcG0Knyw1bpJVyusavPzpaJMjdJ6tcFhVAbAjm7enCIvGCSx+X3l5SiWg0A
R57hJglezIiVjv3aGwHwvlZvtszK6zV6oXFAu0ECgYAbjo46T4hyP5tJi93V5HDi
Ttiek7xRVxUl+iU7rWkGAXFpMLFteQEsRr7PJ/lemmEY5eTDAFMLy9FL2m9oQWCg
R8VdwSk8r9FGLS+9aKcV5PI/WEKlwgXinB3OhYimtiG2Cg5JCqIZFHxD6MjEGOiu
L8ktHMPvodBwNsSBULpG0QKBgBAplTfC1HOnWiMGOU3KPwYWt0O6CdTkmJOmL8Ni
blh9elyZ9FsGxsgtRBXRsqXuz7wtsQAgLHxbdLq/ZJQ7YfzOKU4ZxEnabvXnvWkU
YOdjHdSOoKvDQNWu6ucyLRAWFuISeXw9a/9p7ftpxm0TSgyvmfLF2MIAEwyzRqaM
77pBAoGAMmjmIJdjp+Ez8duyn3ieo36yrttF5NSsJLAbxFpdlc1gvtGCWW+9Cq0b
dxviW8+TFVEBl1O4f7HVm6EpTscdDxU+bCXWkfjuRb7Dy9GOtt9JPsX8MBTakzh3
vBgsyi/sN3RqRBcGU40fOoZyfAMT8s1m/uYv52O6IgeuZ/ujbjY=
-----END RSA PRIVATE KEY-----
d.	save this key 
e.	enter bandit 17 using ssh -i key bandit17@bandit.labs.overthewire.org -p 2220
scanned rsnge of ports using nmap. onnected using openssl s_client and received an SSH private key.
LEVEL 17-18
a.	diff passwords.new passwords.old
password acquired: x2gLTTjFwMOhQ8oWNbMN362QKxfRqGlO
b.	exit session
compared 2 files using diff to find the differences.
LEVEL 18-19
ssh bandit18@bandit.labs.overthewire.org -p 2220 cat readme
a.	we use cat readme during logging in so that .bashrc doesn’t run and log us out
password acquired: cGWpMaKXVwDUNgPAVJbWYuGHVn9zl3j8
b.	exit session
used cat readme during login itself, which prevented the logout and allowed me to read the password.
LEVEL 19-20
ssh bandit19@bandit.labs.overthewire.org -p 2220
a.	ls -l
b.	./bandit20-do ( it will show us how to do it)
c.	./bandit20-do cat /etc/bandit_pass/bandit20
Password acquired: 0qXahG8ZjOVMN9Ghs7iOWsCfZyXOUbYO
d.	Exit session
found a special executable file with elevated permissions. I used it to run a command that accessed the password file of the next level, which revealed the password.
LEVEL 20-21
ssh bandit20@bandit.labs.overthewire.org -p 2220
a.	cat /etc/bandit_pass/bandit20 > /tmp/mypassword
b.	nc -lvp 06087
c.	nc -lvp 06087 &
d.	./bandit20-do localhost 06087
e.	Entering bandit20 password
Password acquired: EeoULMCra2q0dSkYj561DX7s1CpBuOBt
f.	Exit session
used nc to create a listening port and then used the provided program to send the password to that port.
LEVEL 21-22
ssh bandit21@bandit.labs.overthewire.org -p 2220
a.	cd /etc/cron.d
b.	ls
c.	cat cronjob_bandit22
d.	cat /usr/bin/cronjob_bandit22.sh
e.	/tmp/t706lds9SORqQh9aMcz6ShpAoZKF7fgv
f.	cat /tmp/t706lds9SORqQh9aMcz6ShpAoZKF7fgv
password acquired: tRae0UfB9v0UzbCdn9cY0gQnds9GF58Q
g.	exit session
explored scheduled cron jobs and examined their scripts. the script stored the password in a temporary file.
LEVEL 22-23
ssh bandit22@bandit.labs.overthewire.org -p 2220
a.	cd /etc/cron.d
b.	cat cronjob_bandit23
c.	cat /usr/bin/cronjob_bandit23.sh
d.	echo I am user bandit23 | md5sum
e.	hash value: 8ca319486bfbbc3663ea0fbe81326349
f.	cat/ tmp/ 8ca319486bfbbc3663ea0fbe81326349
password acquired: 0Zf11ioIjMVN551jX3CmStKLYqjk54Ga
g.	exit session
analyzed the cron job script and saw that it generated a filename using an MD5 hash. i recreated the hash using the same input and accessed the corresponding file in /tmp
LEVEL 23-24
ssh bandit23@bandit.labs.overthewire.org -p 2220
a.	mkdir -p /tmp/mydir
b.	cd /tmp/mydir
c.	nano script.sh
d.	#!/bin/bash
e.	cat /etc/bandit_pass/bandit24 > /tmp/mydir/password.txt (inside script.sh)
f.	chmod +x script.sh 
g.	cp script.sh /var/spool/bandit24/foo/ 
h.	cat /tmp/mydir/password.txt
password acquired: gb8KRRCsshuZXI0tUuR6ypOFjiZbf3G8
cron job executed scripts from a specific directory. i created my own script to copy the password into a readable location and placed it in that directory. when the cron job ran, my script executed and saved the password.
LEVEL 24-25
ssh bandit24@bandit.labs.overthewire.org -p 2220
we write a loop to generate all combinations automatically
a.	cd /tmp
b.	mkdir brute
c.	cd brute
d.	for i in {0000..9999}; do echo " gb8KRRCsshuZXI0tUuR6ypOFjiZbf3G8 $i"; done > input.txt
e.	cat input.txt | nc localhost 30002 > output.txt
f.	cat output.txt
a lot of lines say wrong, but one will say correct and display the password.
Password acquired: iCi86ttT4KSNe1armKiwbQNmB3YJP3q4
g.	exit session

wrote a loop to generate all possible combinations and sent them along with the password using nc. the correct combination returned the next password.














