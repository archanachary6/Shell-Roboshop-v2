#!/bin/bash

source ./common.sh
check_root 
cp rabbitmq.repo /etc/yum.repos.d/rabbitmq.repo
validate $? "RabbitMQ repo file copied" 

dnf install erlang rabbitmq-server -y
validate $? "Installing Erlang and RabbitMQ server"

systemctl enable rabbitmq-server
validate $? "Enabling RabbitMQ service"
systemctl start rabbitmq-server
validate $? "Starting RabbitMQ service"
rabbitmqctl list_users | grep -qw "roboshop"

if [ $? -ne 0 ]; then
    rabbitmqctl add_user roboshop roboshop123 &>> $logs_file
    validate $? "Creating RabbitMQ user for Roboshop"    
else
    echo -e "$(timestamp) [INFO] RabbitMQ user already exist...${Y}SKIPPING${N}" 
fi

rabbitmqctl set_permissions -p / roboshop ".*" ".*" ".*" &>> $logs_file
validate $? "Setting permissions for RabbitMQ user for Roboshop"
total_time()
