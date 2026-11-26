package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ConcurExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression;
import com.ctc.wstx.shaded.msv_core.grammar.InterleaveExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.MixedExp;
import com.ctc.wstx.shaded.msv_core.grammar.OneOrMoreExp;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SequenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;

/* JADX INFO: loaded from: classes.dex */
public class ResidualCalculator implements ExpressionVisitorExpression {
    protected final ExpressionPool pool;
    protected Token token;

    public ResidualCalculator(ExpressionPool expressionPool) {
        this.pool = expressionPool;
    }

    public final Expression calcResidual(Expression expression, ElementToken elementToken) {
        OptimizationTag optimizationTag;
        ElementExp[] elementExpArr = elementToken.acceptedPatterns;
        if (elementExpArr == null || elementExpArr.length != 1) {
            this.token = elementToken;
            return expression.visit(this);
        }
        Object obj = expression.verifierTag;
        if (obj == null) {
            optimizationTag = new OptimizationTag();
            expression.verifierTag = optimizationTag;
        } else {
            OptimizationTag optimizationTag2 = (OptimizationTag) obj;
            Expression expression2 = (Expression) optimizationTag2.simpleElementTokenResidual.get(elementExpArr[0]);
            if (expression2 != null) {
                return expression2;
            }
            optimizationTag = optimizationTag2;
        }
        this.token = elementToken;
        Expression expressionVisit = expression.visit(this);
        optimizationTag.simpleElementTokenResidual.put(elementToken.acceptedPatterns[0], expressionVisit);
        return expressionVisit;
    }

    public final Expression calcResidual(Expression expression, Token token) {
        if (token instanceof ElementToken) {
            return calcResidual(expression, (ElementToken) token);
        }
        Token token2 = this.token;
        this.token = token;
        Expression expressionVisit = expression.visit(this);
        if (token.isIgnorable()) {
            expressionVisit = this.pool.createChoice(expressionVisit, expression);
        }
        this.token = token2;
        return expressionVisit;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onAnyString() {
        return this.token.matchAnyString() ? Expression.anyString : Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onAttribute(AttributeExp attributeExp) {
        return this.token.match(attributeExp) ? Expression.epsilon : Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onChoice(ChoiceExp choiceExp) {
        return this.pool.createChoice(choiceExp.exp1.visit(this), choiceExp.exp2.visit(this));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onConcur(ConcurExp concurExp) {
        return this.pool.createConcur(concurExp.exp1.visit(this), concurExp.exp2.visit(this));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onData(DataExp dataExp) {
        return this.token.match(dataExp) ? Expression.epsilon : Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onElement(ElementExp elementExp) {
        return this.token.match(elementExp) ? Expression.epsilon : Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onEpsilon() {
        return Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onInterleave(InterleaveExp interleaveExp) {
        ExpressionPool expressionPool = this.pool;
        return expressionPool.createChoice(expressionPool.createInterleave(interleaveExp.exp1.visit(this), interleaveExp.exp2), this.pool.createInterleave(interleaveExp.exp1, interleaveExp.exp2.visit(this)));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onList(ListExp listExp) {
        return this.token.match(listExp) ? Expression.epsilon : Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onMixed(MixedExp mixedExp) {
        return this.token.matchAnyString() ? mixedExp : this.pool.createMixed(mixedExp.exp.visit(this));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onNullSet() {
        return Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onOneOrMore(OneOrMoreExp oneOrMoreExp) {
        return this.pool.createSequence(oneOrMoreExp.exp.visit(this), this.pool.createZeroOrMore(oneOrMoreExp.exp));
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onOther(OtherExp otherExp) {
        return otherExp.exp.visit(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onRef(ReferenceExp referenceExp) {
        return referenceExp.exp.visit(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onSequence(SequenceExp sequenceExp) {
        Expression expressionCreateSequence = this.pool.createSequence(sequenceExp.exp1.visit(this), sequenceExp.exp2);
        return sequenceExp.exp1.isEpsilonReducible() ? this.pool.createChoice(expressionCreateSequence, sequenceExp.exp2.visit(this)) : expressionCreateSequence;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
    public Expression onValue(ValueExp valueExp) {
        return this.token.match(valueExp) ? Expression.epsilon : Expression.nullSet;
    }
}
