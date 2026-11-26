package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.TokenType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.relax.NoneType;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeDeclExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeIncubator;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class AttributeState extends ExpressionWithChildState implements XSTypeOwner {
    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        String attribute = this.startTag.getAttribute("fixed");
        String attribute2 = this.startTag.getAttribute("name");
        String attribute3 = this.startTag.getAttribute("use");
        String attribute4 = this.startTag.getAttribute("default");
        if (this.startTag.containsAttribute("ref")) {
            if (attribute != null) {
                xMLSchemaReader.reportWarning(XMLSchemaReader.ERR_UNIMPLEMENTED_FEATURE, "<attribute> element with both 'ref' and 'fixed' attributes");
            }
        } else {
            if (attribute2 == null) {
                xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "attribute", "name");
                return Expression.nullSet;
            }
            String strResolveNamespaceOfAttributeDecl = isGlobal() ? xMLSchemaReader.currentSchema.targetNamespace : xMLSchemaReader.resolveNamespaceOfAttributeDecl(this.startTag.getAttribute("form"));
            if (attribute != null) {
                if (attribute4 != null) {
                    xMLSchemaReader.reportError(new Locator[]{this.location}, XMLSchemaReader.ERR_DUPLICATE_ELEMENT_DEFINITION, (Object[]) null);
                }
                if (expression instanceof XSDatatypeExp) {
                    try {
                        XSTypeIncubator xSTypeIncubatorCreateIncubator = ((XSDatatypeExp) expression).createIncubator();
                        xSTypeIncubatorCreateIncubator.addFacet(XSDatatype.FACET_ENUMERATION, attribute, false, xMLSchemaReader);
                        expression = xSTypeIncubatorCreateIncubator.derive(null, null);
                    } catch (DatatypeException e10) {
                        xMLSchemaReader.reportError(e10, GrammarReader.ERR_BAD_TYPE, e10.getMessage());
                        return Expression.nullSet;
                    }
                } else {
                    expression = xMLSchemaReader.pool.createValue(TokenType.theInstance, new StringPair("", "token"), attribute);
                }
            }
            if ("prohibited".equals(attribute3)) {
                expression = xMLSchemaReader.pool.createData(NoneType.theInstance);
            }
            expression = createAttribute(new SimpleNameClass(strResolveNamespaceOfAttributeDecl, attribute2), expression, attribute4);
        }
        if (isGlobal()) {
            AttributeDeclExp orCreate = xMLSchemaReader.currentSchema.attributeDecls.getOrCreate(attribute2);
            if (orCreate.exp != null) {
                xMLSchemaReader.reportError(new Locator[]{this.location, xMLSchemaReader.getDeclaredLocationOf(orCreate)}, XMLSchemaReader.ERR_DUPLICATE_ATTRIBUTE_DEFINITION, new Object[]{attribute2});
            }
            xMLSchemaReader.setDeclaredLocationOf(orCreate);
            if (expression instanceof AttributeExp) {
                orCreate.set((AttributeExp) expression);
                return expression;
            }
            if (!xMLSchemaReader.controller.hadError()) {
                throw new Error();
            }
        } else {
            if ("optional".equals(attribute3) || attribute3 == null || "prohibited".equals(attribute3)) {
                return xMLSchemaReader.pool.createOptional(expression);
            }
            if (!"required".equals(attribute3)) {
                xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "use", attribute3);
            }
        }
        return expression;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression castExpression(Expression expression, Expression expression2) {
        if (expression != null) {
            this.reader.reportError(GrammarReader.ERR_MORE_THAN_ONE_CHILD_EXPRESSION);
        }
        return expression2;
    }

    public Expression createAttribute(NameClass nameClass, Expression expression, String str) {
        return this.reader.pool.createAttribute(nameClass, expression, str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        return startTagInfo.localName.equals("simpleType") ? ((XMLSchemaReader) this.reader).sfactory.simpleType(this, startTagInfo) : super.createChildState(startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression defaultExpression() {
        return Expression.anyString;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner
    public String getTargetNamespaceUri() {
        return ((XMLSchemaReader) this.reader).currentSchema.targetNamespace;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (!this.startTag.containsAttribute("ref")) {
            String attribute = this.startTag.getAttribute("type");
            if (attribute == null) {
                return null;
            }
            return xMLSchemaReader.resolveXSDatatype(attribute);
        }
        if (isGlobal()) {
            xMLSchemaReader.reportError(GrammarReader.ERR_DISALLOWED_ATTRIBUTE, this.startTag.qName, "ref");
            return Expression.epsilon;
        }
        Expression expressionResolveQNameRef = xMLSchemaReader.resolveQNameRef(this.startTag, "ref", new XMLSchemaReader.RefResolver() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.AttributeState.1
            @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.XMLSchemaReader.RefResolver
            public ReferenceContainer get(XMLSchemaSchema xMLSchemaSchema) {
                return xMLSchemaSchema.attributeDecls;
            }
        });
        return expressionResolveQNameRef == null ? Expression.epsilon : expressionResolveQNameRef;
    }

    public boolean isGlobal() {
        return this.parentState instanceof GlobalDeclState;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner
    public void onEndChild(XSDatatypeExp xSDatatypeExp) {
        onEndChild((Expression) xSDatatypeExp);
    }
}
