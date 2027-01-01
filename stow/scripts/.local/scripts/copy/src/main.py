import sys
import pyperclip


def main():
    scratch = ""

    for path in sys.argv[1:]:
        with open(path, "r", encoding="utf-8") as fd:
            scratch += fd.read()

    pyperclip.copy(scratch)


if "__main__" == __name__:
    main()
