package com.ctc.wstx.shaded.msv_core.grammar.relax;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression;

/* JADX INFO: loaded from: classes.dex */
public interface RELAXExpressionVisitorExpression extends ExpressionVisitorExpression {
    Expression onAttPool(AttPoolClause attPoolClause);

    Expression onElementRules(ElementRules elementRules);

    Expression onHedgeRules(HedgeRules hedgeRules);

    Expression onTag(TagClause tagClause);
}
