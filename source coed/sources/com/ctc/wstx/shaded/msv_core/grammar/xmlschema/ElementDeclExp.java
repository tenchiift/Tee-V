package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

import a9.a;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public class ElementDeclExp extends ReferenceExp {
    public static final int ALL = 7;
    public static final int EXTENSION = 2;
    public static final int RESTRICTION = 1;
    public static final int SUBSTITUTION = 4;
    private static final long serialVersionUID = 1;
    public int block;
    public final ReferenceExp body;
    private XSElementExp element;
    public int finalValue;
    public boolean isNillable;
    public final XMLSchemaSchema parent;
    public ElementDeclExp substitutionAffiliation;
    public final ReferenceExp substitutions;

    public static class XSElementExp extends ElementExp {
        public final String defaultValue;
        public final SimpleNameClass elementName;
        public final Vector<Object> identityConstraints;
        public final ElementDeclExp parent;

        public XSElementExp(ElementDeclExp elementDeclExp, SimpleNameClass simpleNameClass, Expression expression) {
            super(expression, false);
            this.identityConstraints = new Vector<>();
            this.elementName = simpleNameClass;
            this.defaultValue = null;
            this.parent = elementDeclExp;
        }

        public XSElementExp(ElementDeclExp elementDeclExp, SimpleNameClass simpleNameClass, Expression expression, String str) {
            super(expression, false);
            this.identityConstraints = new Vector<>();
            this.elementName = simpleNameClass;
            this.defaultValue = str;
            this.parent = elementDeclExp;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ElementExp, com.ctc.wstx.shaded.msv_core.grammar.NameClassAndExpression
        public final NameClass getNameClass() {
            return this.elementName;
        }
    }

    public ElementDeclExp(XMLSchemaSchema xMLSchemaSchema, String str) {
        super(str);
        this.body = new ReferenceExp(null);
        this.finalValue = 0;
        this.block = 0;
        this.parent = xMLSchemaSchema;
        ReferenceExp referenceExp = new ReferenceExp(a.d(str, ":substitutions"));
        this.substitutions = referenceExp;
        referenceExp.exp = Expression.nullSet;
    }

    public Expression getContentModel() {
        return this.element.contentModel;
    }

    public XSElementExp getElementExp() {
        return this.element;
    }

    public final String getTargetNamespace() {
        return this.parent.targetNamespace;
    }

    public XMLSchemaTypeExp getTypeDefinition() {
        final RuntimeException runtimeException = new RuntimeException();
        final XMLSchemaTypeExp[] xMLSchemaTypeExpArr = new XMLSchemaTypeExp[1];
        try {
            getContentModel().visit(new ExpressionWalker() { // from class: com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp.1
                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onElement(ElementExp elementExp) {
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onRef(ReferenceExp referenceExp) {
                    if (referenceExp instanceof XMLSchemaTypeExp) {
                        xMLSchemaTypeExpArr[0] = (XMLSchemaTypeExp) referenceExp;
                        throw runtimeException;
                    }
                    super.onRef(referenceExp);
                }
            });
            throw new Error();
        } catch (RuntimeException e10) {
            if (e10 == runtimeException) {
                return xMLSchemaTypeExpArr[0];
            }
            throw e10;
        }
    }

    public boolean isAbstract() {
        Expression expression = this.exp;
        if (!(expression instanceof ChoiceExp)) {
            if (expression == this.substitutions) {
                return false;
            }
            throw new Error();
        }
        ChoiceExp choiceExp = (ChoiceExp) expression;
        Expression expression2 = choiceExp.exp1;
        ReferenceExp referenceExp = this.body;
        if (expression2 == referenceExp || choiceExp.exp2 == referenceExp) {
            return true;
        }
        throw new Error();
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp
    public boolean isDefined() {
        return super.isDefined() && this.element != null;
    }

    public boolean isGlobal() {
        return this.parent.elementDecls.get(this.name) == this;
    }

    public boolean isRestrictionBlocked() {
        return (this.block & 1) != 0;
    }

    public boolean isSubstitutionBlocked() {
        return (this.block & 4) != 0;
    }

    public void setAbstract(boolean z10) {
        if (z10) {
            this.exp = this.substitutions;
        } else {
            this.exp = this.parent.pool.createChoice(this.substitutions, this.body);
        }
    }

    public void setElementExp(XSElementExp xSElementExp) {
        this.element = xSElementExp;
        this.body.exp = xSElementExp;
    }
}
