package com.ctc.wstx.shaded.msv_core.grammar;

import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXExpressionVisitor;
import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXExpressionVisitorBoolean;
import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXExpressionVisitorExpression;
import com.ctc.wstx.shaded.msv_core.grammar.relax.RELAXExpressionVisitorVoid;
import com.ctc.wstx.shaded.msv_core.grammar.util.RefExpRemover;
import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public abstract class Expression implements Serializable {
    private static final long serialVersionUID = -569561418606215601L;
    private transient int cachedHashCode;
    private Boolean epsilonReducibility;
    private Expression expandedExp;
    public transient Object verifierTag;
    public static final Expression epsilon = new EpsilonExpression();
    public static final Expression nullSet = new NullSetExpression();
    public static final Expression anyString = new AnyStringExpression();

    public static class AnyStringExpression extends Expression {
        private static final long serialVersionUID = 1;

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean calcEpsilonReducibility() {
            return true;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public final int calcHashCode() {
            return System.identityHashCode(this);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean equals(Object obj) {
            return this == obj;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Object readResolve() {
            return Expression.anyString;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Expression visit(ExpressionVisitorExpression expressionVisitorExpression) {
            return expressionVisitorExpression.onAnyString();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Object visit(ExpressionVisitor expressionVisitor) {
            return expressionVisitor.onAnyString();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public void visit(ExpressionVisitorVoid expressionVisitorVoid) {
            expressionVisitorVoid.onAnyString();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean visit(ExpressionVisitorBoolean expressionVisitorBoolean) {
            return expressionVisitorBoolean.onAnyString();
        }
    }

    public static class EpsilonExpression extends Expression {
        private static final long serialVersionUID = 1;

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean calcEpsilonReducibility() {
            return true;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public final int calcHashCode() {
            return System.identityHashCode(this);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean equals(Object obj) {
            return this == obj;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Object readResolve() {
            return Expression.epsilon;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Expression visit(ExpressionVisitorExpression expressionVisitorExpression) {
            return expressionVisitorExpression.onEpsilon();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Object visit(ExpressionVisitor expressionVisitor) {
            return expressionVisitor.onEpsilon();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public void visit(ExpressionVisitorVoid expressionVisitorVoid) {
            expressionVisitorVoid.onEpsilon();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean visit(ExpressionVisitorBoolean expressionVisitorBoolean) {
            return expressionVisitorBoolean.onEpsilon();
        }
    }

    public static class NullSetExpression extends Expression {
        private static final long serialVersionUID = 1;

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean calcEpsilonReducibility() {
            return false;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public final int calcHashCode() {
            return System.identityHashCode(this);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean equals(Object obj) {
            return this == obj;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Object readResolve() {
            return Expression.nullSet;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Expression visit(ExpressionVisitorExpression expressionVisitorExpression) {
            return expressionVisitorExpression.onNullSet();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public Object visit(ExpressionVisitor expressionVisitor) {
            return expressionVisitor.onNullSet();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public void visit(ExpressionVisitorVoid expressionVisitorVoid) {
            expressionVisitorVoid.onNullSet();
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
        public boolean visit(ExpressionVisitorBoolean expressionVisitorBoolean) {
            return expressionVisitorBoolean.onNullSet();
        }
    }

    public Expression() {
        this.expandedExp = null;
        this.verifierTag = null;
        this.cachedHashCode = System.identityHashCode(this);
    }

    public Expression(int i10) {
        this.expandedExp = null;
        this.verifierTag = null;
        setHashCode(i10);
    }

    public static int hashCode(Object obj, int i10) {
        return obj.hashCode() + i10;
    }

    public static int hashCode(Object obj, Object obj2, int i10) {
        return obj2.hashCode() + obj.hashCode() + i10;
    }

    private final void setHashCode(int i10) {
        this.cachedHashCode = i10 ^ getClass().hashCode();
    }

    public abstract boolean calcEpsilonReducibility();

    public abstract int calcHashCode();

    public abstract boolean equals(Object obj);

    public Expression getExpandedExp(ExpressionPool expressionPool) {
        if (this.expandedExp == null) {
            this.expandedExp = visit(new RefExpRemover(expressionPool, false));
        }
        return this.expandedExp;
    }

    public final int hashCode() {
        return this.cachedHashCode;
    }

    public boolean isEpsilonReducible() {
        if (this.epsilonReducibility == null) {
            this.epsilonReducibility = calcEpsilonReducibility() ? Boolean.TRUE : Boolean.FALSE;
        }
        return this.epsilonReducibility.booleanValue();
    }

    public final Expression peelOccurence() {
        if (this instanceof ChoiceExp) {
            ChoiceExp choiceExp = (ChoiceExp) this;
            Expression expression = choiceExp.exp1;
            Expression expression2 = epsilon;
            if (expression == expression2) {
                return choiceExp.exp2.peelOccurence();
            }
            if (choiceExp.exp2 == expression2) {
                return expression.peelOccurence();
            }
        }
        return this instanceof OneOrMoreExp ? ((OneOrMoreExp) this).exp.peelOccurence() : this;
    }

    public Object readResolve() {
        setHashCode(calcHashCode());
        return this;
    }

    public abstract Expression visit(ExpressionVisitorExpression expressionVisitorExpression);

    public Expression visit(RELAXExpressionVisitorExpression rELAXExpressionVisitorExpression) {
        return visit((ExpressionVisitorExpression) rELAXExpressionVisitorExpression);
    }

    public abstract Object visit(ExpressionVisitor expressionVisitor);

    public Object visit(RELAXExpressionVisitor rELAXExpressionVisitor) {
        return visit((ExpressionVisitor) rELAXExpressionVisitor);
    }

    public abstract void visit(ExpressionVisitorVoid expressionVisitorVoid);

    public void visit(RELAXExpressionVisitorVoid rELAXExpressionVisitorVoid) {
        visit((ExpressionVisitorVoid) rELAXExpressionVisitorVoid);
    }

    public abstract boolean visit(ExpressionVisitorBoolean expressionVisitorBoolean);

    public boolean visit(RELAXExpressionVisitorBoolean rELAXExpressionVisitorBoolean) {
        return visit((ExpressionVisitorBoolean) rELAXExpressionVisitorBoolean);
    }
}
