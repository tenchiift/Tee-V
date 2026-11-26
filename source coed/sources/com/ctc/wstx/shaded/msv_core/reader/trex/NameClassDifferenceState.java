package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.DifferenceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;

/* JADX INFO: loaded from: classes.dex */
public class NameClassDifferenceState extends NameClassWithChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassWithChildState
    public NameClass castNameClass(NameClass nameClass, NameClass nameClass2) {
        return nameClass == null ? nameClass2 : new DifferenceNameClass(nameClass, nameClass2);
    }
}
