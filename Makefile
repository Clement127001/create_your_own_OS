GPPARAMS = -m32
ASPARAMS = --32

objects = loader.o kernel.o

0: %.cpp
	g++ $(GPPARAMS) -o $@ -c $<
	
0: %.s
	as $(ASPARAMS) -o $@ -c $<

mykernel.bin: linker.ld $(objects)
	ld $(LDPARAMS) _T $< -o $@ $(objects)

install: mykernel.bin
	sudo cp $< /boot/mykernel.bin