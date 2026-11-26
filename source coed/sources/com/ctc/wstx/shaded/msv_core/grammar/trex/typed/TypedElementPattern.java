package com.ctc.wstx.shaded.msv_core.grammar.trex.typed;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.trex.ElementPattern;

/* JADX INFO: loaded from: classes.dex */
public class TypedElementPattern extends ElementPattern {
    private static final long serialVersionUID = 1;
    public final String label;

    public TypedElementPattern(NameClass nameClass, Expression expression, String str) {
        super(nameClass, expression);
        this.label = str;
    }
}
