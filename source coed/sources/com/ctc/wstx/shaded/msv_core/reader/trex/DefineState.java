package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public abstract class DefineState extends SimpleState implements ExpressionOwner {
    protected Expression exp = null;
    private ReferenceExp ref;

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return this.reader.createExpressionChildState(this, startTagInfo);
    }

    public abstract Expression doCombine(ReferenceExp referenceExp, Expression expression, String str);

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        if (this.exp == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_CHILD_EXPRESSION);
            this.exp = Expression.nullSet;
        }
        if (this.ref == null) {
            return;
        }
        TREXBaseReader tREXBaseReader = (TREXBaseReader) this.reader;
        String collapsedAttribute = this.startTag.getCollapsedAttribute("combine");
        Expression expressionCallInterceptExpression = callInterceptExpression(this.exp);
        this.exp = expressionCallInterceptExpression;
        Expression expressionDoCombine = doCombine(this.ref, expressionCallInterceptExpression, collapsedAttribute);
        if (expressionDoCombine == null) {
            tREXBaseReader.reportError(TREXBaseReader.ERR_BAD_COMBINE, collapsedAttribute);
        } else {
            this.ref.exp = expressionDoCombine;
        }
        tREXBaseReader.setDeclaredLocationOf(this.ref);
        ((ExpressionOwner) this.parentState).onEndChild(this.ref);
    }

    public final ReferenceExp getRef() {
        return this.ref;
    }

    public ReferenceExp getReference() {
        String collapsedAttribute = this.startTag.getCollapsedAttribute("name");
        if (collapsedAttribute != null) {
            return ((TREXBaseReader) this.reader).grammar.namedPatterns.getOrCreate(collapsedAttribute);
        }
        this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "ref", "name");
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner
    public final void onEndChild(Expression expression) {
        Expression expression2 = this.exp;
        if (expression2 == null) {
            this.exp = expression;
        } else {
            this.exp = this.reader.pool.createSequence(expression2, expression);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        this.ref = getReference();
    }
}
