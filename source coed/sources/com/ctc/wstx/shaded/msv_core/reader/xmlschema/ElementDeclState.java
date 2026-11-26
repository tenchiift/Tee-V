package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import a0.a;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.BooleanType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.TokenType;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.IdentityConstraint;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.SimpleTypeExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import java.util.Vector;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public class ElementDeclState extends ExpressionWithChildState {
    protected final Vector<IdentityConstraint> idcs = new Vector<>();

    public Expression annealDeclaration(ElementDeclExp elementDeclExp) {
        return elementDeclExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        ElementDeclExp elementDeclExp;
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        String attribute = this.startTag.getAttribute("name");
        if (attribute == null) {
            xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, "element", "name");
            return Expression.nullSet;
        }
        String strResolveNamespaceOfElementDecl = isGlobal() ? xMLSchemaReader.currentSchema.targetNamespace : xMLSchemaReader.resolveNamespaceOfElementDecl(this.startTag.getAttribute("form"));
        String attribute2 = this.startTag.getAttribute("fixed");
        String attribute3 = this.startTag.getAttribute("default");
        if (attribute2 != null) {
            if (attribute3 != null) {
                xMLSchemaReader.reportError(new Locator[]{this.location}, XMLSchemaReader.ERR_DUPLICATE_ELEMENT_DEFINITION, (Object[]) null);
            }
            expression = xMLSchemaReader.pool.createValue(TokenType.theInstance, new StringPair("", "token"), attribute2);
        }
        if (isGlobal()) {
            elementDeclExp = xMLSchemaReader.currentSchema.elementDecls.getOrCreate(attribute);
            if (elementDeclExp.getElementExp() != null) {
                xMLSchemaReader.reportError(new Locator[]{this.location, xMLSchemaReader.getDeclaredLocationOf(elementDeclExp)}, XMLSchemaReader.ERR_DUPLICATE_ELEMENT_DEFINITION, new Object[]{attribute});
            }
        } else {
            elementDeclExp = new ElementDeclExp(xMLSchemaReader.currentSchema, null);
        }
        xMLSchemaReader.setDeclaredLocationOf(elementDeclExp);
        ElementDeclExp.XSElementExp xSElementExp = new ElementDeclExp.XSElementExp(elementDeclExp, new SimpleNameClass(strResolveNamespaceOfElementDecl, attribute), expression, attribute3);
        elementDeclExp.setElementExp(xSElementExp);
        xSElementExp.identityConstraints.addAll(this.idcs);
        String attribute4 = this.startTag.getAttribute("nillable");
        if (attribute4 != null) {
            elementDeclExp.isNillable = attribute4.equals("true") || attribute4.equals("1");
        }
        String attribute5 = this.startTag.getAttribute("abstract");
        elementDeclExp.setAbstract("true".equals(attribute5) || "1".equals(attribute5));
        if (attribute5 != null && !BooleanType.theInstance.isValid(attribute5, null)) {
            xMLSchemaReader.reportError(GrammarReader.ERR_BAD_ATTRIBUTE_VALUE, "abstract", attribute5);
        }
        String attribute6 = this.startTag.getAttribute("substitutionGroup");
        if (attribute6 != null) {
            String[] strArrSplitQName = xMLSchemaReader.splitQName(attribute6);
            if (strArrSplitQName == null) {
                xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDECLARED_PREFIX, attribute6);
            } else {
                elementDeclExp.substitutionAffiliation = xMLSchemaReader.getOrCreateSchema(strArrSplitQName[0]).elementDecls.getOrCreate(strArrSplitQName[1]);
            }
        }
        String attribute7 = this.startTag.getAttribute("block");
        if (attribute7 == null) {
            attribute7 = xMLSchemaReader.blockDefault;
        }
        if (attribute7 != null) {
            if (attribute7.indexOf("#all") >= 0) {
                elementDeclExp.block |= 7;
            }
            if (attribute7.indexOf("extension") >= 0) {
                elementDeclExp.block |= 2;
            }
            if (attribute7.indexOf("restriction") >= 0) {
                elementDeclExp.block |= 1;
            }
            if (attribute7.indexOf("substitution") >= 0) {
                elementDeclExp.block |= 4;
            }
        }
        String attribute8 = this.startTag.getAttribute("final");
        if (attribute8 == null) {
            attribute8 = xMLSchemaReader.finalDefault;
        }
        if (attribute8 != null) {
            if (attribute8.indexOf("#all") >= 0) {
                elementDeclExp.finalValue |= 7;
            }
            if (attribute8.indexOf("extension") >= 0) {
                elementDeclExp.finalValue |= 2;
            }
            if (attribute8.indexOf("restriction") >= 0) {
                elementDeclExp.finalValue |= 1;
            }
        }
        return annealDeclaration(elementDeclExp);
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
        if (this.exp == null) {
            if (startTagInfo.localName.equals("simpleType")) {
                return xMLSchemaReader.sfactory.simpleType(this, startTagInfo);
            }
            if (startTagInfo.localName.equals("complexType")) {
                return xMLSchemaReader.sfactory.complexTypeDecl(this, startTagInfo);
            }
        }
        if (startTagInfo.localName.equals("unique")) {
            return xMLSchemaReader.sfactory.unique(this, startTagInfo);
        }
        if (startTagInfo.localName.equals("key")) {
            return xMLSchemaReader.sfactory.key(this, startTagInfo);
        }
        if (startTagInfo.localName.equals("keyref")) {
            return xMLSchemaReader.sfactory.keyref(this, startTagInfo);
        }
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression defaultExpression() {
        if (this.startTag.containsAttribute("substitutionGroup")) {
            this.reader.reportError(XMLSchemaReader.ERR_UNIMPLEMENTED_FEATURE, "omitting type attribute in <element> element with substitutionGroup attribute");
        }
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        xMLSchemaReader.reportWarning(XMLSchemaReader.WRN_IMPLICIT_URTYPE_FOR_ELEMENT, null);
        return xMLSchemaReader.complexUrType;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        String attribute = this.startTag.getAttribute("type");
        if (attribute == null) {
            return null;
        }
        return resolveTypeRef(attribute);
    }

    public boolean isGlobal() {
        return this.parentState instanceof GlobalDeclState;
    }

    public void onIdentityConstraint(IdentityConstraint identityConstraint) {
        this.idcs.add(identityConstraint);
    }

    public Expression resolveTypeRef(final String str) {
        final XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        final ReferenceExp referenceExp = new ReferenceExp(a.b("elementType(", str, ")"));
        final String[] strArrSplitQName = xMLSchemaReader.splitQName(str);
        if (strArrSplitQName != null) {
            xMLSchemaReader.addBackPatchJob(new GrammarReader.BackPatch() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.ElementDeclState.1
                @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch
                public State getOwnerState() {
                    return ElementDeclState.this;
                }

                @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch
                public void patch() {
                    Expression expressionResolveBuiltinSimpleType = xMLSchemaReader.isSchemaNamespace(strArrSplitQName[0]) ? xMLSchemaReader.resolveBuiltinSimpleType(strArrSplitQName[1]) : null;
                    if (expressionResolveBuiltinSimpleType == null) {
                        XMLSchemaSchema orCreateSchema = xMLSchemaReader.getOrCreateSchema(strArrSplitQName[0]);
                        SimpleTypeExp simpleTypeExp = orCreateSchema.simpleTypes.get(strArrSplitQName[1]);
                        expressionResolveBuiltinSimpleType = simpleTypeExp == null ? orCreateSchema.complexTypes.get(strArrSplitQName[1]) : simpleTypeExp;
                        if (expressionResolveBuiltinSimpleType == null) {
                            xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDEFINED_ELEMENTTYPE, str);
                            expressionResolveBuiltinSimpleType = Expression.nullSet;
                        }
                    }
                    referenceExp.exp = expressionResolveBuiltinSimpleType;
                }
            });
            return referenceExp;
        }
        xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDECLARED_PREFIX, str);
        referenceExp.exp = Expression.nullSet;
        return referenceExp;
    }
}
