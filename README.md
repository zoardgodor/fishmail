# fishmail
A tempmail client written in Fish, using mail.tm API

## You need to install these packages:
Debian:
```bash
sudo apt install fish curl jq
```

Fedora:
```bash
sudo rpm install fish curl jq
```

## Usage

Make it executable:
```bash
chmod +x fishmail.fish
```

Execute:
```bash
./fishmail.fish
```

A menu with 3 options will appear:

## 1. Create a new email

It will ask for a name for the email. The name should consist of plain text. For example, "john" or "john123". It must not contain spaces, @, *, ., ,, -, or any other special characters. (You can use numbers)

After that, it will ask for a password

Write down the email and the password somewhere.

You will the be automatically logged in to new email.

(Important: If the email name is already in use, it will throw an error.)

## 2. Login

Here, it will ask for an existing, full email address and a password.

Then, if an account exists with these credentials, it will log you in.
Afterward, you will be able to read the emails.

## 3. Read emails

If you are logged in, it will display the emails you have received.

## About

This script is written by Zoárd Gódor
This script is uses the MAIL.TM API