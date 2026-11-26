package com.ctc.wstx.evt;

import com.ctc.wstx.exc.WstxIOException;
import java.io.IOException;
import java.io.Writer;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.EntityDeclaration;
import org.codehaus.stax2.XMLStreamWriter2;
import org.codehaus.stax2.ri.evt.BaseEventImpl;

/* JADX INFO: loaded from: classes.dex */
public abstract class WEntityDeclaration extends BaseEventImpl implements EntityDeclaration {
    public WEntityDeclaration(Location location) {
        super(location);
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || !(obj instanceof EntityDeclaration)) {
            return false;
        }
        EntityDeclaration entityDeclaration = (EntityDeclaration) obj;
        return BaseEventImpl.stringsWithNullsEqual(getName(), entityDeclaration.getName()) && BaseEventImpl.stringsWithNullsEqual(getBaseURI(), entityDeclaration.getBaseURI()) && BaseEventImpl.stringsWithNullsEqual(getNotationName(), entityDeclaration.getNotationName()) && BaseEventImpl.stringsWithNullsEqual(getPublicId(), entityDeclaration.getPublicId()) && BaseEventImpl.stringsWithNullsEqual(getReplacementText(), entityDeclaration.getReplacementText()) && BaseEventImpl.stringsWithNullsEqual(getSystemId(), entityDeclaration.getSystemId());
    }

    public abstract String getBaseURI();

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public int getEventType() {
        return 15;
    }

    public abstract String getName();

    public abstract String getNotationName();

    public abstract String getPublicId();

    public abstract String getReplacementText();

    public abstract String getSystemId();

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public int hashCode() {
        return getName().hashCode();
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public void writeAsEncodedUnicode(Writer writer) throws XMLStreamException {
        try {
            writeEnc(writer);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public abstract void writeEnc(Writer writer) throws IOException;

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, org.codehaus.stax2.evt.XMLEvent2
    public void writeUsing(XMLStreamWriter2 xMLStreamWriter2) throws XMLStreamException {
        throw new XMLStreamException("Can not write entity declarations using an XMLStreamWriter");
    }
}
