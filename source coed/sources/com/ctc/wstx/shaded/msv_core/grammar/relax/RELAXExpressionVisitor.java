package com.ctc.wstx.shaded.msv_core.grammar.relax;

import com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor;

/* JADX INFO: loaded from: classes.dex */
public interface RELAXExpressionVisitor extends ExpressionVisitor {
    Object onAttPool(AttPoolClause attPoolClause);

    Object onElementRules(ElementRules elementRules);

    Object onHedgeRules(HedgeRules hedgeRules);

    Object onTag(TagClause tagClause);
}
