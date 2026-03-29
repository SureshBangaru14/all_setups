apt update 
apt install unzip -y
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install



commands:

PATH:  cat .aws/credentials   &&  cat .aws/config 


aws s3 ls 			: to list the buckets
aws s3 ls s3://bucketname	: to list files inside the bucket
aws s3 mb s3://newbucket	: to create a bucket
aws s3 rb s3://newbucket	: to delete a bucket
aws s3 cp file s3://bucket	: to copy file1 to bucket
aws s3 cp copy-s3-uri .		: to copy files from bucket to server
aws s3 cp foldername s3://bucket --recursive : to copy folder to bucket
aws s3 sync s3://bucket1 s3://bucket2	: to copy all files from one bucket to another.

EC2:

aws ec2 run-instances --image-id ami-0ecb62995f68bb549 --instance-type t3.micro --count 1
aws ec2 describe-instances   : to show complete info of all the servers
aws ec2 stop-instances --instance-ids i-054a200a4effc917c
aws ec2 start-instances --instance-ids i-054a200a4effc917c
aws ec2 terminate-instances --instance-ids i-054a200a4effc917c

IAM:
aws iam list-users		: TO LIST IAM USERS
aws iam list-groups		: TO LIST IAM GROUPS
aws iam list-roles		: TO LIST IAM ROLES

aws iam create-group --group-name devops
aws iam create-user --user-name sureshabc
aws iam create-role --role-name demorole

aws iam delete-group --group-name devops
aws iam delete-user --user-name sureshabc
aws iam delete-role --role-name demorole
