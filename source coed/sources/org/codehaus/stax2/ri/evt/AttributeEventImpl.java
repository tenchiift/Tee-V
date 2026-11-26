package org.codehaus.stax2.ri.evt;

import java.io.IOException;
import java.io.Writer;
import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.Attribute;
import org.codehaus.stax2.XMLStreamWriter2;

/* JADX INFO: loaded from: classes.dex */
public class AttributeEventImpl extends BaseEventImpl implements Attribute {
    final QName mName;
    final String mValue;
    final boolean mWasSpecified;

    public AttributeEventImpl(Location location, String str, String str2, String str3, String str4, boolean z10) {
        super(location);
        this.mValue = str4;
        if (str3 != null) {
            this.mName = new QName(str2 == null ? "" : str2, str, str3);
        } else if (str2 == null) {
            this.mName = new QName(str);
        } else {
            this.mName = new QName(str2, str);
        }
        this.mWasSpecified = z10;
    }

    public AttributeEventImpl(Location location, QName qName, String str, boolean z10) {
        super(location);
        this.mName = qName;
        this.mValue = str;
        this.mWasSpecified = z10;
    }

    public static void writeEscapedAttrValue(Writer writer, String str) throws IOException {
        int length = str.length();
        int i10 = 0;
        do {
            int i11 = i10;
            char cCharAt = 0;
            while (i11 < length && (cCharAt = str.charAt(i11)) != '<' && cCharAt != '&' && cCharAt != '\"') {
                i11++;
            }
            int i12 = i11 - i10;
            if (i12 > 0) {
                writer.write(str, i10, i12);
            }
            if (i11 < length) {
                if (cCharAt == '<') {
                    writer.write("&lt;");
                } else if (cCharAt == '&') {
                    writer.write("&amp;");
                } else if (cCharAt == '\"') {
                    writer.write("&quot;");
                }
            }
            i10 = i11 + 1;
        } while (i10 < length);
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || !(obj instanceof Attribute)) {
            return false;
        }
        Attribute attribute = (Attribute) obj;
        if (this.mName.equals(attribute.getName()) && this.mValue.equals(attribute.getValue()) && isSpecified() == attribute.isSpecified()) {
            return BaseEventImpl.stringsWithNullsEqual(getDTDType(), attribute.getDTDType());
        }
        return false;
    }

    @Override // javax.xml.stream.events.Attribute
    public String getDTDType() {
        return "CDATA";
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public int getEventType() {
        return 10;
    }

    @Override // javax.xml.stream.events.Attribute
    public QName getName() {
        return this.mName;
    }

    @Override // javax.xml.stream.events.Attribute
    public String getValue() {
        return this.mValue;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public int hashCode() {
        return this.mName.hashCode() ^ this.mValue.hashCode();
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public boolean isAttribute() {
        return true;
    }

    @Override // javax.xml.stream.events.Attribute
    public boolean isSpecified() {
        return this.mWasSpecified;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public void writeAsEncodedUnicode(Writer writer) throws XMLStreamException {
        String prefix = this.mName.getPrefix();
        if (prefix != null) {
            try {
                if (prefix.length() > 0) {
                    writer.write(prefix);
                    writer.write(58);
                }
            } catch (IOException e10) {
                throwFromIOE(e10);
                return;
            }
        }
        writer.write(this.mName.getLocalPart());
        writer.write(61);
        writer.write(34);
        writeEscapedAttrValue(writer, this.mValue);
        writer.write(34);
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, org.codehaus.stax2.evt.XMLEvent2
    public void writeUsing(XMLStreamWriter2 xMLStreamWriter2) throws XMLStreamException {
        QName qName = this.mName;
        xMLStreamWriter2.writeAttribute(qName.getPrefix(), qName.getLocalPart(), qName.getNamespaceURI(), this.mValue);
    }
}
