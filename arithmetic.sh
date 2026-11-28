#!/bin/bash
echo "Enter your first number"
read number1
echo "Enter your second number"
read number2

addition=$(($number1 + $number2))
echo "$number1 + $number2 = $addition"

subtraction=$(($number1 - $number2))
echo "$number1 - $number2 = $subtraction"

multiplication=$(($number1 * $number2))
echo "$number1 x $number2 = $multiplication"

if [ $number2 -eq 0 ]
then
    echo "Cannot divide by 0"
else
    division=$(($number1 / $number2))
    echo "$number1 / $number2 = $division"
fi

