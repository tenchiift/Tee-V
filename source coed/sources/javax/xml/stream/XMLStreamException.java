package javax.xml.stream;

/* JADX INFO: loaded from: classes3.dex */
public class XMLStreamException extends Exception {
    protected Location location;
    protected Throwable nested;

    public XMLStreamException() {
    }

    public XMLStreamException(String str) {
        super(str);
    }

    public XMLStreamException(String str, Throwable th2) {
        super(str);
        this.nested = th2;
    }

    public XMLStreamException(String str, Location location) {
        super("ParseError at [row,col]:[" + location.getLineNumber() + "," + location.getColumnNumber() + "]\nMessage: " + str);
        this.location = location;
    }

    public XMLStreamException(String str, Location location, Throwable th2) {
        super("ParseError at [row,col]:[" + location.getLineNumber() + "," + location.getColumnNumber() + "]\nMessage: " + str);
        this.nested = th2;
        this.location = location;
    }

    public XMLStreamException(Throwable th2) {
        this.nested = th2;
    }

    public Location getLocation() {
        return this.location;
    }

    public Throwable getNestedException() {
        return this.nested;
    }
}
