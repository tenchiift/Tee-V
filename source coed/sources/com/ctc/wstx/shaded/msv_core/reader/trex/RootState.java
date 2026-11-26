package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class RootState extends RootIncludedPatternState {
    private boolean simple;

    public RootState() {
        super(null);
        this.simple = false;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.RootIncludedPatternState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        TREXBaseReader tREXBaseReader = (TREXBaseReader) this.reader;
        if (startTagInfo.localName.equals("grammar")) {
            return tREXBaseReader.sfactory.grammar(null, startTagInfo);
        }
        State stateCreateChildState = super.createChildState(startTagInfo);
        if (stateCreateChildState != null) {
            tREXBaseReader.grammar = tREXBaseReader.sfactory.createGrammar(tREXBaseReader.pool, null);
            this.simple = true;
        }
        return stateCreateChildState;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.RootIncludedPatternState, com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner
    public void onEndChild(Expression expression) {
        super.onEndChild(expression);
        TREXBaseReader tREXBaseReader = (TREXBaseReader) this.reader;
        if (this.simple) {
            tREXBaseReader.grammar.exp = expression;
        }
        tREXBaseReader.wrapUp();
    }
}
