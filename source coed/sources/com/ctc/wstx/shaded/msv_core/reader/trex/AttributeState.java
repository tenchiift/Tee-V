package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;

/* JADX INFO: loaded from: classes.dex */
public class AttributeState extends NameClassAndExpressionState {
    protected boolean firstChild = true;

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        Expression expressionCreateAttribute = this.reader.pool.createAttribute(this.nameClass, expression, null);
        if (expressionCreateAttribute instanceof AttributeExp) {
            this.reader.setDeclaredLocationOf(expressionCreateAttribute);
        }
        return expressionCreateAttribute;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SequenceState, com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        if (!this.firstChild) {
            this.reader.reportError(GrammarReader.ERR_MORE_THAN_ONE_CHILD_EXPRESSION);
        }
        this.firstChild = false;
        return expression2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.NameClassAndExpressionState
    public String getNamespace() {
        String attribute = this.startTag.getAttribute("ns");
        boolean zEquals = "true".equals(this.startTag.getAttribute("global"));
        if (attribute != null) {
            return attribute;
        }
        return zEquals ? ((TREXBaseReader) this.reader).targetNamespace : "";
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SequenceState, com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        return Expression.anyString;
    }
}
