# Load  -- load a csv fiel 
# View -- nan values if any ? drop that row
# Save -- save the cleaned data to a csv file
# Show -- Display the first 5 rows of the 

import pandas as pd
import ply.lex as lex
import ply.yacc as yacc

# Global dataframe
data = None

# ------------------------
# LEXER
# ------------------------

tokens = (
    'LOAD',
    'VIEW',
    'SAVE',
    'SHOW',
    'STRING',
)

t_LOAD = r'LOAD'
t_VIEW = r'VIEW'
t_SAVE = r'SAVE'
t_SHOW = r'SHOW'

def t_STRING(t):
    r'\'[^\']*\''
    t.value = t.value.strip("'")
    return t

t_ignore = ' \t\n'

def t_error(t):
    print(f"Illegal character '{t.value[0]}'")
    t.lexer.skip(1)

lexer = lex.lex()

# ------------------------
# PARSER
# ------------------------

def p_command_load(p):
    'command : LOAD STRING'
    global data
    try:
        data = pd.read_csv(p[2])
        print(f"Loaded {p[2]}")
    except Exception as e:
        print(f"Error loading file: {e}")

def p_command_view(p):
    'command : VIEW'
    global data
    if data is not None:
        before = len(data)
        data.dropna(inplace=True)
        after = len(data)
        print(f"Dropped {before - after} rows with NaN values.")
    else:
        print("No data loaded.")

def p_command_show(p):
    'command : SHOW'
    global data
    if data is not None:
        print(data.head())
    else:
        print("No data loaded.")

def p_command_save(p):
    'command : SAVE STRING'
    global data
    if data is not None:
        data.to_csv(p[2], index=False)
        print(f"Data saved to {p[2]}")
    else:
        print("No data loaded.")

def p_error(p):
    if p:
        print(f"Syntax error at '{p.value}'")
    else:
        print("Syntax error at EOF")

parser = yacc.yacc()

# ------------------------
# MAIN LOOP
# ------------------------

if __name__ == '__main__':
    while True:
        try:
            s = input('dsl > ')
        except EOFError:
            break
        if s.strip().lower() in ('exit', 'quit'):
            break
        parser.parse(s)
