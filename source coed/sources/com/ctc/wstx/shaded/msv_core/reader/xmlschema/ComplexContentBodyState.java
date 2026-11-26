package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeWildcard;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ComplexTypeExp;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.SequenceState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class ComplexContentBodyState extends SequenceState implements AnyAttributeOwner {
    protected boolean extension;
    protected ComplexTypeExp parentDecl;

    public ComplexContentBodyState(ComplexTypeExp complexTypeExp, boolean z10) {
        this.parentDecl = complexTypeExp;
        this.extension = z10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        ComplexTypeExp orCreate;
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        Expression expressionAnnealExpression = super.annealExpression(expression);
        String attribute = this.startTag.getAttribute("base");
        if (attribute == null) {
            xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, this.startTag.qName, "base");
            return expressionAnnealExpression;
        }
        String[] strArrSplitQName = xMLSchemaReader.splitQName(attribute);
        if (strArrSplitQName == null) {
            xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDECLARED_PREFIX, attribute);
            return expressionAnnealExpression;
        }
        if ((xMLSchemaReader.isSchemaNamespace(strArrSplitQName[0]) && strArrSplitQName[1].equals("anyType")) || (orCreate = xMLSchemaReader.getOrCreateSchema(strArrSplitQName[0]).complexTypes.getOrCreate(strArrSplitQName[1])) == null) {
            return expressionAnnealExpression;
        }
        xMLSchemaReader.backwardReference.memorizeLink(orCreate);
        ComplexTypeExp complexTypeExp = this.parentDecl;
        complexTypeExp.derivationMethod = this.extension ? 2 : 1;
        complexTypeExp.complexBaseType = orCreate;
        return combineToBaseType(orCreate, expressionAnnealExpression);
    }

    public Expression combineToBaseType(ComplexTypeExp complexTypeExp, Expression expression) {
        return this.extension ? this.reader.pool.createSequence(complexTypeExp.body, expression) : expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        State stateCreateModelGroupState;
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        return (this.exp != Expression.epsilon || (stateCreateModelGroupState = xMLSchemaReader.createModelGroupState(this, startTagInfo)) == null) ? xMLSchemaReader.createAttributeState(this, startTagInfo) : stateCreateModelGroupState;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SequenceState, com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        return Expression.epsilon;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyAttributeOwner
    public void setAttributeWildcard(AttributeWildcard attributeWildcard) {
        this.parentDecl.wildcard = attributeWildcard;
    }
}
