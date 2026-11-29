Ziel des Programms ist es, alle Primzahlen zwischen 0 und 1000 mithilfe des Siebs des Eratosthenes zu ermitteln.

Dazu lege ich ein Array mit 1001 Elementen im Speicher an. Jedes Element steht für eine Zahl und wird zunächst mit dem Wert true initialisiert. Die Zahlen 0 und 1 werden anschließend auf false gesetzt, da sie keine Primzahlen sind und ich ab der 2 die Zahlen überprüfen werde.

Danach werden nacheinander die Vielfachen der Primzahlen gestrichen. Dazu wird zunächst geprüft, ob eine Zahl noch als Primzahl mit true markiert ist. Ist dies der Fall, werden alle ihre Vielfachen ab ihrem Quadrat auf false gesetzt.

Dieser Vorgang wird bis zur Wurzel der maximalen Zahl wiederholt. Alle anschließend noch mit true markierten Zahlen sind Primzahlen.

Um die gefundenen Primzahlen abzuspeichern, zähle ich zunächst alle Elemente, die noch mit true markiert sind. Anschließend erstelle ich ein neues Array mit genau so vielen Elementen. In dieses Array werden dann die Primzahlen übertragen. Dazu durchlaufe ich das ursprüngliche Array und speichere den jeweiligen Index in das neue Array, wenn das Element mit true markiert ist.




Aufbau des Speichers

Datentypen Byte: DCB Halbwort: DCW

Für das Programm werden zwei Speicherfelder benötigt.

Das erste Feld prim enthält 1001 Elemente. Jedes Element steht für eine Zahl zwischen 0 und 1000 und speichert, ob diese Zahl eine Primzahl ist. Dafür wird ein Byte pro Element verwendet. Der Wert 1 steht für true und der Wert 0 für false.

Das zweite Feld primZahlen enthält die gefundenen Primzahlen. Da es zwischen 2 und 1000 insgesamt 168 Primzahlen gibt, werden dafür 168 Elemente benötigt. Jedes Element speichert eine Primzahl als Halbwort (2 Byte).


Grafische darstellung?
