package com.ctc.wstx.shaded.msv_core.relaxns.reader.relax;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithoutChildState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.relax.AnyOtherElementExp;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class AnyOtherElementState extends ExpressionWithoutChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        String attribute = this.startTag.getAttribute("includeNamespace");
        String attribute2 = this.startTag.getAttribute("excludeNamespace");
        if (attribute != null && attribute2 != null) {
            this.reader.reportError(new Locator[]{this.location}, GrammarReader.ERR_CONFLICTING_ATTRIBUTES, new Object[]{"includeNamespace", "excludeNamespace"});
            attribute2 = null;
        }
        if (attribute == null && attribute2 == null) {
            attribute2 = "";
        }
        AnyOtherElementExp anyOtherElementExp = new AnyOtherElementExp(this.location, attribute, attribute2);
        ((RELAXCoreIslandSchemaReader) this.reader).pendingAnyOtherElements.add(anyOtherElementExp);
        return anyOtherElementExp;
    }
}
