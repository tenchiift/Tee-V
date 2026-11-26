package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.util.DatatypeRef;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
class StringRecoveryToken extends StringToken {
    final Set<Object> failedExps;

    public StringRecoveryToken(StringToken stringToken) {
        this(stringToken, new HashSet());
    }

    public StringRecoveryToken(StringToken stringToken, Set<Object> set) {
        super(stringToken.resCalc, stringToken.literal, stringToken.context, (DatatypeRef) null);
        this.failedExps = set;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken
    public StringToken createChildStringToken(String str, DatatypeRef datatypeRef) {
        return new StringRecoveryToken(new StringToken(this.resCalc, str, this.context, datatypeRef));
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken, com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(DataExp dataExp) {
        if (super.match(dataExp)) {
            return true;
        }
        this.failedExps.add(dataExp);
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken, com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(ListExp listExp) {
        super.match(listExp);
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken, com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(ValueExp valueExp) {
        if (super.match(valueExp)) {
            return true;
        }
        this.failedExps.add(valueExp);
        return true;
    }
}
