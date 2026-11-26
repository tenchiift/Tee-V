package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;

/* JADX INFO: loaded from: classes.dex */
public abstract class Token {
    public boolean isIgnorable() {
        return false;
    }

    public boolean match(AttributeExp attributeExp) {
        return false;
    }

    public boolean match(DataExp dataExp) {
        return false;
    }

    public boolean match(ElementExp elementExp) {
        return false;
    }

    public boolean match(ListExp listExp) {
        return false;
    }

    public boolean match(ValueExp valueExp) {
        return false;
    }

    public boolean matchAnyString() {
        return false;
    }
}
