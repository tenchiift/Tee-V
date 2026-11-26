package com.ctc.wstx.shaded.msv_core.reader.datatype.xsd;

import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.IgnoreState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import java.util.StringTokenizer;

/* JADX INFO: loaded from: classes.dex */
public class SimpleTypeState extends TypeWithOneChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeWithOneChildState
    public XSDatatypeExp annealType(XSDatatypeExp xSDatatypeExp) {
        String attribute = this.startTag.getAttribute("final");
        return attribute != null ? xSDatatypeExp.createFinalizedType(getFinalValue(attribute), this.reader) : xSDatatypeExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (!this.startTag.namespaceURI.equals(startTagInfo.namespaceURI)) {
            return null;
        }
        String attribute = this.startTag.getAttribute("name");
        String targetNamespaceUri = getTargetNamespaceUri();
        if (startTagInfo.localName.equals("annotation")) {
            return new IgnoreState();
        }
        if (startTagInfo.localName.equals("restriction")) {
            return new RestrictionState(targetNamespaceUri, attribute);
        }
        if (startTagInfo.localName.equals("list")) {
            return new ListState(targetNamespaceUri, attribute);
        }
        if (startTagInfo.localName.equals("union")) {
            return new UnionState(targetNamespaceUri, attribute);
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public /* bridge */ /* synthetic */ void endSelf() {
        super.endSelf();
    }

    public int getFinalValue(String str) {
        StringTokenizer stringTokenizer = new StringTokenizer(str);
        int i10 = 0;
        while (stringTokenizer.hasMoreTokens()) {
            String strNextToken = stringTokenizer.nextToken();
            if (strNextToken.equals("#all")) {
                i10 = 7;
            } else if (strNextToken.equals("restriction")) {
                i10 |= 1;
            } else if (strNextToken.equals("list")) {
                i10 |= 2;
            } else {
                if (!strNextToken.equals("union")) {
                    this.reader.reportError(GrammarReader.ERR_ILLEGAL_FINAL_VALUE, strNextToken);
                    return 0;
                }
                i10 |= 4;
            }
        }
        return i10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.TypeWithOneChildState, com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner
    public /* bridge */ /* synthetic */ void onEndChild(XSDatatypeExp xSDatatypeExp) {
        super.onEndChild(xSDatatypeExp);
    }
}
