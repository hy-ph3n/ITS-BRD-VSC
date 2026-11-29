public class App {
    
    public void sieb()
    {
        // Erstelle ein Array mit 1001 Werten
        int maxPrim = 1001;
        boolean[] prim = new boolean[maxPrim];

        // Setze alle Werte zunächst auf true
        for (int i = 0; i < prim.length; i++)
        {
            prim[i] = true;
        }
        
        // Setze die Werte für 0 und 1 auf false, da sie keine Primzahlen sind
        prim[0] = false;
        prim[1] = false;
        
        // Durchlaufe alle Zahlen ab 2 bis zur Quadratwurzel der letzten Zahl
        for (int i = 2; i * i < maxPrim; i++)
        {
            // Wird nur ausgeführt, wenn i noch als Primzahl markiert ist
            if (prim[i])
            {
                // Setze alle Vielfachen von i ab i * i auf false
                for (int j = i * i; j < maxPrim; j += i)
                {
                    prim[j] = false;
                }
            }
        }

        // Zähle alle noch als Primzahl markierten Zahlen
        int PrimZähler = 0;
        
        for (int i = 0; i < maxPrim; i++)
        {
            // Prüfe, ob die aktuelle Zahl noch als Primzahl markiert ist
            if (prim[i])
            {
                // Erhöhe den Zähler um eins
                PrimZähler++;
            }
        }

        // Erstelle ein neues Array mit genau so vielen Elementen,
        // wie Primzahlen gefunden wurden
        Integer[] primZahlen = new Integer[PrimZähler];
        
        // Initialisiere den Index für das Ergebnisarray
        int primZahl = 0;

        // Durchlaufe das ursprüngliche Array, um die Primzahlen zu übertragen
        for( int i = 0; i < maxPrim; i++)
        {
            // Prüfe, ob die aktuelle Zahl eine Primzahl ist
            if (prim[i])
            {
                // Speichere den aktuellen Array-Index als Primzahl im Ergebnisarray
                primZahlen[primZahl] = i;

                // Erhöhe den Schreibindex für das Ergebnisarray
                primZahl++;
            }
        }
        for (int i = 0; i < primZahlen.length; i++)
            {

                System.out.print(primZahlen[i]);
            }
    }
    
}
