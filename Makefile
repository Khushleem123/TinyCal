all: tinycalc

tinycalc.tab.c: tinycalc.y
	bison -d tinycalc.y

tinycalc.yy.c: tinycalc.l
	flex -o tinycalc.yy.c tinycalc.l

tinycalc: tinycalc.tab.c tinycalc.yy.c
	gcc -o tinycalc tinycalc.tab.c tinycalc.yy.c -lm

clean:
	rm -f tinycalc tinycalc.tab.* tinycalc.yy.c *.o
