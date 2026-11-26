package kh;

import ag.g0;
import androidx.appcompat.app.q;
import androidx.appcompat.widget.p;
import cc.n;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.api.WstxInputProperties;
import com.ctc.wstx.exc.WstxEOFException;
import java.io.InputStream;
import java.io.Reader;
import javax.xml.stream.Location;
import javax.xml.stream.XMLInputFactory;
import javax.xml.stream.XMLStreamReader;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes4.dex */
public final class a implements XmlPullParser {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final XMLStreamReader f27016a;

    public a(Reader reader) {
        XMLInputFactory xMLInputFactoryNewInstance = XMLInputFactory.newInstance();
        Boolean bool = Boolean.FALSE;
        xMLInputFactoryNewInstance.setProperty(XMLInputFactory.SUPPORT_DTD, bool);
        Integer numValueOf = Integer.valueOf(ReaderConfig.DEFAULT_MAX_ENTITY_COUNT);
        xMLInputFactoryNewInstance.setProperty(WstxInputProperties.P_MAX_TEXT_LENGTH, numValueOf);
        xMLInputFactoryNewInstance.setProperty(WstxInputProperties.P_MAX_ATTRIBUTE_SIZE, numValueOf);
        xMLInputFactoryNewInstance.setProperty(WstxInputProperties.P_ALLOW_XML11_ESCAPED_CHARS_IN_XML10, Boolean.TRUE);
        xMLInputFactoryNewInstance.setProperty("javax.xml.stream.isNamespaceAware", bool);
        this.f27016a = xMLInputFactoryNewInstance.createXMLStreamReader(reader);
    }

