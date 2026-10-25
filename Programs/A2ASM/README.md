Anw01 Hier wird die Adresse im RAM (von VariableA also 0xbeef) in R0 geladen.
Anw02 Hier wird über die in R0 gespeicherte Adresse der erste byte(0xef) von VariableA in R2 geladen.
Anw03 Hier wird über die in R0 gespeicherte Adresse der zweite byte(0xbe) von VariableA in R3 geladen.
Anw04 Hier wird der in R2 gespeicherte byte um 8 bit nach links verschoben(0xef => 0xef00).
Anw05 Hier wird der in R3 geladene Byte mit dem in R2 geladenen Byte, in R2 kombiniert(0xef00 & 0xbe => 0xefbe)
Anw06 Hier werden die beiden bytes von R2 an der in R0 gespeicherten Adresse im RAM Gespeichert.