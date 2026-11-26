package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXModule;

/* JADX INFO: loaded from: classes.dex */
public class ModuleState extends ModuleMergeState {
    public ModuleState(String str) {
        super(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.core.ModuleMergeState, com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        getReader().module = new RELAXModule(this.reader.pool, this.targetNamespace);
    }
}
