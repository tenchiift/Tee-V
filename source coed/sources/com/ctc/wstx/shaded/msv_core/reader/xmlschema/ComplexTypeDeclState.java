package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeWildcard;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ComplexTypeExp;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class ComplexTypeDeclState extends RedefinableDeclState implements AnyAttributeOwner {
    protected ComplexTypeExp decl;

    private int parseFinalValue(String str, String str2) {
        String attribute = this.startTag.getAttribute(str);
        if (attribute != null) {
            str2 = attribute;
        }
        if (str2 == null) {
            return 0;
        }
        int i10 = str2.indexOf("#all") >= 0 ? 3 : 0;
        if (str2.indexOf("extension") >= 0) {
            i10 |= 2;
        }
        return str2.indexOf("restriction") >= 0 ? i10 | 1 : i10;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        String attribute = this.startTag.getAttribute("abstract");
        if ("false".equals(attribute) || attribute == null) {
            this.decl.setAbstract(false);
        } else {
            this.decl.setAbstract(true);
            if (!"true".equals(attribute)) {
                xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "abstract", attribute);
            }
        }
        String attribute2 = this.startTag.getAttribute("mixed");
        if ("true".equals(attribute2)) {
            expression = xMLSchemaReader.pool.createMixed(expression);
        } else if (attribute2 != null && !"false".equals(attribute2)) {
            xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "mixed", attribute2);
        }
        this.decl.body.exp = expression;
        if (isRedefine()) {
            this.oldDecl.redefine(this.decl);
            this.decl = (ComplexTypeExp) this.oldDecl;
        }
        xMLSchemaReader.setDeclaredLocationOf(this.decl);
        xMLSchemaReader.setDeclaredLocationOf(this.decl.body);
        return this.decl;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        return expression == null ? expression2 : this.reader.pool.createSequence(expression2, expression);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (startTagInfo.localName.equals("simpleContent")) {
            return xMLSchemaReader.sfactory.simpleContent(this, startTagInfo, this.decl);
        }
        if (startTagInfo.localName.equals("complexContent")) {
            return xMLSchemaReader.sfactory.complexContent(this, startTagInfo, this.decl);
        }
        State stateCreateModelGroupState = xMLSchemaReader.createModelGroupState(this, startTagInfo);
        if (stateCreateModelGroupState != null) {
            return stateCreateModelGroupState;
        }
        if (this.exp == null) {
            this.exp = Expression.epsilon;
        }
        return xMLSchemaReader.createAttributeState(this, startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression defaultExpression() {
        return Expression.epsilon;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.RedefinableDeclState
    public ReferenceContainer getContainer() {
        return ((XMLSchemaReader) this.reader).currentSchema.complexTypes;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyAttributeOwner
    public void setAttributeWildcard(AttributeWildcard attributeWildcard) {
        this.decl.wildcard = attributeWildcard;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.RedefinableDeclState, com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        String attribute = this.startTag.getAttribute("name");
        if (attribute == null) {
            if (isGlobal()) {
                xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "complexType", "name");
            }
            this.decl = new ComplexTypeExp(xMLSchemaReader.currentSchema, null);
        } else if (isRedefine()) {
            this.decl = new ComplexTypeExp(xMLSchemaReader.currentSchema, attribute);
        } else {
            ComplexTypeExp orCreate = xMLSchemaReader.currentSchema.complexTypes.getOrCreate(attribute);
            this.decl = orCreate;
            if (orCreate.body.exp != null && xMLSchemaReader.currentSchema != xMLSchemaReader.xsdSchema) {
                xMLSchemaReader.reportError(new Locator[]{this.location, xMLSchemaReader.getDeclaredLocationOf(orCreate)}, XMLSchemaReader.ERR_DUPLICATE_COMPLEXTYPE_DEFINITION, new Object[]{attribute});
            }
        }
        this.decl.finalValue = parseFinalValue("final", xMLSchemaReader.finalDefault);
        this.decl.block = parseFinalValue("block", xMLSchemaReader.blockDefault);
    }
}
