package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeGroupExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeWildcard;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class AttributeGroupState extends RedefinableDeclState implements AnyAttributeOwner {
    private AttributeWildcard wildcard;

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        AttributeGroupExp attributeGroupExp;
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (!isGlobal()) {
            return expression;
        }
        String attribute = this.startTag.getAttribute("name");
        if (attribute == null) {
            xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "attributeGroup", "name");
            return Expression.epsilon;
        }
        if (isRedefine()) {
            attributeGroupExp = (AttributeGroupExp) this.oldDecl;
        } else {
            AttributeGroupExp orCreate = xMLSchemaReader.currentSchema.attributeGroups.getOrCreate(attribute);
            if (orCreate.exp != null) {
                xMLSchemaReader.reportError(new Locator[]{this.location, xMLSchemaReader.getDeclaredLocationOf(orCreate)}, XMLSchemaReader.ERR_DUPLICATE_ATTRIBUTE_GROUP_DEFINITION, new Object[]{attribute});
            }
            attributeGroupExp = orCreate;
        }
        xMLSchemaReader.setDeclaredLocationOf(attributeGroupExp);
        attributeGroupExp.exp = expression;
        attributeGroupExp.wildcard = this.wildcard;
        return attributeGroupExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        if (this.startTag.containsAttribute("ref")) {
            this.reader.reportError(GrammarReader.ERR_MORE_THAN_ONE_CHILD_EXPRESSION);
        }
        return expression == null ? expression2 : this.reader.pool.createSequence(expression2, expression);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return ((XMLSchemaReader) this.reader).createAttributeState(this, startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.RedefinableDeclState
    public ReferenceContainer getContainer() {
        return ((XMLSchemaReader) this.reader).currentSchema.attributeGroups;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        Expression expressionResolveQNameRef;
        return (this.startTag.getAttribute("ref") == null || (expressionResolveQNameRef = ((XMLSchemaReader) this.reader).resolveQNameRef(this.startTag, "ref", new XMLSchemaReader.RefResolver() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeGroupState.1
            @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.RefResolver
            public ReferenceContainer get(XMLSchemaSchema xMLSchemaSchema) {
                return xMLSchemaSchema.attributeGroups;
            }
        })) == null) ? Expression.epsilon : expressionResolveQNameRef;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyAttributeOwner
    public void setAttributeWildcard(AttributeWildcard attributeWildcard) {
        this.wildcard = attributeWildcard;
    }
}
