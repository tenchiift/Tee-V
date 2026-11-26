package com.ctc.wstx.shaded.msv_core.reader.trex.ng;

import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;

/* JADX INFO: loaded from: classes.dex */
public class RefState extends com.ctc.wstx.shaded.msv_core.reader.trex.RefState {
    public RefState(boolean z10) {
        super(z10);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.RefState
    public void wrapUp(ReferenceExp referenceExp) {
        super.wrapUp(referenceExp);
        RELAXNGReader rELAXNGReader = (RELAXNGReader) this.reader;
        RELAXNGReader.RefExpParseInfo refExpParseInfo = rELAXNGReader.currentNamedPattern;
        if (refExpParseInfo != null) {
            if (rELAXNGReader.directRefernce) {
                refExpParseInfo.directRefs.add(referenceExp);
            } else {
                refExpParseInfo.indirectRefs.add(referenceExp);
            }
        }
    }
}
