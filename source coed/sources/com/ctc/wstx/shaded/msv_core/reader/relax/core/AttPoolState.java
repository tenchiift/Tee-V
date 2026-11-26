package com.ctc.wstx.shaded.msv_core.reader.relax.core;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.relax.AttPoolClause;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class AttPoolState extends ClauseState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public void endSelf() {
        super.endSelf();
        String attribute = this.startTag.getAttribute("role");
        if (attribute == null) {
            this.reader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "attPool", "role");
            return;
        }
        if (this.startTag.getAttribute("combine") == null) {
            AttPoolClause orCreate = getReader().module.attPools.getOrCreate(attribute);
            if (orCreate.exp != null) {
                this.reader.reportError(new Locator[]{getReader().getDeclaredLocationOf(orCreate), this.location}, RELAXCoreReader.ERR_MULTIPLE_ATTPOOL_DECLARATIONS, new Object[]{attribute});
            }
            orCreate.exp = this.exp;
            getReader().setDeclaredLocationOf(orCreate);
            return;
        }
        ReferenceExp referenceExp_getOrCreate = getReader().combinedAttPools._getOrCreate(attribute);
        if (referenceExp_getOrCreate.exp == null) {
            referenceExp_getOrCreate.exp = Expression.epsilon;
        }
        referenceExp_getOrCreate.exp = this.reader.pool.createSequence(this.exp, referenceExp_getOrCreate.exp);
        this.reader.setDeclaredLocationOf(referenceExp_getOrCreate);
    }
}
