package com.ctc.wstx.shaded.msv_core.reader;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;

/* JADX INFO: loaded from: classes.dex */
public class TerminalState extends ExpressionWithoutChildState {
    private final Expression exp;

    public TerminalState(Expression expression) {
        this.exp = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        return this.exp;
    }
}
