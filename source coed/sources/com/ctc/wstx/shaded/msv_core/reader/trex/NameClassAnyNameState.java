package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.NameClass;

/* JADX INFO: loaded from: classes.dex */
public class NameClassAnyNameState extends NameClassWithoutChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassState
    public NameClass makeNameClass() {
        return NameClass.ALL;
    }
}
