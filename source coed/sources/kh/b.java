package kh;

import android.util.Xml;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import javax.xml.stream.XMLStreamException;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes4.dex */
public final class b implements XmlPullParser {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final XmlPullParser f27017a;

    public b(Reader reader, boolean z10) throws XmlPullParserException {
        XmlPullParser xmlPullParserNewPullParser;
        if (z10) {
            xmlPullParserNewPullParser = new a(reader);
        } else {
            xmlPullParserNewPullParser = Xml.newPullParser();
            xmlPullParserNewPullParser.setFeature("http://xmlpull.org/v1/doc/features.html#relaxed", true);
            xmlPullParserNewPullParser.setInput(reader);
        }
        this.f27017a = xmlPullParserNewPullParser;
    }

    public final void close() throws XMLStreamException {
        XmlPullParser xmlPullParser = this.f27017a;
        if (xmlPullParser instanceof a) {
            ((a) xmlPullParser).f27016a.close();
        }
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void defineEntityReplacementText(String str, String str2) throws XmlPullParserException {
        this.f27017a.defineEntityReplacementText(str, str2);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getAttributeCount() {
        return this.f27017a.getAttributeCount();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeName(int i10) {
        return this.f27017a.getAttributeName(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeNamespace(int i10) {
        return this.f27017a.getAttributeNamespace(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributePrefix(int i10) {
        return this.f27017a.getAttributePrefix(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeType(int i10) {
        return this.f27017a.getAttributeType(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeValue(int i10) {
        return this.f27017a.getAttributeValue(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getAttributeValue(String str, String str2) {
        return this.f27017a.getAttributeValue(str, str2);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getColumnNumber() {
        return this.f27017a.getColumnNumber();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getDepth() {
        return this.f27017a.getDepth();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getEventType() {
        return this.f27017a.getEventType();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final boolean getFeature(String str) {
        return this.f27017a.getFeature(str);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getInputEncoding() {
        return this.f27017a.getInputEncoding();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getLineNumber() {
        return this.f27017a.getLineNumber();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getName() {
        return this.f27017a.getName();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getNamespace() {
        return this.f27017a.getNamespace();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getNamespace(String str) {
        return this.f27017a.getNamespace(str);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int getNamespaceCount(int i10) {
        return this.f27017a.getNamespaceCount(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getNamespacePrefix(int i10) {
        return this.f27017a.getNamespacePrefix(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getNamespaceUri(int i10) {
        return this.f27017a.getNamespaceUri(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getPositionDescription() {
        return this.f27017a.getPositionDescription();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getPrefix() {
        return this.f27017a.getPrefix();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final Object getProperty(String str) {
        return this.f27017a.getProperty(str);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String getText() {
        return this.f27017a.getText();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final char[] getTextCharacters(int[] iArr) {
        return this.f27017a.getTextCharacters(iArr);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final boolean isAttributeDefault(int i10) {
        return this.f27017a.isAttributeDefault(i10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final boolean isEmptyElementTag() {
        return this.f27017a.isEmptyElementTag();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final boolean isWhitespace() {
        return this.f27017a.isWhitespace();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int next() {
        return this.f27017a.next();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int nextTag() {
        return this.f27017a.nextTag();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final String nextText() {
        return this.f27017a.nextText();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final int nextToken() {
        return this.f27017a.nextToken();
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void require(int i10, String str, String str2) throws XmlPullParserException, IOException {
        this.f27017a.require(i10, str, str2);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void setFeature(String str, boolean z10) throws XmlPullParserException {
        this.f27017a.setFeature(str, z10);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void setInput(InputStream inputStream, String str) throws XmlPullParserException {
        this.f27017a.setInput(inputStream, str);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void setInput(Reader reader) throws XmlPullParserException {
        this.f27017a.setInput(reader);
    }

    @Override // org.xmlpull.v1.XmlPullParser
    public final void setProperty(String str, Object obj) throws XmlPullParserException {
        this.f27017a.setProperty(str, obj);
    }
}
