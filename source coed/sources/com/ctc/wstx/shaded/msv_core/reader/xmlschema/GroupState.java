package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.GroupDeclExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class GroupState extends RedefinableDeclState {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        GroupDeclExp groupDeclExp;
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (!isGlobal()) {
            return expression;
        }
        String attribute = this.startTag.getAttribute("name");
        if (attribute == null) {
            xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "group", "name");
            return Expression.nullSet;
        }
        if (expression == null) {
            xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_CHILD_EXPRESSION);
            return Expression.nullSet;
        }
        if (isRedefine()) {
            groupDeclExp = (GroupDeclExp) this.oldDecl;
        } else {
            GroupDeclExp orCreate = xMLSchemaReader.currentSchema.groupDecls.getOrCreate(attribute);
            if (orCreate.exp != null) {
                xMLSchemaReader.reportError(new Locator[]{this.location, xMLSchemaReader.getDeclaredLocationOf(orCreate)}, XMLSchemaReader.ERR_DUPLICATE_GROUP_DEFINITION, new Object[]{attribute});
            }
            groupDeclExp = orCreate;
        }
        xMLSchemaReader.setDeclaredLocationOf(groupDeclExp);
        groupDeclExp.exp = expression;
        return groupDeclExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        if (expression == null) {
            return expression2;
        }
        this.reader.reportError(GrammarReader.ERR_MORE_THAN_ONE_CHILD_EXPRESSION);
        return expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return ((XMLSchemaReader) this.reader).createModelGroupState(this, startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.RedefinableDeclState
    public ReferenceContainer getContainer() {
        return ((XMLSchemaReader) this.reader).currentSchema.groupDecls;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (!this.startTag.containsAttribute("ref")) {
            return null;
        }
        Expression expressionResolveQNameRef = xMLSchemaReader.resolveQNameRef(this.startTag, "ref", new XMLSchemaReader.RefResolver() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.GroupState.1
            @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.RefResolver
            public ReferenceContainer get(XMLSchemaSchema xMLSchemaSchema) {
                return xMLSchemaSchema.groupDecls;
            }
        });
        return expressionResolveQNameRef == null ? Expression.epsilon : expressionResolveQNameRef;
    }
}
