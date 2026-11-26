package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
abstract class ClauseState extends SimpleState implements ExpressionOwner {
    protected Expression exp = initialExpression();

    public Expression castExpression(Expression expression, Expression expression2) {
        return this.reader.pool.createSequence(expression, expression2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (startTagInfo.localName.equals("ref")) {
            return getReader().getStateFactory().refRole(this, startTagInfo);
        }
        if (startTagInfo.localName.equals("attribute")) {
            return getReader().getStateFactory().attribute(this, startTagInfo);
        }
        return null;
    }

    public RELAXCoreReader getReader() {
        return (RELAXCoreReader) this.reader;
    }

    public Expression initialExpression() {
        return Expression.epsilon;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner
    public final void onEndChild(Expression expression) {
        this.exp = castExpression(this.exp, expression);
    }
}
