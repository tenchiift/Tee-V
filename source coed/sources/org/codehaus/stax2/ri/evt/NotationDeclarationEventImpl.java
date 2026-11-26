package org.codehaus.stax2.ri.evt;

import java.io.IOException;
import java.io.Writer;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.XMLStreamWriter2;
import org.codehaus.stax2.evt.NotationDeclaration2;

/* JADX INFO: loaded from: classes.dex */
public class NotationDeclarationEventImpl extends BaseEventImpl implements NotationDeclaration2 {
    final String mName;
    final String mPublicId;
    final String mSystemId;

    public NotationDeclarationEventImpl(Location location, String str, String str2, String str3) {
        super(location);
        this.mName = str;
        this.mPublicId = str2;
        this.mSystemId = str3;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || !(obj instanceof NotationDeclaration2)) {
            return false;
        }
        NotationDeclaration2 notationDeclaration2 = (NotationDeclaration2) obj;
        return BaseEventImpl.stringsWithNullsEqual(getName(), notationDeclaration2.getName()) && BaseEventImpl.stringsWithNullsEqual(getPublicId(), notationDeclaration2.getPublicId()) && BaseEventImpl.stringsWithNullsEqual(getSystemId(), notationDeclaration2.getSystemId()) && BaseEventImpl.stringsWithNullsEqual(getBaseURI(), notationDeclaration2.getBaseURI());
    }

    public String getBaseURI() {
        return "";
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public int getEventType() {
        return 14;
    }

    @Override // javax.xml.stream.events.NotationDeclaration
    public String getName() {
        return this.mName;
    }

    @Override // javax.xml.stream.events.NotationDeclaration
    public String getPublicId() {
        return this.mPublicId;
    }

    @Override // javax.xml.stream.events.NotationDeclaration
    public String getSystemId() {
        return this.mSystemId;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public int hashCode() {
        String str = this.mName;
        int iHashCode = str != null ? str.hashCode() : 0;
        String str2 = this.mPublicId;
        if (str2 != null) {
            iHashCode ^= str2.hashCode();
        }
        String str3 = this.mSystemId;
        return str3 != null ? iHashCode ^ str3.hashCode() : iHashCode;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public void writeAsEncodedUnicode(Writer writer) throws XMLStreamException {
        try {
            writer.write("<!NOTATION ");
            writer.write(this.mName);
            if (this.mPublicId != null) {
                writer.write("PUBLIC \"");
                writer.write(this.mPublicId);
                writer.write(34);
            } else {
                writer.write("SYSTEM");
            }
            if (this.mSystemId != null) {
                writer.write(" \"");
                writer.write(this.mSystemId);
                writer.write(34);
            }
            writer.write(62);
        } catch (IOException e10) {
            throwFromIOE(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, org.codehaus.stax2.evt.XMLEvent2
    public void writeUsing(XMLStreamWriter2 xMLStreamWriter2) throws XMLStreamException {
        throw new XMLStreamException("Can not write notation declarations using an XMLStreamWriter");
    }
}
