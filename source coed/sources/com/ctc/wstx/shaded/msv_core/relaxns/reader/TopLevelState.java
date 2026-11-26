package com.ctc.wstx.shaded.msv_core.relaxns.reader;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.relax.HedgeRuleBaseState;
import com.ctc.wstx.shaded.msv_core.reader.relax.RELAXReader;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class TopLevelState extends HedgeRuleBaseState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.HedgeRuleBaseState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        if (!startTagInfo.namespaceURI.equals(RELAXNSReader.RELAXNamespaceNamespace)) {
            return super.createChildState(startTagInfo);
        }
        this.reader.reportError(RELAXNSReader.ERR_TOPLEVEL_PARTICLE_MUST_BE_RELAX_CORE);
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.HedgeRuleBaseState
    public void endSelf(Expression expression) {
        ((RELAXNSReader) this.reader).grammar.topLevel = expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public boolean isGrammarElement(StartTagInfo startTagInfo) {
        return startTagInfo.namespaceURI.equals(RELAXReader.RELAXCoreNamespace) || startTagInfo.namespaceURI.equals(RELAXNSReader.RELAXNamespaceNamespace);
    }
}
