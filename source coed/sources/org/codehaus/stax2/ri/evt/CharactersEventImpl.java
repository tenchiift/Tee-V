package org.codehaus.stax2.ri.evt;

import java.io.IOException;
import java.io.Writer;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.Characters;
import org.codehaus.stax2.XMLStreamWriter2;

/* JADX INFO: loaded from: classes.dex */
public class CharactersEventImpl extends BaseEventImpl implements Characters {
    final String mContent;
    final boolean mIgnorableWS;
    final boolean mIsCData;
    boolean mIsWhitespace;
    boolean mWhitespaceChecked;

    public CharactersEventImpl(Location location, String str, boolean z10) {
        super(location);
        this.mWhitespaceChecked = false;
        this.mIsWhitespace = false;
        this.mContent = str;
        this.mIsCData = z10;
        this.mIgnorableWS = false;
    }

    private CharactersEventImpl(Location location, String str, boolean z10, boolean z11, boolean z12) {
        super(location);
        this.mWhitespaceChecked = false;
        this.mContent = str;
        this.mIsCData = z10;
        this.mIsWhitespace = z11;
        if (z11) {
            this.mWhitespaceChecked = true;
            this.mIgnorableWS = z12;
        } else {
            this.mWhitespaceChecked = false;
            this.mIgnorableWS = false;
        }
    }

    public static final CharactersEventImpl createIgnorableWS(Location location, String str) {
        return new CharactersEventImpl(location, str, false, true, true);
    }

    public static final CharactersEventImpl createNonIgnorableWS(Location location, String str) {
        return new CharactersEventImpl(location, str, false, true, false);
    }

    public static void writeEscapedXMLText(Writer writer, String str) throws IOException {
        int i10;
        int length = str.length();
        for (int i11 = 0; i11 < length; i11 = i10 + 1) {
            i10 = i11;
            char cCharAt = 0;
            while (i10 < length && (cCharAt = str.charAt(i10)) != '<' && cCharAt != '&' && (cCharAt != '>' || i10 < 2 || str.charAt(i10 - 1) != ']' || str.charAt(i10 - 2) != ']')) {
                i10++;
            }
            int i12 = i10 - i11;
            if (i12 > 0) {
                writer.write(str, i11, i12);
            }
            if (i10 < length) {
                if (cCharAt == '<') {
                    writer.write("&lt;");
                } else if (cCharAt == '&') {
                    writer.write("&amp;");
                } else if (cCharAt == '>') {
                    writer.write("&gt;");
                }
            }
        }
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public Characters asCharacters() {
        return this;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || !(obj instanceof Characters)) {
            return false;
        }
        Characters characters = (Characters) obj;
        return this.mContent.equals(characters.getData()) && isCData() == characters.isCData();
    }

    @Override // javax.xml.stream.events.Characters
    public String getData() {
        return this.mContent;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public int getEventType() {
        return this.mIsCData ? 12 : 4;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public int hashCode() {
        return this.mContent.hashCode();
    }

    @Override // javax.xml.stream.events.Characters
    public boolean isCData() {
        return this.mIsCData;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public boolean isCharacters() {
        return true;
    }

    @Override // javax.xml.stream.events.Characters
    public boolean isIgnorableWhiteSpace() {
        return this.mIgnorableWS;
    }

    @Override // javax.xml.stream.events.Characters
    public boolean isWhiteSpace() {
        if (!this.mWhitespaceChecked) {
            this.mWhitespaceChecked = true;
            String str = this.mContent;
            int length = str.length();
            int i10 = 0;
            while (i10 < length && str.charAt(i10) <= ' ') {
                i10++;
            }
            this.mIsWhitespace = i10 == length;
        }
        return this.mIsWhitespace;
    }

    public void setWhitespaceStatus(boolean z10) {
        this.mWhitespaceChecked = true;
        this.mIsWhitespace = z10;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public void writeAsEncodedUnicode(Writer writer) throws XMLStreamException {
        try {
            if (!this.mIsCData) {
                writeEscapedXMLText(writer, this.mContent);
                return;
            }
            writer.write("<![CDATA[");
            writer.write(this.mContent);
            writer.write("]]>");
        } catch (IOException e10) {
            throwFromIOE(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, org.codehaus.stax2.evt.XMLEvent2
    public void writeUsing(XMLStreamWriter2 xMLStreamWriter2) throws XMLStreamException {
        if (this.mIsCData) {
            xMLStreamWriter2.writeCData(this.mContent);
        } else {
            xMLStreamWriter2.writeCharacters(this.mContent);
        }
    }
}
