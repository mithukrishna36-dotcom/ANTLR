Exp4.g4 grammar exp4; prog : expr EOF{System.out.println($expr.val); } ;
expr returns [double val]
: '('e=expr')'               { $val=$e.val; }
|  <assoc=right>  a=expr '^' b=expr {$val = Math.pow($a.val,$b.val); }
| a=expr '+'  b=expr       {$val = $a.val+$b.val;}
| a=expr '/'  b=expr       {$val = $a.val/$b.val;}
| a=expr '*'  b=expr       {$val = $a.val*$b.val;}
| a=expr '-'  b=expr       {$val = $a.val-$b.val;}
|NUMBER     {$val=Double.parseDouble($NUMBER.text);};
NUMBER:[0-9]+('.'[0-9]+)?; WS:[\t\r\n]+→skip;
