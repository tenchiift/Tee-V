package com.ctc.wstx.shaded.msv_core.reader.relax;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;

/* JADX INFO: loaded from: classes.dex */
public class HedgeRefState extends LabelRefState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.LabelRefState
    public final Expression resolve(String str, String str2) {
        return ((RELAXReader) this.reader).resolveHedgeRef(str, str2);
    }
}
