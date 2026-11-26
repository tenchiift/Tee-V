package com.ctc.wstx.shaded.msv_core.reader.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.IgnoreState;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.datatype.TypeOwner;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import org.xml.sax.Attributes;
import org.xml.sax.helpers.AttributesImpl;

/* JADX INFO: loaded from: classes.dex */
abstract class TypeState extends SimpleState {
    private XSTypeOwner getParent() {
        Object obj = this.parentState;
        if (obj instanceof XSTypeOwner) {
            return (XSTypeOwner) obj;
        }
        return null;
    }

    public XSDatatypeExp _makeType() {
        try {
            return makeType();
        } catch (DatatypeException e10) {
            this.reader.reportError(e10, GrammarReader.ERR_BAD_TYPE);
            return new XSDatatypeExp(StringType.theInstance, this.reader.pool);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        super.endSelf();
        XSDatatypeExp xSDatatypeExp_makeType = _makeType();
        Object obj = this.parentState;
        if (obj instanceof XSTypeOwner) {
            ((XSTypeOwner) obj).onEndChild(xSDatatypeExp_makeType);
        } else if (obj instanceof TypeOwner) {
            ((TypeOwner) obj).onEndChildType(xSDatatypeExp_makeType, xSDatatypeExp_makeType.name);
        } else {
            if (!(obj instanceof ExpressionOwner)) {
                throw new Error(this.parentState.getClass().getName().concat(" doesn't implement any of TypeOwner"));
            }
            ((ExpressionOwner) obj).onEndChild(xSDatatypeExp_makeType);
        }
    }

    public final String getTargetNamespaceUri() {
        return getParent() != null ? getParent().getTargetNamespaceUri() : "";
    }

    public abstract XSDatatypeExp makeType() throws DatatypeException;

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState, org.xml.sax.ContentHandler
    public final void startElement(String str, String str2, String str3, Attributes attributes) {
        StartTagInfo startTagInfo = new StartTagInfo(str, str2, str3, new AttributesImpl(attributes));
        State stateCreateChildState = createChildState(startTagInfo);
        if (stateCreateChildState != null) {
            this.reader.pushState(stateCreateChildState, this, startTagInfo);
        } else {
            this.reader.reportError(GrammarReader.ERR_MALPLACED_ELEMENT, startTagInfo.qName);
            this.reader.pushState(new IgnoreState(), this, startTagInfo);
        }
    }
}
