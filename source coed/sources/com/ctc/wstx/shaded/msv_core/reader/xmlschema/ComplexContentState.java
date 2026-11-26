package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ComplexTypeExp;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class ComplexContentState extends ExpressionWithChildState {
    protected ComplexTypeExp parentDecl;

    public ComplexContentState(ComplexTypeExp complexTypeExp) {
        this.parentDecl = complexTypeExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        String attribute = this.startTag.getAttribute("mixed");
        if ("true".equals(attribute)) {
            return this.reader.pool.createMixed(expression);
        }
        if (attribute != null && !"false".equals(attribute)) {
            this.reader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "mixed", attribute);
        }
        return expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        if (expression == null) {
            return expression2;
        }
        throw new Error();
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (this.exp != null) {
            return null;
        }
        if (startTagInfo.localName.equals("restriction")) {
            return xMLSchemaReader.sfactory.complexRst(this, startTagInfo, this.parentDecl);
        }
        return startTagInfo.localName.equals("extension") ? xMLSchemaReader.sfactory.complexExt(this, startTagInfo, this.parentDecl) : super.createChildState(startTagInfo);
    }
}
