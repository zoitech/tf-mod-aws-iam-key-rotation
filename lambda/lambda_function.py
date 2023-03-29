import boto3
import json

def lambda_handler(event, context):

    client         = boto3.client('iam')
    users          = client.list_users()
    sts            = boto3.client('sts')
    paginator = client.get_paginator('list_users')

    response = sts.get_caller_identity()
    accountID = response["Account"]
    #print(f"Account ID: {accountID}")
    
    for response in paginator.paginate():
        for user in response["Users"]:
            #print(f"Username: {user['UserName']}, Arn: {user['Arn']}")
            response = client.attach_user_policy(
            UserName=user['UserName'],
            PolicyArn=(f"arn:aws:iam::{accountID}:policy/ManageOwnAccessKeys")
            )
