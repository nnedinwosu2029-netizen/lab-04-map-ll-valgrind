build:
	rm -f ./a.out
	g++ -std=c++23 -g -Wall -pedantic -Werror main.cpp -Wno-psabi -Wno-unused-variable -Wno-unused-function -Wno-unused-but-set-variable

run:
	./a.out

valgrind:
	rm -f ./a.out
	g++ -std=c++23 -g -Wall -pedantic -Werror main.cpp -Wno-psabi -Wno-unused-variable -Wno-unused-function -Wno-unused-but-set-variable
	valgrind --tool=memcheck --leak-check=full --track-origins=yes ./a.out

clean:
	rm -f ./a.out

submit:
	/gradescope/gs submit 1288072 8080359 *.cpp *.h

commit:
	git add .
	git commit -m "${msg}"

push:
	git push
