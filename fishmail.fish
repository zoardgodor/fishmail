#!/usr/bin/env fish

if not type -q curl
    echo "curl is not installed. Please install curl. Please read the README.md for installation instructions"
    exit
end

if not type -q jq
    echo "jq is not installed. Please install jq. Please read the README.md for installation instructions"
    exit
end
while true
clear
echo "FishMail"
echo "----------"
echo "1. Create a new email"
echo "2. Login"
echo "3. Read emails"
echo "q. Quit"
echo "-----"
read -P "Select an option: " option
switch $option
case 1
    set domain (curl -s https://api.mail.tm/domains | jq -r '.["hydra:member"][0].domain')
    # echo "$domain"
    read -P "Enter a name for your email (e.g. john) (Do not use spaces or @ or . or other special characters): " name
    if not string match -qr '^[a-zA-Z0-9]+$' $name
        echo "Invalid name. Please use only letters and numbers."
        sleep 5
    continue
    end

    set email "$name@$domain"
    echo "$email"
    read -P "Create a password: " password
    if string match -q '*"*' -- $password; or string match -q '*\\*' -- $password
        echo "Password cannot contain double quotes or backslashes. Please try again."
        sleep 5
        continue
    end
    echo "Write down your email and password if you want to use it later: $email Password: $password"
    read -P "Press enter to continue"
    clear
    set create (curl -s -X POST https://api.mail.tm/accounts \
                -H "Content-Type: application/json" \
                -d "{\"address\":\"$email\",\"password\":\"$password\"}")
    set asd (echo $create | jq -r '.id // empty')
    if test -z "$asd"
        echo "Error creating account:"
        echo $create
        read -P "Press enter to continue"
        continue
    end

    set token (curl -s -X POST https://api.mail.tm/token \
                -H "Content-Type: application/json" \
                -d "{\"address\":\"$email\",\"password\":\"$password\"}" | jq -r '.token')
    if test -z "$token"
        echo "Error logging in with your new account. Check your internet connection and try again."
        read -P "Press enter to continue"
        continue
    end
    if test "$token" = "null"
        echo "Error logging in with your new account. Try again with the Login option."
        read -P "Press enter to continue"
        continue
    end
    echo "Account created and logged in successfully. Use Read emails option to read your emails."
    # echo "Your token is: $token"
    read -P "Press enter to continue"
case 2
    read -P "Enter your email: " email
    read -P "Enter your password: " password
    set token (curl -s -X POST https://api.mail.tm/token \
                -H "Content-Type: application/json" \
                -d "{\"address\":\"$email\",\"password\":\"$password\"}" | jq -r '.token')
    if test "$token" = "null"
        echo "Error logging in."
        read -P "Press enter to continue"
        continue
    end
    echo "Logged in successfully. Use Read emails option to read your emails."
    # echo "Your token is: $token"
    read -P "Press enter to continue"
case 3
    if test -z "$token"
        echo "You are not logged in. Please login first, or create a new email."
        read -P "Press enter to continue"
        continue
    end
    if test "$token" = "null"
    echo "You are not logged in. Please login first, or create a new email."
    read -P "Press enter to continue"
    continue
    end
    set emails (curl -s https://api.mail.tm/messages \
        -H "Authorization: Bearer $token")
    echo $emails | jq -r '.["hydra:member"][] | "From: \(.from.address) | Subject: \(.subject) | Date: \(.createdAt) | Message: \(.intro)"'
    read -P "Press enter to continue"
case q
    exit
case '*'
    echo "Invalid option"
end
end