package com.ctc.wstx.shaded.msv_core.reader;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;

/* JADX INFO: loaded from: classes.dex */
public class SequenceState extends ExpressionWithChildState {
    protected boolean allowEmptySequence;

    public SequenceState() {
        this(false);
    }

    public SequenceState(boolean z10) {
        this.allowEmptySequence = z10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        return expression == null ? expression2 : this.reader.pool.createSequence(expression, expression2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        if (this.allowEmptySequence) {
            return Expression.epsilon;
        }
        return null;
    }
}