    public static int a(int i10) {
        if (i10 == 1) {
            return 2;
        }
        if (i10 != 2) {
            return (i10 == 4 || i10 != 8) ? 4 : 1;
        }
        return 3;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void defineEntityReplacementText(String str, String str2) {
        n nVar = g0.f588c;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getAttributeCount() {
        return this.f27016a.getAttributeCount();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeName(int i10) {
        return this.f27016a.getAttributeLocalName(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeNamespace(int i10) {
        return this.f27016a.getAttributeNamespace(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributePrefix(int i10) {
        return this.f27016a.getAttributePrefix(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeType(int i10) {
        return this.f27016a.getAttributeType(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeValue(int i10) {
        return this.f27016a.getAttributeValue(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeValue(String str, String str2) {
        return this.f27016a.getAttributeValue(str, str2);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getColumnNumber() {
        return this.f27016a.getLocation().getColumnNumber();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getDepth() {
        return -1;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getEventType() {
        return a(this.f27016a.getEventType());
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final boolean getFeature(String str) {
        n nVar = g0.f588c;
        return false;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getInputEncoding() {
        return this.f27016a.getEncoding();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getLineNumber() {
        return this.f27016a.getLocation().getLineNumber();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getName() {
        return this.f27016a.getLocalName();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getNamespace() {
        return this.f27016a.getNamespaceURI();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getNamespace(String str) {
        return this.f27016a.getNamespaceContext().getNamespaceURI(str);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getNamespaceCount(int i10) {
        return 0;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getNamespacePrefix(int i10) {
        return null;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getNamespaceUri(int i10) {
        return null;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getPositionDescription() {
        XMLStreamReader xMLStreamReader = this.f27016a;
        return p.a(xMLStreamReader.getLocation().getLineNumber(), "line ", xMLStreamReader.getLocation().getColumnNumber(), ", column ");
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getPrefix() {
        return this.f27016a.getPrefix();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final Object getProperty(String str) {
        n nVar = g0.f588c;
        return null;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getText() {
        return this.f27016a.getText();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final char[] getTextCharacters(int[] iArr) {
        String text = this.f27016a.getText();
        if (text == null) {
            text = "";
        }
        char[] charArray = text.toCharArray();
        if (iArr != null) {
            iArr[0] = 0;
            iArr[1] = charArray.length;
        }
        return charArray;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final boolean isAttributeDefault(int i10) {
        n nVar = g0.f588c;
        return false;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final boolean isEmptyElementTag() {
        XMLStreamReader xMLStreamReader = this.f27016a;
        return xMLStreamReader.isStartElement() && xMLStreamReader.isEndElement();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final boolean isWhitespace() {
        return this.f27016a.isWhiteSpace();
    }

    /* JADX WARN: Code duplicated, block: B:60:0x009d  */
    @Override // org.xmlpull.v1.XmlPullParser
    public final int next() throws XmlPullParserException {
        String localName;
        XMLStreamReader xMLStreamReader = this.f27016a;
        try {
            return a(xMLStreamReader.hasNext() ? xMLStreamReader.next() : 8);
        } catch (Exception e10) {
            if (e10 instanceof WstxEOFException) {
                n nVar = g0.f588c;
                return 1;
            }
            String message = e10.getMessage();
            if (message == null || !xc.n.y(message, "maximum attribute size", true)) {
                Location location = xMLStreamReader.getLocation();
                Integer numValueOf = location != null ? Integer.valueOf(location.getLineNumber()) : null;
                Location location2 = xMLStreamReader.getLocation();
                Integer numValueOf2 = location2 != null ? Integer.valueOf(location2.getColumnNumber()) : null;
                try {
                    localName = xMLStreamReader.getLocalName();
                } catch (Exception unused) {
                    localName = "n/a";
                }
                String message2 = e10.getMessage();
                StringBuilder sb2 = new StringBuilder("at l=");
                sb2.append(numValueOf);
                sb2.append(", col=");
                sb2.append(numValueOf2);
                sb2.append(", ev=");
                throw new XmlPullParserException(q.c(sb2, localName, ": ", message2), this, e10);
            }
            try {
                xMLStreamReader.getLocalName();
            } catch (Exception unused2) {
            }
            Location location3 = xMLStreamReader.getLocation();
            if (location3 != null) {
                location3.getLineNumber();
            }
            Location location4 = xMLStreamReader.getLocation();
            if (location4 != null) {
                location4.getColumnNumber();
            }
            int i10 = 1;
            while (i10 > 0 && xMLStreamReader.hasNext()) {
                try {
                    int next = xMLStreamReader.next();
                    if (next == 1) {
                        i10++;
                        xMLStreamReader.getLocalName();
                        int attributeCount = xMLStreamReader.getAttributeCount();
                        for (int i11 = 0; i11 < attributeCount; i11++) {
                            xMLStreamReader.getAttributeLocalName(i11);
                            xMLStreamReader.getAttributeValue(i11);
                        }
                    } else if (next == 2) {
                        i10--;
                        xMLStreamReader.getLocalName();
                    } else if (next == 4) {
                        xMLStreamReader.getText();
                    }
                } catch (Exception e11) {
                    String message3 = e11.getMessage();
                    if (message3 == null || !xc.n.y(message3, "maximum attribute size", false)) {
                        String message4 = e11.getMessage();
                        if (message4 == null || !xc.n.y(message4, "Maximum attribute size", false)) {
                            int next2 = xMLStreamReader.hasNext() ? xMLStreamReader.next() : 8;
                            n nVar2 = g0.f588c;
                            return a(next2);
                        }
                    } else {
                        continue;
                    }
                }
            }
            if (xMLStreamReader.hasNext()) {
            }
            n nVar3 = g0.f588c;
            return a(next2);
        }
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int nextTag() throws XmlPullParserException {
        int next = next();
        while (next == 4 && this.f27016a.isWhiteSpace()) {
            next = next();
        }
        if (next == 2 || next == 3) {
            return next;
        }
        throw new XmlPullParserException("Expected start or end tag", this, null);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String nextText() throws XmlPullParserException {
        if (getEventType() != 2) {
            throw new XmlPullParserException("Parser must be on START_TAG to read next text", this, null);
        }
        String str = "";
        if (next() == 4) {
            String text = this.f27016a.getText();
            str = text != null ? text : "";
            next();
        }
        if (getEventType() == 3) {
            return str;
        }
        throw new XmlPullParserException("Expected END_TAG after text", this, null);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int nextToken() {
        return next();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void require(int i10, String str, String str2) {
        n nVar = g0.f588c;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void setFeature(String str, boolean z10) {
        n nVar = g0.f588c;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void setInput(InputStream inputStream, String str) {
        n nVar = g0.f588c;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void setInput(Reader reader) {
        n nVar = g0.f588c;
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void setProperty(String str, Object obj) {
        n nVar = g0.f588c;
    }
}
