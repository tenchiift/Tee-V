package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceProcessor;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;

/* JADX INFO: loaded from: classes.dex */
public class NameClassNameState extends NameClassWithoutChildState {
    protected final StringBuffer text = new StringBuffer();

    @Override // com.ctc.wstx.shaded.msv_core.reader.State, org.xml.sax.ContentHandler
    public void characters(char[] cArr, int i10, int i11) {
        this.text.append(cArr, i10, i11);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State, org.xml.sax.ContentHandler
    public void ignorableWhitespace(char[] cArr, int i10, int i11) {
        this.text.append(cArr, i10, i11);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassState
    public NameClass makeNameClass() {
        String strCollapse = WhiteSpaceProcessor.collapse(new String(this.text));
        if (strCollapse.indexOf(58) < 0) {
            return new SimpleNameClass(getPropagatedNamespace(), strCollapse);
        }
        String[] strArrSplitQName = this.reader.splitQName(strCollapse);
        return new SimpleNameClass(strArrSplitQName[0], strArrSplitQName[1]);
    }
}
