package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;

/* JADX INFO: loaded from: classes.dex */
public class GrammarState extends DivInGrammarState {
    protected TREXGrammar newGrammar;
    protected TREXGrammar previousGrammar;

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        TREXGrammar tREXGrammar = getReader().grammar;
        this.reader.detectUndefinedOnes(tREXGrammar.namedPatterns, TREXBaseReader.ERR_UNDEFINED_PATTERN);
        if (tREXGrammar.exp == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_TOPLEVEL);
            tREXGrammar.exp = Expression.nullSet;
        }
        if (this.previousGrammar != null) {
            getReader().grammar = this.previousGrammar;
        }
        super.endSelf();
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.DivInGrammarState, com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        return this.newGrammar;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        this.previousGrammar = getReader().grammar;
        this.newGrammar = getReader().sfactory.createGrammar(this.reader.pool, this.previousGrammar);
        getReader().grammar = this.newGrammar;
    }
}
