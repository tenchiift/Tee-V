package com.ctc.wstx.shaded.msv_core.verifier.regexp;

import androidx.appcompat.app.t;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;

/* JADX INFO: loaded from: classes.dex */
public class ElementToken extends Token {
    final ElementExp[] acceptedPatterns;

    public ElementToken(ElementExp[] elementExpArr) {
        this.acceptedPatterns = elementExpArr;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.Token
    public boolean match(ElementExp elementExp) {
        int i10 = 0;
        while (true) {
            ElementExp[] elementExpArr = this.acceptedPatterns;
            if (i10 >= elementExpArr.length) {
                return false;
            }
            if (elementExpArr[i10] == elementExp) {
                return true;
            }
            i10++;
        }
    }

    public String toString() {
        String string = "ElementToken";
        for (int i10 = 0; i10 < this.acceptedPatterns.length; i10++) {
            StringBuilder sbF = t.f(string, "/");
            sbF.append(this.acceptedPatterns[i10].getNameClass().toString());
            string = sbF.toString();
        }
        return string;
    }
}
