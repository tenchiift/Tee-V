package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

import a0.a;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;

/* JADX INFO: loaded from: classes.dex */
public class OccurrenceExp extends OtherExp {
    private static final long serialVersionUID = 1;
    public final Expression itemExp;
    public final int maxOccurs;
    public final int minOccurs;

    public OccurrenceExp(Expression expression, int i10, int i11, Expression expression2) {
        super(expression);
        this.maxOccurs = i10;
        this.minOccurs = i11;
        this.itemExp = expression2;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.itemExp.toString());
        sb2.append("[");
        sb2.append(this.minOccurs);
        sb2.append(",");
        int i10 = this.maxOccurs;
        return a.c(sb2, i10 == -1 ? "inf" : String.valueOf(i10), "]");
    }
}
