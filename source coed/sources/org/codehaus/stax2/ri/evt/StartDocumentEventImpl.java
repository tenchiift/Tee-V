package org.codehaus.stax2.ri.evt;

import java.io.IOException;
import java.io.Writer;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;
import javax.xml.stream.events.StartDocument;
import org.codehaus.stax2.XMLStreamWriter2;

/* JADX INFO: loaded from: classes.dex */
public class StartDocumentEventImpl extends BaseEventImpl implements StartDocument {
    private final String mEncodingScheme;
    private final boolean mEncodingSet;
    private final boolean mIsStandalone;
    private final boolean mStandaloneSet;
    private final String mSystemId;
    private final String mVersion;

    public StartDocumentEventImpl(Location location) {
        this(location, (String) null);
    }

    public StartDocumentEventImpl(Location location, String str) {
        this(location, str, null);
    }

    public StartDocumentEventImpl(Location location, String str, String str2) {
        this(location, str, str2, false, false);
    }

    public StartDocumentEventImpl(Location location, String str, String str2, boolean z10, boolean z11) {
        super(location);
        this.mEncodingScheme = str;
        this.mEncodingSet = str != null && str.length() > 0;
        this.mVersion = str2;
        this.mStandaloneSet = z10;
        this.mIsStandalone = z11;
        this.mSystemId = "";
    }

    public StartDocumentEventImpl(Location location, XMLStreamReader xMLStreamReader) {
        super(location);
        this.mStandaloneSet = xMLStreamReader.standaloneSet();
        this.mIsStandalone = xMLStreamReader.isStandalone();
        String version = xMLStreamReader.getVersion();
        this.mVersion = (version == null || version.length() == 0) ? "1.0" : version;
        String characterEncodingScheme = xMLStreamReader.getCharacterEncodingScheme();
        this.mEncodingScheme = characterEncodingScheme;
        this.mEncodingSet = characterEncodingScheme != null && characterEncodingScheme.length() > 0;
        this.mSystemId = location != null ? location.getSystemId() : "";
    }

    @Override // javax.xml.stream.events.StartDocument
    public boolean encodingSet() {
        return this.mEncodingSet;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || !(obj instanceof StartDocument)) {
            return false;
        }
        StartDocument startDocument = (StartDocument) obj;
        return encodingSet() == startDocument.encodingSet() && isStandalone() == startDocument.isStandalone() && standaloneSet() == startDocument.standaloneSet() && BaseEventImpl.stringsWithNullsEqual(getCharacterEncodingScheme(), startDocument.getCharacterEncodingScheme()) && BaseEventImpl.stringsWithNullsEqual(getSystemId(), startDocument.getSystemId()) && BaseEventImpl.stringsWithNullsEqual(getVersion(), startDocument.getVersion());
    }

    @Override // javax.xml.stream.events.StartDocument
    public String getCharacterEncodingScheme() {
        return this.mEncodingScheme;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public int getEventType() {
        return 7;
    }

    @Override // javax.xml.stream.events.StartDocument
    public String getSystemId() {
        return this.mSystemId;
    }

    @Override // javax.xml.stream.events.StartDocument
    public String getVersion() {
        return this.mVersion;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v17 */
    /* JADX WARN: Type inference failed for: r0v18 */
    /* JADX WARN: Type inference failed for: r0v19 */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4, types: [int] */
    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public int hashCode() {
        ?? EncodingSet = encodingSet();
        ?? r10 = EncodingSet;
        if (isStandalone()) {
            r10 = EncodingSet - 1;
        }
        ?? r11 = r10;
        if (standaloneSet()) {
            r11 = ~r10;
        }
        String str = this.mVersion;
        ?? HashCode = r11;
        if (str != null) {
            HashCode = (r11 == true ? 1 : 0) ^ str.hashCode();
        }
        String str2 = this.mEncodingScheme;
        ?? HashCode2 = HashCode;
        if (str2 != null) {
            HashCode2 = (HashCode == true ? 1 : 0) ^ str2.hashCode();
        }
        String str3 = this.mSystemId;
        return str3 != null ? HashCode2 ^ str3.hashCode() : HashCode2;
    }

    @Override // javax.xml.stream.events.StartDocument
    public boolean isStandalone() {
        return this.mIsStandalone;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public boolean isStartDocument() {
        return true;
    }

    @Override // javax.xml.stream.events.StartDocument
    public boolean standaloneSet() {
        return this.mStandaloneSet;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public void writeAsEncodedUnicode(Writer writer) throws XMLStreamException {
        try {
            writer.write("<?xml version=\"");
            String str = this.mVersion;
            if (str == null || str.length() == 0) {
                writer.write("1.0");
            } else {
                writer.write(this.mVersion);
            }
            writer.write(34);
            if (this.mEncodingSet) {
                writer.write(" encoding=\"");
                writer.write(this.mEncodingScheme);
                writer.write(34);
            }
            if (this.mStandaloneSet) {
                if (this.mIsStandalone) {
                    writer.write(" standalone=\"yes\"");
                } else {
                    writer.write(" standalone=\"no\"");
                }
            }
            writer.write(" ?>");
        } catch (IOException e10) {
            throwFromIOE(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, org.codehaus.stax2.evt.XMLEvent2
    public void writeUsing(XMLStreamWriter2 xMLStreamWriter2) throws XMLStreamException {
        xMLStreamWriter2.writeStartDocument();
    }
}
