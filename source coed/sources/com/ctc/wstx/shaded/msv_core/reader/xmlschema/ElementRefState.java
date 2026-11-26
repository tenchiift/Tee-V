package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithoutChildState;

/* JADX INFO: loaded from: classes.dex */
public class ElementRefState extends ExpressionWithoutChildState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionState
    public Expression makeExpression() {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (!this.startTag.containsAttribute("ref")) {
            throw new Error();
        }
        Expression expressionResolveQNameRef = xMLSchemaReader.resolveQNameRef(this.startTag, "ref", new XMLSchemaReader.RefResolver() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementRefState.1
            @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.RefResolver
            public ReferenceContainer get(XMLSchemaSchema xMLSchemaSchema) {
                return xMLSchemaSchema.elementDecls;
            }
        });
        return expressionResolveQNameRef == null ? Expression.epsilon : expressionResolveQNameRef;
    }
}
