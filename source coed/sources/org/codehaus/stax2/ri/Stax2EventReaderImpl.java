package org.codehaus.stax2.ri;

import androidx.appcompat.widget.q;
import java.util.NoSuchElementException;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamConstants;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;
import javax.xml.stream.events.Characters;
import javax.xml.stream.events.XMLEvent;
import javax.xml.stream.util.XMLEventAllocator;
import org.codehaus.stax2.XMLEventReader2;
import org.codehaus.stax2.XMLStreamReader2;

/* JADX INFO: loaded from: classes.dex */
public abstract class Stax2EventReaderImpl implements XMLEventReader2, XMLStreamConstants {
    protected static final int ERR_GETELEMTEXT_NON_TEXT_EVENT = 2;
    protected static final int ERR_GETELEMTEXT_NOT_START_ELEM = 1;
    protected static final int ERR_NEXTTAG_NON_WS_TEXT = 3;
    protected static final int ERR_NEXTTAG_WRONG_TYPE = 4;
    protected static final int STATE_CONTENT = 3;
    protected static final int STATE_END_OF_INPUT = 2;
    protected static final int STATE_INITIAL = 1;
    protected final XMLEventAllocator mAllocator;
    protected final XMLStreamReader2 mReader;
    protected XMLEvent mPeekedEvent = null;
    protected int mState = 1;
    protected int mPrePeekEvent = 7;

    public Stax2EventReaderImpl(XMLEventAllocator xMLEventAllocator, XMLStreamReader2 xMLStreamReader2) {
        this.mAllocator = xMLEventAllocator;
        this.mReader = xMLStreamReader2;
    }

    public XMLStreamException _checkUnwrap(RuntimeException runtimeException) {
        for (Throwable cause = runtimeException.getCause(); cause != null; cause = cause.getCause()) {
            if (cause instanceof XMLStreamException) {
                return (XMLStreamException) cause;
            }
        }
        throw runtimeException;
    }

    @Override // javax.xml.stream.XMLEventReader
    public void close() throws XMLStreamException {
        this.mReader.close();
    }

    public XMLEvent createNextEvent(boolean z10, int i10) throws XMLStreamException {
        try {
            XMLEvent xMLEventAllocate = this.mAllocator.allocate(this.mReader);
            if (!z10 || i10 != 8) {
                return xMLEventAllocate;
            }
            updateStateEndDocument();
            return xMLEventAllocate;
        } catch (RuntimeException e10) {
            throw _checkUnwrap(e10);
        }
    }

    public XMLEvent createStartDocumentEvent() throws XMLStreamException {
        return this.mAllocator.allocate(this.mReader);
    }

    public final String findErrorDesc(int i10, int i11) {
        String errorDesc = getErrorDesc(i10, i11);
        if (errorDesc != null) {
            return errorDesc;
        }
        if (i10 == 1) {
            return "Current state not START_ELEMENT when calling getElementText()";
        }
        if (i10 == 2) {
            return "Expected a text token";
        }
        if (i10 != 3) {
            return i10 != 4 ? q.d(i10, "Internal error (unrecognized error type: ", ")") : "Should only encounter START_ELEMENT/END_ELEMENT, SPACE, or all-white-space CHARACTERS";
        }
        return "Only all-whitespace CHARACTERS/CDATA (or SPACE) allowed for nextTag()";
    }

    @Override // javax.xml.stream.XMLEventReader
    public String getElementText() throws XMLStreamException {
        XMLEvent xMLEventNextEvent = this.mPeekedEvent;
        if (xMLEventNextEvent == null) {
            return this.mReader.getElementText();
        }
        StringBuffer stringBuffer = null;
        this.mPeekedEvent = null;
        int i10 = this.mPrePeekEvent;
        if (i10 != 1) {
            reportProblem(findErrorDesc(1, i10));
        }
        String str = null;
        while (!xMLEventNextEvent.isEndElement()) {
            int eventType = xMLEventNextEvent.getEventType();
            if (eventType != 5 && eventType != 3) {
                if (!xMLEventNextEvent.isCharacters()) {
                    reportProblem(findErrorDesc(2, eventType));
                }
                String data = xMLEventNextEvent.asCharacters().getData();
                if (str == null) {
                    str = data;
                } else {
                    if (stringBuffer == null) {
                        stringBuffer = new StringBuffer(data.length() + str.length());
                        stringBuffer.append(str);
                    }
                    stringBuffer.append(data);
                }
            }
            xMLEventNextEvent = nextEvent();
        }
        if (stringBuffer != null) {
            return stringBuffer.toString();
        }
        return str == null ? "" : str;
    }

    public abstract String getErrorDesc(int i10, int i11);

    @Override // javax.xml.stream.XMLEventReader
    public Object getProperty(String str) {
        return this.mReader.getProperty(str);
    }

