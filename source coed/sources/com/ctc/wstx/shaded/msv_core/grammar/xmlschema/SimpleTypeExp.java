package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp;

/* JADX INFO: loaded from: classes.dex */
public class SimpleTypeExp extends XMLSchemaTypeExp {
    private static final long serialVersionUID = 1;
    protected XSDatatypeExp type;

    public SimpleTypeExp(String str) {
        super(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaTypeExp
    public int getBlock() {
        return 0;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.xmlschema.RedefinableExp
    public RedefinableExp getClone() {
        SimpleTypeExp simpleTypeExp = new SimpleTypeExp(this.name);
        simpleTypeExp.redefine(this);
        return simpleTypeExp;
    }

    public XSDatatype getDatatype() {
        return this.type.getCreatedType();
    }

    public XSDatatypeExp getType() {
        return this.type;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.xmlschema.RedefinableExp
    public void redefine(RedefinableExp redefinableExp) {
        super.redefine(redefinableExp);
        SimpleTypeExp simpleTypeExp = (SimpleTypeExp) redefinableExp;
        if (this.type == null) {
            this.type = simpleTypeExp.getType().getClone();
        } else {
            if (simpleTypeExp.getType() == null) {
                throw new InternalError();
            }
            this.type.redefine(simpleTypeExp.getType());
        }
    }

    public void set(XSDatatypeExp xSDatatypeExp) {
        this.type = xSDatatypeExp;
        this.exp = xSDatatypeExp;
    }
}
