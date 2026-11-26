package com.ctc.wstx.shaded.msv_core.grammar;

import com.huawei.openalliance.ad.ppskit.constant.aw;

/* JADX INFO: loaded from: classes.dex */
public class DifferenceNameClass extends NameClass {
    private static final long serialVersionUID = 1;
    public final NameClass nc1;
    public final NameClass nc2;

    public DifferenceNameClass(NameClass nameClass, NameClass nameClass2) {
        this.nc1 = nameClass;
        this.nc2 = nameClass2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public boolean accepts(String str, String str2) {
        return this.nc1.accepts(str, str2) && !this.nc2.accepts(str, str2);
    }

    public String toString() {
        return this.nc1.toString() + aw.ky + this.nc2.toString();
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClass
    public Object visit(NameClassVisitor nameClassVisitor) {
        return nameClassVisitor.onDifference(this);
    }
}
