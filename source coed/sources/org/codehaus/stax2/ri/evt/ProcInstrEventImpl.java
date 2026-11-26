package org.codehaus.stax2.ri.evt;

import java.io.IOException;
import java.io.Writer;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.ProcessingInstruction;
import org.codehaus.stax2.XMLStreamWriter2;

/* JADX INFO: loaded from: classes.dex */
public class ProcInstrEventImpl extends BaseEventImpl implements ProcessingInstruction {
    final String mData;
    final String mTarget;

    public ProcInstrEventImpl(Location location, String str, String str2) {
        super(location);
        this.mTarget = str;
        this.mData = str2;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || !(obj instanceof ProcessingInstruction)) {
            return false;
        }
        ProcessingInstruction processingInstruction = (ProcessingInstruction) obj;
        return this.mTarget.equals(processingInstruction.getTarget()) && BaseEventImpl.stringsWithNullsEqual(this.mData, processingInstruction.getData());
    }

    @Override // javax.xml.stream.events.ProcessingInstruction
    public String getData() {
        return this.mData;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public int getEventType() {
        return 3;
    }

    @Override // javax.xml.stream.events.ProcessingInstruction
    public String getTarget() {
        return this.mTarget;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl
    public int hashCode() {
        int iHashCode = this.mTarget.hashCode();
        String str = this.mData;
        return str != null ? iHashCode ^ str.hashCode() : iHashCode;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public boolean isProcessingInstruction() {
        return true;
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public void writeAsEncodedUnicode(Writer writer) throws XMLStreamException {
        try {
            writer.write("<?");
            writer.write(this.mTarget);
            String str = this.mData;
            if (str != null && str.length() > 0) {
                writer.write(this.mData);
            }
            writer.write("?>");
        } catch (IOException e10) {
            throwFromIOE(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.evt.BaseEventImpl, org.codehaus.stax2.evt.XMLEvent2
    public void writeUsing(XMLStreamWriter2 xMLStreamWriter2) throws XMLStreamException {
        String str = this.mData;
        if (str == null || str.length() <= 0) {
            xMLStreamWriter2.writeProcessingInstruction(this.mTarget);
        } else {
            xMLStreamWriter2.writeProcessingInstruction(this.mTarget, this.mData);
        }
    }
}
