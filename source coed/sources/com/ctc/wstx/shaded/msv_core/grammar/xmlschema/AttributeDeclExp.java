package com.ctc.wstx.shaded.msv_core.grammar.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;

/* JADX INFO: loaded from: classes.dex */
public class AttributeDeclExp extends ReferenceExp {
    private static final long serialVersionUID = 1;
    public AttributeExp self;

    public AttributeDeclExp(String str) {
        super(str);
    }

    public void set(AttributeExp attributeExp) {
        this.self = attributeExp;
        this.exp = attributeExp;
    }
}
