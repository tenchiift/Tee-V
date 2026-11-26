package com.ctc.wstx.shaded.msv_core.grammar.relaxng;

import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar;

/* JADX INFO: loaded from: classes.dex */
public class RELAXNGGrammar extends TREXGrammar {
    private static final long serialVersionUID = 1;
    public boolean isAnnotationCompatible;
    public boolean isDefaultAttributeValueCompatible;
    public boolean isIDcompatible;

    public RELAXNGGrammar() {
        this.isIDcompatible = true;
        this.isDefaultAttributeValueCompatible = true;
        this.isAnnotationCompatible = true;
    }

    public RELAXNGGrammar(ExpressionPool expressionPool) {
        super(expressionPool);
        this.isIDcompatible = true;
        this.isDefaultAttributeValueCompatible = true;
        this.isAnnotationCompatible = true;
    }

    public RELAXNGGrammar(ExpressionPool expressionPool, TREXGrammar tREXGrammar) {
        super(expressionPool, tREXGrammar);
        this.isIDcompatible = true;
        this.isDefaultAttributeValueCompatible = true;
        this.isAnnotationCompatible = true;
    }
}