    public XMLStreamReader getStreamReader() {
        return this.mReader;
    }

    @Override // javax.xml.stream.XMLEventReader, java.util.Iterator
    public boolean hasNext() {
        return this.mState != 2;
    }

    @Override // org.codehaus.stax2.XMLEventReader2
    public boolean hasNextEvent() throws XMLStreamException {
        return this.mState != 2;
    }

    @Override // org.codehaus.stax2.XMLEventReader2
    public abstract boolean isPropertySupported(String str);

    @Override // java.util.Iterator
    public Object next() {
        try {
            return nextEvent();
        } catch (XMLStreamException e10) {
            throwUnchecked(e10);
            return null;
        }
    }

    @Override // javax.xml.stream.XMLEventReader
    public XMLEvent nextEvent() throws XMLStreamException {
        int i10 = this.mState;
        if (i10 == 2) {
            throwEndOfInput();
        } else if (i10 == 1) {
            this.mState = 3;
            return createStartDocumentEvent();
        }
        XMLEvent xMLEvent = this.mPeekedEvent;
        if (xMLEvent == null) {
            return createNextEvent(true, this.mReader.next());
        }
        this.mPeekedEvent = null;
        if (xMLEvent.isEndDocument()) {
            updateStateEndDocument();
        }
        return xMLEvent;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x001e  */
    /* JADX WARN: Code duplicated, block: B:13:0x0027  */
    @Override // javax.xml.stream.XMLEventReader
    public XMLEvent nextTag() throws XMLStreamException {
        XMLEvent xMLEvent = this.mPeekedEvent;
        if (xMLEvent != null) {
            this.mPeekedEvent = null;
            int eventType = xMLEvent.getEventType();
            if (eventType != 12) {
                switch (eventType) {
                    case 1:
                    case 2:
                        return xMLEvent;
                    case 3:
                    case 5:
                    case 6:
                    case 7:
                        break;
                    case 4:
                        if (!((Characters) xMLEvent).isWhiteSpace()) {
                            reportProblem(findErrorDesc(3, eventType));
                        }
                        break;
                    case 8:
                        return null;
                    default:
                        reportProblem(findErrorDesc(4, eventType));
                        break;
                }
            } else if (!((Characters) xMLEvent).isWhiteSpace()) {
                reportProblem(findErrorDesc(3, eventType));
            }
        } else if (this.mState == 1) {
            this.mState = 3;
        }
        while (true) {
            int next = this.mReader.next();
            if (next == 8) {
                return null;
            }
            if (next != 12) {
                switch (next) {
                    case 1:
                    case 2:
                        return createNextEvent(false, next);
                    case 3:
                    case 5:
                    case 6:
                        continue;
                    case 4:
                        break;
                    default:
                        reportProblem(findErrorDesc(4, next));
                        continue;
                }
            }
            if (!this.mReader.isWhiteSpace()) {
                reportProblem(findErrorDesc(3, next));
            }
        }
    }

    @Override // javax.xml.stream.XMLEventReader
    public XMLEvent peek() throws XMLStreamException {
        if (this.mPeekedEvent == null) {
            int i10 = this.mState;
            if (i10 == 2) {
                return null;
            }
            if (i10 == 1) {
                this.mPrePeekEvent = 7;
                this.mPeekedEvent = createStartDocumentEvent();
                this.mState = 3;
            } else {
                this.mPrePeekEvent = this.mReader.getEventType();
                this.mPeekedEvent = createNextEvent(false, this.mReader.next());
            }
        }
        return this.mPeekedEvent;
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException("Can not remove events from XMLEventReader.");
    }

    public void reportProblem(String str) throws XMLStreamException {
        reportProblem(str, this.mReader.getLocation());
    }

    public void reportProblem(String str, Location location) throws XMLStreamException {
        if (location != null) {
            throw new XMLStreamException(str, location);
        }
        throw new XMLStreamException(str);
    }

    @Override // org.codehaus.stax2.XMLEventReader2
    public abstract boolean setProperty(String str, Object obj);

    public void throwEndOfInput() {
        throw new NoSuchElementException();
    }

    public void throwUnchecked(XMLStreamException xMLStreamException) {
        Throwable nestedException = xMLStreamException.getNestedException();
        Throwable nestedException2 = xMLStreamException;
        if (nestedException != null) {
            nestedException2 = xMLStreamException.getNestedException();
        }
        if (nestedException2 instanceof RuntimeException) {
            throw ((RuntimeException) nestedException2);
        }
        if (nestedException2 instanceof Error) {
            throw ((Error) nestedException2);
        }
        throw new RuntimeException("[was " + nestedException2.getClass() + "] " + nestedException2.getMessage(), nestedException2);
    }

    public void updateStateEndDocument() throws XMLStreamException {
        this.mState = 2;
    }
}
