set -e

HOST="mars.cse.iitb.ac.in"

read -p "CSE Username: " USERNAME
read -s -p "Password: " PASSWORD

echo
echo "Logging in..."

sshpass -p "$PASSWORD" ssh "$USERNAME@$HOST" "mkdir -p ~/public_html"

echo "Login successful!"

echo
echo "Uploading files..."

sshpass -p "$PASSWORD" scp -r * "$USERNAME@$HOST:~/public_html/"

echo
echo "Deployment successful!"
echo
echo "http://www.cse.iitb.ac.in/~$USERNAME/"
