echo "Select Game"
echo "1. hill climb (1kb size)"
echo "2. hill climb (500b size)"
echo "3. 3d shooter (4kb size)"
echo "4. 3d shooter (500b size)"
echo "5. flappy bird (500b size)"
read -p "Enter Number: " game

echo "Starting Game..."
if [ $game -eq 1 ]; then
	qemu-system-i386 -drive format=raw,file=hill1k.img
elif [ $game -eq 2 ]; then
	qemu-system-i386 -drive format=raw,file=hill500.img
elif [ $game -eq 3 ]; then
	qemu-system-i386 -drive format=raw,file=shooter4k.img
elif [ $game -eq 4 ]; then
	qemu-system-i386 -drive format=raw,file=shooter500.img
elif [ $game -eq 5 ]; then
	qemu-system-i386 -drive format=raw,file=flappy500.img
else
	echo "Game not in the list"
fi
