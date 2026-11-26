package com.ctc.wstx.shaded.msv_core.grammar.util;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionCloner;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public class RefExpRemover extends ExpressionCloner {
    private final boolean recursive;
    private final Set<ElementExp> visitedElements;

    public RefExpRemover(ExpressionPool expressionPool, boolean z10) {
        super(expressionPool);
        this.visitedElements = new HashSet();
        this.recursive = z10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onAttribute(AttributeExp attributeExp) {
        Expression expressionVisit = attributeExp.exp.visit(this);
        Expression expression = Expression.nullSet;
        return expressionVisit == expression ? expression : this.pool.createAttribute(attributeExp.nameClass, expressionVisit, attributeExp.getDefaultValue());
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onElement(ElementExp elementExp) {
        if (!this.recursive) {
            return elementExp;
        }
        if (!this.visitedElements.contains(elementExp)) {
            this.visitedElements.add(elementExp);
            elementExp.contentModel = elementExp.contentModel.visit(this);
        }
        Expression expression = elementExp.contentModel;
        Expression expression2 = Expression.nullSet;
        return expression == expression2 ? expression2 : elementExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onOther(OtherExp otherExp) {
        return otherExp.exp.visit(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onRef(ReferenceExp referenceExp) {
        return referenceExp.exp.visit(this);
    }
}
