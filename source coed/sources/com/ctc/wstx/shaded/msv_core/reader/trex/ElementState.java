package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.trex.ElementPattern;

/* JADX INFO: loaded from: classes.dex */
public class ElementState extends NameClassAndExpressionState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        ElementPattern elementPattern = new ElementPattern(this.nameClass, expression);
        this.reader.setDeclaredLocationOf(elementPattern);
        return elementPattern;
    }
}
