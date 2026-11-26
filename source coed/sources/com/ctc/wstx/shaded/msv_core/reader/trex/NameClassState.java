package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;

/* JADX INFO: loaded from: classes.dex */
public abstract class NameClassState extends SimpleState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public final void endSelf() {
        ((NameClassOwner) this.parentState).onEndChild(makeNameClass());
        super.endSelf();
    }

    public final String getPropagatedNamespace() {
        return ((TREXBaseReader) this.reader).targetNamespace;
    }

    public abstract NameClass makeNameClass();
}
