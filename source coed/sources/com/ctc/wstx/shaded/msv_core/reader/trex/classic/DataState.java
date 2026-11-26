package com.ctc.wstx.shaded.msv_core.reader.trex.classic;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithoutChildState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.util.StringPair;

/* JADX INFO: loaded from: classes.dex */
public class DataState extends ExpressionWithoutChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        String attribute = this.startTag.getAttribute("type");
        if (attribute == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, this.startTag.qName, "type");
            return Expression.anyString;
        }
        GrammarReader grammarReader = this.reader;
        return grammarReader.pool.createData(((TREXGrammarReader) grammarReader).resolveDatatype(attribute), new StringPair("", attribute));
    }
}
