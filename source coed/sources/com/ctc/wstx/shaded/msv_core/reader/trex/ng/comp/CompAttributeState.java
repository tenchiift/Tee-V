package com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.reader.trex.ng.AttributeState;

/* JADX INFO: loaded from: classes.dex */
public class CompAttributeState extends AttributeState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.AttributeState, com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        Expression expressionAnnealExpression = super.annealExpression(expression);
        String attribute = this.startTag.getAttribute(RELAXNGCompReader.AnnotationNamespace, "defaultValue");
        if (attribute != null && (expressionAnnealExpression instanceof AttributeExp)) {
            ((RELAXNGCompReader) this.reader).addDefaultValue((AttributeExp) expressionAnnealExpression, attribute);
        }
        return expressionAnnealExpression;
    }
}
