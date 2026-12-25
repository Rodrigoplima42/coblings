"""Colore os exemplos de código da teoria, como um editor faria."""

import re

from terminal import amarelo, ciano, magenta, verde

PALAVRAS = """
    ACCEPT ACCESS ADD ADVANCING AFTER ALL ALSO AND ASCENDING ASSIGN AT BY CALL CANCEL CLOSE COMMA COMPUTE
    CONFIGURATION CONTENT CONTINUE CONVERTING COPY CYCLE DATA DATE DECIMAL-POINT DELIMITED DEPENDING DESCENDING
    DISPLAY DIVIDE DIVISION DYNAMIC ELSE END END-ADD END-CALL END-COMPUTE END-DIVIDE END-EVALUATE END-IF
    END-MULTIPLY END-PERFORM END-READ END-SEARCH END-STRING END-SUBTRACT END-UNSTRING END-WRITE ENVIRONMENT ERROR
    EVALUATE EXIT EXTEND FD FILE FILE-CONTROL FOR FROM FUNCTION GIVING GO GOBACK I-O IDENTIFICATION IF INDEXED
    INITIALIZE INPUT INPUT-OUTPUT INSPECT INTO INVALID IS KEY LENGTH LINE LINKAGE MODE MOVE MULTIPLY NEAREST-EVEN
    NEXT NO NOT OCCURS OF ON OPEN OPTIONAL OR ORGANIZATION OTHER OUTPUT OVERFLOW PERFORM PROCEDURE PROGRAM
    PROGRAM-ID RANDOM READ RECORD REDEFINES REFERENCE REMAINDER REPLACING REWRITE ROUNDED RUN SEARCH SECTION
    SELECT SEQUENTIAL SET SIZE SORT SPECIAL-NAMES STATUS STOP STRING SUBTRACT TALLYING TEST THRU TIMES TO TRUE
    UNSTRING UNTIL UP USING VALUE VARYING WHEN WITH WORKING-STORAGE WRITE YYYYMMDD
    SPACE SPACES ZERO ZEROS
""".split()

# A ordem importa: dentro de um texto ou de um comentário, nada mais é colorido. Um nome pode ter
# hífen e números, então uma palavra só vale inteira.
PARTES = re.compile(
    rf"""
    (?P<comentario>\*>.*)
    |(?P<texto>"[^"]*"|'[^']*'|==.*?==)
    |(?P<tipo>\bPIC\ +\S+?(?=\.?(?:\s|$))|(?<![\w-])(?:COMP-3|COMP|FILLER)(?![\w-]))
    |(?P<palavra>(?<![\w-])(?:{"|".join(sorted(PALAVRAS, key=len, reverse=True))})(?![\w-]))
    |(?P<numero>(?<![\w-])\d+(?:\.\d+)?(?![\w-]))
    """,
    re.VERBOSE | re.IGNORECASE,
)
CORES = {"comentario": verde, "texto": amarelo, "tipo": ciano, "palavra": magenta, "numero": amarelo}


def colorir(codigo):
    return PARTES.sub(lambda parte: CORES[parte.lastgroup](parte[0]), codigo)
