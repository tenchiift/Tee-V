package com.ctc.wstx.shaded.msv_core.grammar.util;

/* JADX INFO: loaded from: classes.dex */
public class NameClassCollisionChecker extends NameClassComparator {
    @Override // com.ctc.wstx.shaded.msv_core.grammar.util.NameClassComparator
    public void probe(String str, String str2) {
        if (this.nc1.accepts(str, str2) && this.nc2.accepts(str, str2)) {
            throw this.eureka;
        }
    }
}
