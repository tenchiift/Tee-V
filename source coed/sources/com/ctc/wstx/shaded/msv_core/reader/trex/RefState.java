package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithoutChildState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;

/* JADX INFO: loaded from: classes.dex */
public class RefState extends ExpressionWithoutChildState {
    protected boolean parentRef;

    public RefState(boolean z10) {
        this.parentRef = z10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        String collapsedAttribute = this.startTag.getCollapsedAttribute("name");
        if (collapsedAttribute == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "ref", "name");
            return Expression.nullSet;
        }
        TREXGrammar parentGrammar = ((TREXBaseReader) this.reader).grammar;
        if (this.parentRef && (parentGrammar = parentGrammar.getParentGrammar()) == null) {
            this.reader.reportError(TREXBaseReader.ERR_NONEXISTENT_PARENT_GRAMMAR);
            return Expression.nullSet;
        }
        ReferenceExp orCreate = parentGrammar.namedPatterns.getOrCreate(collapsedAttribute);
        wrapUp(orCreate);
        return orCreate;
    }

    public void wrapUp(ReferenceExp referenceExp) {
        this.reader.backwardReference.memorizeLink(referenceExp);
    }
}
