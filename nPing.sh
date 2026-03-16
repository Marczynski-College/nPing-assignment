#!/bin/bash
#
# Check in 06, a Script to ping all network address within given range
# 

# Testing



# Declare Flags

VERBOSE=false
HELP=flase # although you could just handle this within the case
ip=
iparr=()
ENDIP=254
STARTIP=0
NUMPING=1

# Loop though all parameters, utilizing shift to go though
# will break out once parameters are exhausted
while true; do
	case "$1" in
		-v | --verbose ) VERBOSE=true; shift;;
		-h | --help ) 
			HELP=true
			echo "Purpose: Ping IP addresses in range"
			echo "The wildcard address should be replaced with x"
			echo "such as 192.168.x.x to ping all address within"
			echo "the 192.168.0.0/16 subnet"
			echo "Flags:"
			echo "-v | --verbose : verbose output DOESN'T DO ANYTHING"
			echo "-h | --help : displays this output"
			echo "-ip : sets the ip address to scan"
			echo "-startIP | -startip | -StartIP : sets the starting ip for x subnet (assumed 0)"
			echo "-endip | -endIP | -endIP : sets the ending ip for x subnet (assumed 254)"
			exit 
			shift;; # This shift is pointless
		-ip ) 	
			# I'm not going to try to do recussion within bash
			# Cut up the ip address
			ip=$1
			for i in $(seq 4) # we are assuming that there 4 octets
			do
				iparr+=($(echo $2 | cut -d "." -f $i))
				echo $i
				echo ${iparr[*]}
			done

			# octet1=$(echo $2 | cut -d "," -f 1)
			#$() [ 12][][]
			shift; shift;;

		-endip | -endIP | -endIP ) 
			echo "The end IP is $2"
		       	ENDIP=$2
			shift; shift;; 

		-startIP | -startip | -StartIP ) 
			echo "the start IP is $2"
			STARTIP=$2
		       	shift; shift;;
		-numPing ) 
			echo "num pings is set to $2"
			NUMPINGS=$2
			shift; shift;;
			
		* ) break ;;
	esac 
done



	#for i in ${iparr[*]}
	#do
	#	echo "something"
	#done

#case "$ip" in
#	$(([[:digit:]]{4}\.){3}x) )
#		for i in $(seq 0 254) # skip the broadcast address
#		do
#			echo "$(( ${iparr[1]}\.${iparr[2]}\.${iparr[3]}\.${i}  ))"
#			$(ping $((${iparr[1]}\.${iparr[2]}\.${iparr[3]}\.${i})))
#		done 
#		;;
#
#esac

######################################################
#
# Just look at where the x is in the broken up IP
#
#####################################################


if [[${iparr[0]} == "x"]]
then
	echo "The 1st octet is ${iparr[0]}"
	echo "x is in the 1st octet"

	for first in $(seq ${STARTIP} ${ENDIP}) #for the first octet
	do
		for second in $(seq 255)
		do
			for third in $(seq 255)
			do
				for fourth in $(seq 254)
				do
					ping -c ${NUMPING} "$first.$second.$third.$fourth"
				done
			done
		done
	done

elif [[ ${iparr[1]} == "x" ]]
then
	echo "The 2nd octet is ${iparr[1]}"
	echo "x is in the 2nd octet"
	for second in $(seq ${STARTIP} ${ENDIP}) # for the second octet
	do
		for third in $(seq 255)
		do
			for fourth in $(seq 254)
			do
				ping -c ${NUMPING} "${iparr[0]}.$second.$third.$fourth"
			done
		done
	done


elif [[ ${iparr[2]} == "x" ]]
then
	echo "The 3rd octet is ${iparr[2]}"
	echo "x is in the 3rd octet"

	for third in $(seq ${STARTIP} ${ENDIP}) # for the third octet
	do
		for fourth in $(seq 254)
		do
			ping -c ${NUMPING} "${iparr[0]}.${iparr[1]}.$third.$fourth"
		done
	done

elif [[ ${iparr[3]} == "x" ]]
then
	echo "The 4th octet is ${iparr[3]}"
	echo "x is in the 4th octet"
	for fourth in $(seq ${STARTIP} ${ENDIP}) # for the fourth octet
	do
		ping -c ${NUMPING} "${iparr[0]}.${iparr[1]}.${iparr[2]}.$fourth"
	done


else	
	echo "no x was specified"
fi


echo "Verbose:"
echo $VERBOSE
echo "Help:"
echo $Help

testarr=(1 2 3)
echo "Test arrays"
echo $testarr
echo "within loop"
for i in ${testarr[@]}
do
	echo $i
done

