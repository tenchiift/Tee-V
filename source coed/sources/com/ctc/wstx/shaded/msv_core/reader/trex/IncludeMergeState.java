package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.reader.AbortException;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class IncludeMergeState extends SimpleState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        String attribute = this.startTag.getAttribute("href");
        if (attribute == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "include", "href");
        } else {
            try {
                TREXBaseReader tREXBaseReader = (TREXBaseReader) this.reader;
                tREXBaseReader.switchSource(this, attribute, tREXBaseReader.sfactory.includedGrammar());
            } catch (AbortException unused) {
            }
        }
        super.endSelf();
    }
}
