package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.relax.HedgeRules;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.relax.HedgeRuleBaseState;

/* JADX INFO: loaded from: classes.dex */
public class HedgeRuleState extends HedgeRuleBaseState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.relax.HedgeRuleBaseState
    public void endSelf(Expression expression) {
        String attribute = this.startTag.getAttribute("label");
        if (attribute == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "hedgeRule", "label");
            return;
        }
        RELAXCoreReader rELAXCoreReader = (RELAXCoreReader) this.reader;
        HedgeRules orCreate = rELAXCoreReader.module.hedgeRules.getOrCreate(attribute);
        rELAXCoreReader.setDeclaredLocationOf(orCreate);
        orCreate.addHedge(expression, rELAXCoreReader.pool);
    }
}
