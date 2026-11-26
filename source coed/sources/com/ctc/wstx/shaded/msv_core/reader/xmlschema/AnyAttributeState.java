package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeDeclExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeWildcard;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;

/* JADX INFO: loaded from: classes.dex */
public class AnyAttributeState extends AnyState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyState
    public Expression createExpression(String str, String str2) {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        XMLSchemaSchema xMLSchemaSchema = xMLSchemaReader.currentSchema;
        int i10 = 0;
        if (!str2.equals("skip")) {
            if (str2.equals("lax")) {
                i10 = 1;
            } else if (str2.equals("strict")) {
                i10 = 2;
            } else {
                xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "processContents", str2);
            }
        }
        ((AnyAttributeOwner) this.parentState).setAttributeWildcard(new AttributeWildcard(getNameClass(str, xMLSchemaSchema), i10));
        return Expression.epsilon;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyState
    public NameClass getNameClassFrom(ReferenceExp referenceExp) {
        return ((AttributeDeclExp) referenceExp).self.nameClass;
    }
}
