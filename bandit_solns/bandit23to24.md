I have created myscript in the temporary folder and changed it permission to 777 , similarly created a text file where I can get my password with the same permission 777 Since the cron is executing each file and deleting it so I have copied the file in the folder using the command  cp /tmp/tmp.QZY5JTl8FH/myscript.sh /var/spool/bandit24/foo/script2.s since the executing file is operating over this folder in each 1 min gap 
my script was 
#!/bin/bash
cat /etc/bandit_pass/bandit24 > /tmp/tmp.QZY5JTl8FH/password.txt

Pwd = gb8KRRCsshuZXI0tUuR6ypOFjiZbf3G8