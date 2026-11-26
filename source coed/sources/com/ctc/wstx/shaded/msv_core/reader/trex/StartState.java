package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.reader.SequenceState;

/* JADX INFO: loaded from: classes.dex */
public class StartState extends SequenceState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        String attribute = this.startTag.getAttribute("name");
        if (attribute != null) {
            ReferenceExp orCreate = getReader().grammar.namedPatterns.getOrCreate(attribute);
            orCreate.exp = expression;
            expression = orCreate;
        }
        getReader().grammar.exp = expression;
        return null;
    }

    public final TREXBaseReader getReader() {
        return (TREXBaseReader) this.reader;
    }
}
