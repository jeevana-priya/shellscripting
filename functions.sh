!#/bin/bash
USERID=$(id -u)

if[USERID -ne 0];then
    echo "use root user"
    exit 1
fi

VALIDATE(){
    if[$2 -ne 0];then
        echo "$1 installation failed"
        exit 1
    else
        echo "$1 installation successful"
    fi
}

dnf list installed mysql

if[$? -eq 0];then
    echo "mysql installed"
else
    echo "installing mysql"
    dnf insall mysql -y
    VALIDATE mysql $?
fi

dnf list installed ngnix
if[$? -eq 0];then
    echo "ngnix installed"
else
    echo "installing ngnix"
    dnf insall ngnix -y
    VALIDATE ngnix $?
fi