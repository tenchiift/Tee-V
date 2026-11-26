package com.ctc.wstx.shaded.msv_core.reader.datatype.xsd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.reader.IgnoreState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class ListState extends TypeWithOneChildState {
    protected final String newTypeName;
    protected final String newTypeUri;

    public ListState(String str, String str2) {
        this.newTypeUri = str;
        this.newTypeName = str2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeWithOneChildState
    public XSDatatypeExp annealType(XSDatatypeExp xSDatatypeExp) throws DatatypeException {
        return XSDatatypeExp.makeList(this.newTypeUri, this.newTypeName, xSDatatypeExp, this.reader);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (!this.startTag.namespaceURI.equals(startTagInfo.namespaceURI)) {
            return null;
        }
        if (startTagInfo.localName.equals("annotation")) {
            return new IgnoreState();
        }
        if (startTagInfo.localName.equals("simpleType")) {
            return new SimpleTypeState();
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public /* bridge */ /* synthetic */ void endSelf() {
        super.endSelf();
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeWithOneChildState, com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner
    public /* bridge */ /* synthetic */ void onEndChild(XSDatatypeExp xSDatatypeExp) {
        super.onEndChild(xSDatatypeExp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        String attribute = this.startTag.getAttribute("itemType");
        if (attribute != null) {
            onEndChild(((XSDatatypeResolver) this.reader).resolveXSDatatype(attribute));
        }
    }
}
