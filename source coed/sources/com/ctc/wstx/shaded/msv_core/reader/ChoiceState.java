package com.ctc.wstx.shaded.msv_core.reader;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;

/* JADX INFO: loaded from: classes.dex */
public class ChoiceState extends ExpressionWithChildState {
    protected boolean allowEmptyChoice;

    public ChoiceState() {
        this(false);
    }

    public ChoiceState(boolean z10) {
        this.allowEmptyChoice = z10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        return expression == null ? expression2 : this.reader.pool.createChoice(expression, expression2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        if (this.allowEmptyChoice) {
            return Expression.nullSet;
        }
        return null;
    }
}
