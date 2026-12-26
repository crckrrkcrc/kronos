MODULE loadref;
IMPORT LoadA;
IMPORT LoadB;
IMPORT counter: LoadCount;
IMPORT io: StdIO;
BEGIN io.print("LOAD M %d\n",counter.next()) END loadref.
