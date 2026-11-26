package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionCloner;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;

/* JADX INFO: loaded from: classes.dex */
public class AttributePruner extends ExpressionCloner {
    public AttributePruner(ExpressionPool expressionPool) {
        super(expressionPool);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onAttribute(AttributeExp attributeExp) {
        return Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onElement(ElementExp elementExp) {
        return elementExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onOther(OtherExp otherExp) {
        return otherExp.exp.visit(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onRef(ReferenceExp referenceExp) {
        return referenceExp.exp.visit(this);
    }

    public final Expression prune(Expression expression) {
        OptimizationTag optimizationTag = (OptimizationTag) expression.verifierTag;
        if (optimizationTag == null) {
            optimizationTag = new OptimizationTag();
            expression.verifierTag = optimizationTag;
        } else {
            Expression expression2 = optimizationTag.attributePrunedExpression;
            if (expression2 != null) {
                return expression2;
            }
        }
        Expression expressionVisit = expression.visit(this);
        optimizationTag.attributePrunedExpression = expressionVisit;
        return expressionVisit;
    }
}
