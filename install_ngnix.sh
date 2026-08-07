#!bin/bash

sudo apt-get-update
sudo apt-install ngnix
sudo systemctl start nginx
sudo systemctl enable nginx

echo "<h1> Hi from ec2 instance </h1>" | sudo tee > index.html