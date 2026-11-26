package com.ctc.wstx.shaded.msv_core.reader;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;

/* JADX INFO: loaded from: classes.dex */
public class InterleaveState extends ExpressionWithChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        return expression == null ? expression2 : this.reader.pool.createInterleave(expression, expression2);
    }
}
