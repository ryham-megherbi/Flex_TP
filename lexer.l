%{
#include <stdio.h>
%}

DIGIT     [0-9]
LETTER    [a-zA-Z_]
ID        {LETTER}({LETTER}|{DIGIT})*
INTEGER   {DIGIT}+
FLOAT     {DIGIT}+\.{DIGIT}+

%%

"int"|"float"|"char"|"double"|"void"|"if"|"else"|"while"|"for"|"return"|"main" {
    printf("KEYWORD: %s\n", yytext);
}

{ID}            { printf("IDENTIFIER: %s\n", yytext); }
{FLOAT}         { printf("FLOAT NUMBER: %s\n", yytext); }
{INTEGER}       { printf("INTEGER NUMBER: %s\n", yytext); }

\"[^\"\n]*\"    { printf("STRING: %s\n", yytext); }

"//".*          { printf("COMMENT: %s\n", yytext); }

"=="|"!="|"<="|">="|"&&"|"||"|"++"|"--" {
    printf("OPERATOR: %s\n", yytext);
}
"+"|"-"|"*"|"/"|"%"|"="|"<"|">"|"!" {
    printf("OPERATOR: %s\n", yytext);
}

"("|")"|"{"|"}"|"["|"]"|";"|","  {
    printf("DELIMITER: %s\n", yytext);
}

[ \t\n]+        ;

.               { printf("UNKNOWN: %s\n", yytext); }

%%

int main()
{
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}
