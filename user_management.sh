#!/bin/bash
#1)Menu
admin=$(whoami)
write_log(){
	echo "$admin $1 $2" &>>user_managment.log

}
while true
do
echo "------- User management ------"
echo "1) Adduser"
echo "2) Deleteuser"
echo "3) Check user"
echo "4) List users"
echo "5) Change password"
echo "6) Lock user"
echo "7) Unlock user"
echo "8) exit"

read -p "Choose your option : " option

adduser(){
read -p "Enter a Username : " Username
if  id "$Username" &>/dev/null  
then 
	echo "This username exsisted "
else
        sudo useradd -m $Username 
       	sudo passwd $Username

        echo "User created Succesfully"
	write_log created "$Username"
fi
}

Userdelete(){
read -p "Enter the username: " Username	
if id "$Username" &>/dev/null
then
	sudo userdel -r $Username
        write_log deleted "$Username"

else
	echo "This user is not existed"
fi
}

Check_User(){
read -p "Enter the username: " Username	
if id "$Username" &>/dev/null
then
	echo $(id "$Username")
        write_log checked "$Username"

else
	echo "this user not existed"
fi
}

list_users(){
	cat /etc/passwd
        write_log listed "$Username"

}

password(){
read -p "Enter the username: " Username
if id "$Username" &>/dev/null
then
        sudo passwd $Username
	echo "Password changed"
        write_log changed_password "$Username"
	
else
        echo "this user not existed"
fi
}

lock_user(){
read -p "Enter the username: " Username
if id "$Username" &>/dev/null
then
        sudo usermod -L $Username
	echo "User locked"
        write_log locked "$Username"

else
        echo "this user not existed"
fi
}

Unlock_user(){
read -p "Enter the username: " Username
if id "$Username" &>/dev/null
then
        sudo usermod -U $Username
        echo "User Unlocked"
        write_log unlocked "$Username"
	
else
        echo "this user not existed"
fi
}
case $option in
	1)adduser
		;;
	2)Userdelete
		;;
	3)Check_User
		;;
	4)list_users
		;;
	5)password
		;;
	6)lock_user
		;;
	7)Unlock_user
		;;
	8)echo "Goodbye"
	break	;;

	9)
		echo"Invalid number"
                ;;	
esac
done

