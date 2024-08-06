fwled: main.c
	gcc --std=c99 main.c -o fwled
	sudo chown root fwled
	sudo chmod u+s fwled

install: fwled
	sudo mv fwled /usr/bin/

clean:
	rm -f fwled