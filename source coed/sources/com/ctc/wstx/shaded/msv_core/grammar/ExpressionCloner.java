package com.ctc.wstx.shaded.msv_core.grammar;

/* JADX INFO: loaded from: classes.dex */
public abstract class ExpressionCloner implements ExpressionVisitorExpression {
    protected final ExpressionPool pool;

    public ExpressionCloner(ExpressionPool expressionPool) {
        this.pool = expressionPool;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onAnyString() {
        return Expression.anyString;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onChoice(ChoiceExp choiceExp) {
        Expression expressionVisit = choiceExp.exp1.visit(this);
        Expression expressionVisit2 = choiceExp.exp2.visit(this);
        return (choiceExp.exp1 == expressionVisit && choiceExp.exp2 == expressionVisit2) ? choiceExp : this.pool.createChoice(expressionVisit, expressionVisit2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onConcur(ConcurExp concurExp) {
        return this.pool.createConcur(concurExp.exp1.visit(this), concurExp.exp2.visit(this));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onData(DataExp dataExp) {
        return dataExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onEpsilon() {
        return Expression.epsilon;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onInterleave(InterleaveExp interleaveExp) {
        return this.pool.createInterleave(interleaveExp.exp1.visit(this), interleaveExp.exp2.visit(this));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onList(ListExp listExp) {
        Expression expressionVisit = listExp.exp.visit(this);
        return listExp.exp == expressionVisit ? listExp : this.pool.createList(expressionVisit);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onMixed(MixedExp mixedExp) {
        Expression expressionVisit = mixedExp.exp.visit(this);
        return mixedExp.exp == expressionVisit ? mixedExp : this.pool.createMixed(expressionVisit);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onNullSet() {
        return Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onOneOrMore(OneOrMoreExp oneOrMoreExp) {
        Expression expressionVisit = oneOrMoreExp.exp.visit(this);
        return oneOrMoreExp.exp == expressionVisit ? oneOrMoreExp : this.pool.createOneOrMore(expressionVisit);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onSequence(SequenceExp sequenceExp) {
        Expression expressionVisit = sequenceExp.exp1.visit(this);
        Expression expressionVisit2 = sequenceExp.exp2.visit(this);
        return (sequenceExp.exp1 == expressionVisit && sequenceExp.exp2 == expressionVisit2) ? sequenceExp : this.pool.createSequence(expressionVisit, expressionVisit2);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onValue(ValueExp valueExp) {
        return valueExp;
    }
}
