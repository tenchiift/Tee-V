package com.ctc.wstx.shaded.msv_core.reader.relax;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithoutChildState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;

/* JADX INFO: loaded from: classes.dex */
abstract class LabelRefState extends ExpressionWithoutChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        String attribute = this.startTag.getAttribute("label");
        String attribute2 = this.startTag.getAttribute("namespace");
        RELAXReader rELAXReader = (RELAXReader) this.reader;
        if (attribute != null) {
            return resolve(attribute2, attribute);
        }
        rELAXReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, this.startTag.localName, "label");
        return Expression.nullSet;
    }

    public abstract Expression resolve(String str, String str2);
}
