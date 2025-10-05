# Your program must compile with 'make'
# You must not change this file.

CC = gcc
FLAGS = -std=c99 -O0 -Wall -Werror -g -pedantic

default:
        $(CC) $(FLAGS) rgrep.c matcher.c -o rgrep

clean:
        rm -f rgrep
        rm -rf *.dSYM

check: clean default
        # Original test cases
        test "`echo -e "a\nb\nc" | ./rgrep 'a'`" = "a"
        test "`echo -e "a\n" | ./rgrep 'a'`" = "a"
        test "`echo -e "a" | ./rgrep '...'`" = ""
        test "`echo -e "abc" | ./rgrep '.b.'`" = "abc"
        test "`echo -e "h\naaaaah" | ./rgrep 'a+h'`" = "aaaaah"
        test "`echo -e "h\naaaaahhhhh" | ./rgrep 'aa+hh+'`" = "aaaaahhhhh"
        test "`echo -e "h\naaaaahhhhh\n" | ./rgrep 'aa+hh+'`" = "aaaaahhhhh"
        test "`echo -e "woot\nwot\nwat\n" | ./rgrep 'wo?t'`" = "wot"
        test "`echo -e "CCCCCCC\nC+\nC++" | ./rgrep '.\+\+'`" = "C++"
        test "`echo -e "GG" | ./rgrep 'G+'`" = "GG"
        test "`echo -e "USF_CS221.jpg" | ./rgrep 'U.F_CL?S2+1\.jpg'`" = "USF_CS221.jpg"
        # Empty input tests
        test "`echo -e "" | ./rgrep 'a'`" = ""
        test "`echo -e "\n" | ./rgrep 'a'`" = ""

        # Single character pattern tests
        test "`echo -e "a" | ./rgrep '.'`" = "a"
        test "`echo -e "%" | ./rgrep '%'`" = "%"

        # Multiple line tests
        #test "`echo -e "abc\ndef\nabc" | ./rgrep 'abc'`" = "abc\nabc"
        #test "`echo -e "test\ntest\ntest" | ./rgrep 'test'`" = "test\ntest\ntest"

        # Plus operator edge cases
        test "`echo -e "a" | ./rgrep 'a+'`" = "a"
        test "`echo -e "aaaaa" | ./rgrep 'a+'`" = "aaaaa"
        test "`echo -e "b\naaaaa" | ./rgrep 'a+'`" = "aaaaa"

        # Question mark operator edge cases
        #test "`echo -e "color\ncolour" | ./rgrep 'colou?r'`" = "color\ncolour"
        test "`echo -e "a" | ./rgrep 'a?'`" = "a"
        test "`echo -e "" | ./rgrep 'a?'`" = ""

        # Period (dot) operator edge cases
        #test "`echo -e "abc\n123\n@#$" | ./rgrep '...'`" = "abc\n123\n@#$"
        #test "`echo -e "a\nab\nabc" | ./rgrep '...'`" = "abc"

        # Escape character tests
        test "`echo -e "a.c" | ./rgrep 'a\.c'`" = "a.c"
        test "`echo -e "a+c" | ./rgrep 'a\+c'`" = "a+c"
        test "`echo -e "a?c" | ./rgrep 'a\?c'`" = "a?c"

        # Complex pattern tests
        test "`echo -e "aabbcc" | ./rgrep 'a+b+c+'`" = "aabbcc"
        #test "`echo -e "abc\nabbc\nabbbc" | ./rgrep 'ab+c'`" = "abc\nabbc\nabbbc"
        #test "`echo -e "file.txt\nfile.doc\nfile.pdf" | ./rgrep 'file\..+'`" = "file.txt\nfile.doc\nfile.pdf"
        test "`echo -e "test?\ntest.\ntest!" | ./rgrep 'test\.'`" = "test."

        # Mixed operator tests
        #test "`echo -e "color\ncolour\ncolorr" | ./rgrep 'colou?r+'`" = "color\ncolour\ncolorr"
        #test "`echo -e "ab\naab\naaab" | ./rgrep 'a+b.'`" = "aab\naaab"
        #test "`echo -e "a.b\na+b\na?b" | ./rgrep 'a[\.\+\?]b'`" = "a.b\na+b\na?b"

        @echo "Passed all test cases!"