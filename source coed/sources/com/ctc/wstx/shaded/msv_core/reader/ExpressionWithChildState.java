package com.ctc.wstx.shaded.msv_core.reader;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public abstract class ExpressionWithChildState extends ExpressionState implements ExpressionOwner {
    protected Expression exp;

    public Expression annealExpression(Expression expression) {
        return expression;
    }

    public abstract Expression castExpression(Expression expression, Expression expression2);

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return this.reader.createExpressionChildState(this, startTagInfo);
    }

    public Expression defaultExpression() {
        return null;
    }

    public Expression initialExpression() {
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public final Expression makeExpression() {
        if (this.exp == null) {
            this.exp = defaultExpression();
        }
        if (this.exp == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_CHILD_EXPRESSION);
            this.exp = Expression.nullSet;
        }
        return annealExpression(this.exp);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner
    public final void onEndChild(Expression expression) {
        this.exp = castExpression(this.exp, expression);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        this.exp = initialExpression();
    }
}
