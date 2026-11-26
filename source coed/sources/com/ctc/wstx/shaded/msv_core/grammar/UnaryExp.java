package com.ctc.wstx.shaded.msv_core.grammar;

/* JADX INFO: loaded from: classes.dex */
public abstract class UnaryExp extends Expression {
    private static final long serialVersionUID = 1;
    public final Expression exp;

    public UnaryExp(Expression expression) {
        super(expression.hashCode());
        this.exp = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public final int calcHashCode() {
        return this.exp.hashCode();
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public boolean equals(Object obj) {
        return getClass().equals(obj.getClass()) && ((UnaryExp) obj).exp == this.exp;
    }
}
