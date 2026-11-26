package com.ctc.wstx.shaded.msv_core.grammar;

/* JADX INFO: loaded from: classes.dex */
public class AttributeExp extends Expression implements NameClassAndExpression {
    private static final long serialVersionUID = 1;
    protected String defaultValue;
    public final Expression exp;
    public final NameClass nameClass;

    public AttributeExp(NameClass nameClass, Expression expression) {
        super(expression.hashCode() + nameClass.hashCode());
        this.nameClass = nameClass;
        this.exp = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public boolean calcEpsilonReducibility() {
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public final int calcHashCode() {
        int iHashCode = this.exp.hashCode() + this.nameClass.hashCode();
        String str = this.defaultValue;
        return str != null ? str.hashCode() + iHashCode : iHashCode;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != AttributeExp.class) {
            return false;
        }
        AttributeExp attributeExp = (AttributeExp) obj;
        if (attributeExp.nameClass.equals(this.nameClass) && attributeExp.exp.equals(this.exp)) {
            String str = this.defaultValue;
            if (str != null) {
                return str.equals(attributeExp.defaultValue);
            }
            if (attributeExp.defaultValue == null) {
                return true;
            }
        }
        return false;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassAndExpression
    public final Expression getContentModel() {
        return this.exp;
    }

    public String getDefaultValue() {
        return this.defaultValue;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.NameClassAndExpression
    public final NameClass getNameClass() {
        return this.nameClass;
    }

    public void setDefaultValue(String str) {
        this.defaultValue = str;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public Expression visit(ExpressionVisitorExpression expressionVisitorExpression) {
        return expressionVisitorExpression.onAttribute(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public Object visit(ExpressionVisitor expressionVisitor) {
        return expressionVisitor.onAttribute(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public void visit(ExpressionVisitorVoid expressionVisitorVoid) {
        expressionVisitorVoid.onAttribute(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.Expression
    public boolean visit(ExpressionVisitorBoolean expressionVisitorBoolean) {
        return expressionVisitorBoolean.onAttribute(this);
    }
}
