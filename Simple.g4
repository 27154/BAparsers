grammar Simple;
program: line* EOF;
line: statement | ifBlock | whileBlock;
statement: (assignment | functionCall) ';';
ifBlock: 'if' expression block ('else' elifblock)?;
elifblock: block | ifBlock;
whileBlock: WHILE expression block ('else' elifblock)?;
WHILE: 'while' | 'until';
assignment: IDENTIFIER '=' expression;
functionCall: IDENTIFIER '(' (expression (',' expression)*)?')';
expression
: constant                             #constantExpression
| IDENTIFIER                           #identifierExpression
| functionCall                         #functionCallExpression
| '(' expression')'                    #parenthesizedExpression
| '!' expression                       #notExpression
| expression multOp expression         #multiplicativeExpression
| expression addOp expression          #additiveExpression
| expression compareOp expression      #comparisonExpression
| expression logicalOp expression      #logicalExpression
;
multOp: '*' | '/' | '%';
addOp:  '+' | '-';
compareOp: '==' | '!=' | '>' | '<' | '>=' | '<=';
logicalOp: LOGICAL_OPERATOR;
LOGICAL_OPERATOR: 'and' | 'or' | 'xor';
constant: INTEGER | FLOAT | STRING | LOGICAL | NULL;
INTEGER: [0-9]+;
FLOAT: [0-9]+ '.' [0-9]+;
STRING: '"' ~'"'* '"' | '\'' ~'\''* '\'';
LOGICAL: 'true' | 'false';
NULL: 'null';
block: '{' line* '}';
WS: [ \t\r\n]+ -> skip;
IDENTIFIER: [a-zA-Z0-9_][a-zA-Z0-9_]*;