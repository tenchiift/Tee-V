package com.ctc.wstx.shaded.msv_core.reader.trex;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner;
import com.ctc.wstx.shaded.msv_core.reader.SimpleState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class RootIncludedPatternState extends SimpleState implements ExpressionOwner {
    private final IncludePatternState grandParent;

    public RootIncludedPatternState(IncludePatternState includePatternState) {
        this.grandParent = includePatternState;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return this.reader.createExpressionChildState(this, startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionOwner
    public void onEndChild(Expression expression) {
        IncludePatternState includePatternState = this.grandParent;
        if (includePatternState != null) {
            includePatternState.onEndChild(expression);
        }
    }
}
