import sys
from pylox.scanner import Scanner


hadError = False

def report(line, where, message):
    print(f'[line {line}] Error{where}: {message}')
    hadError = True

def error(line, message):
    report(line, '', message)

def run(source):
    scanner = Scanner(source)
    tokens = scanner.scanTokens()

    for token in tokens:
        print(token)

def run_file(path):
    with open(path, 'r') as file:
        source = file.read()
    run(source)

    if hadError:
        sys.exit(65)

def run_prompt():
    while True:
        try:
            line = input('> ')
            run(line)
            hadError = False
        except EOFError:
            break

if __name__ == "__main__":
    if len(sys.argv) > 2:
        print("Uso: pylox [script]")
        sys.exit(64)
    elif len(sys.argv) == 2:
        run_file(sys.argv[1])
    else:
        run_prompt()
