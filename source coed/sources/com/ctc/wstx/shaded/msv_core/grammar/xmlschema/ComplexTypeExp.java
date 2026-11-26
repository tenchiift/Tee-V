package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp;

/* JADX INFO: loaded from: classes.dex */
public class ComplexTypeExp extends XMLSchemaTypeExp {
    private static final long serialVersionUID = 1;
    public final ReferenceExp attWildcard;
    public int block;
    public final ReferenceExp body;
    public ComplexTypeExp complexBaseType;
    public int derivationMethod;
    public int finalValue;
    public final XMLSchemaSchema parent;
    public XSDatatypeExp simpleBaseType;
    public AttributeWildcard wildcard;

    public ComplexTypeExp(XMLSchemaSchema xMLSchemaSchema, String str) {
        super(str);
        this.body = new ReferenceExp(null);
        this.attWildcard = new ReferenceExp(null, Expression.epsilon);
        this.derivationMethod = -1;
        this.finalValue = 0;
        this.block = 0;
        this.parent = xMLSchemaSchema;
        setAbstract(false);
    }

    public AttributeWildcard getAttributeWildcard() {
        return this.wildcard;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaTypeExp
    public int getBlock() {
        return this.block;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.xmlschema.RedefinableExp
    public RedefinableExp getClone() {
        ComplexTypeExp complexTypeExp = new ComplexTypeExp(this.parent, this.name);
        complexTypeExp.redefine(this);
        return complexTypeExp;
    }

    public final String getTargetNamespace() {
        return this.parent.targetNamespace;
    }

    public boolean isAbstract() {
        return this.exp == Expression.nullSet;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp
    public boolean isDefined() {
        return this.body.isDefined();
    }

    public boolean isDerivedTypeOf(XSDatatype xSDatatype, int i10) {
        ComplexTypeExp complexTypeExp = this;
        while (true) {
            ComplexTypeExp complexTypeExp2 = complexTypeExp.complexBaseType;
            if (complexTypeExp2 == null) {
                XSDatatypeExp xSDatatypeExp = complexTypeExp.simpleBaseType;
                if (xSDatatypeExp != null) {
                    return xSDatatypeExp.getCreatedType().isDerivedTypeOf(xSDatatype, (i10 & 1) == 0);
                }
                return false;
            }
            if ((complexTypeExp.derivationMethod & i10) != 0) {
                return false;
            }
            complexTypeExp = complexTypeExp2;
        }
    }

    public boolean isDerivedTypeOf(ComplexTypeExp complexTypeExp, int i10) {
        for (ComplexTypeExp complexTypeExp2 = this; complexTypeExp2 != null; complexTypeExp2 = complexTypeExp2.complexBaseType) {
            if (complexTypeExp2 == complexTypeExp) {
                return true;
            }
            if ((complexTypeExp2.derivationMethod & i10) != 0) {
                return false;
            }
        }
        return false;
    }

    public boolean isDerivedTypeOf(XMLSchemaTypeExp xMLSchemaTypeExp, int i10) {
        return xMLSchemaTypeExp instanceof ComplexTypeExp ? isDerivedTypeOf((ComplexTypeExp) xMLSchemaTypeExp, i10) : isDerivedTypeOf(((SimpleTypeExp) xMLSchemaTypeExp).getDatatype(), i10);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.xmlschema.RedefinableExp
    public void redefine(RedefinableExp redefinableExp) {
        super.redefine(redefinableExp);
        ComplexTypeExp complexTypeExp = (ComplexTypeExp) redefinableExp;
        this.body.exp = complexTypeExp.body.exp;
        this.attWildcard.exp = complexTypeExp.attWildcard.exp;
        this.complexBaseType = complexTypeExp.complexBaseType;
        this.simpleBaseType = complexTypeExp.simpleBaseType;
        this.derivationMethod = complexTypeExp.derivationMethod;
        this.finalValue = complexTypeExp.finalValue;
        this.block = complexTypeExp.block;
        AttributeWildcard attributeWildcard = complexTypeExp.wildcard;
        if (attributeWildcard == null) {
            this.wildcard = null;
        } else {
            this.wildcard = attributeWildcard.copy();
        }
        if (this.parent != complexTypeExp.parent) {
            throw new IllegalArgumentException();
        }
    }

    public void setAbstract(boolean z10) {
        if (z10) {
            this.exp = Expression.nullSet;
        } else {
            this.exp = this.parent.pool.createSequence(this.body, this.attWildcard);
        }
    }

    public void setAttributeWildcard(AttributeWildcard attributeWildcard) {
        this.wildcard = attributeWildcard;
    }
}
