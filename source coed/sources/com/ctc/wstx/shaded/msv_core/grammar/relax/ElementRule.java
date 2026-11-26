package com.ctc.wstx.shaded.msv_core.grammar.relax;

import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;

/* JADX INFO: loaded from: classes.dex */
public class ElementRule extends ElementExp {
    private static final long serialVersionUID = 1;
    public final Expression attributeFreeContentModel;
    public final TagClause clause;
    protected ElementRules parent;

    public ElementRule(ExpressionPool expressionPool, TagClause tagClause, Expression expression) {
        super(expressionPool.createSequence(tagClause, expression), true);
        this.clause = tagClause;
        this.attributeFreeContentModel = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ElementExp, com.ctc.wstx.shaded.msv_core.grammar.NameClassAndExpression
    public final NameClass getNameClass() {
        return this.clause.nameClass;
    }

    public ElementRules getParent() {
        return this.parent;
    }
}
