package com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.DatatypeFactory;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.QnameType;
import com.ctc.wstx.shaded.msv_core.driver.textui.Debug;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ComplexTypeExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.SimpleTypeExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaTypeExp;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringRef;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.AttributeToken;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.REDocumentDeclaration;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.SimpleAcceptor;

/* JADX INFO: loaded from: classes.dex */
public class XSAcceptor extends SimpleAcceptor {
    public static final String XMLSchemaNamespace = "http://www.w3.org/2001/XMLSchema";
    public static final String XSINamespace = "http://www.w3.org/2001/XMLSchema-instance";
    private final XSREDocDecl _docDecl;

    public XSAcceptor(XSREDocDecl xSREDocDecl, Expression expression, ElementExp elementExp, Expression expression2) {
        super(xSREDocDecl, expression, elementExp, expression2);
        this._docDecl = xSREDocDecl;
    }

    private Acceptor onNotSubstitutableType(StartTagInfo startTagInfo, String str, StringRef stringRef) {
        if (stringRef == null) {
            return null;
        }
        stringRef.str = this._docDecl.localizeMessage(XSREDocDecl.ERR_NOT_SUBSTITUTABLE_TYPE, str);
        return super.createChildAcceptor(startTagInfo, stringRef);
    }

    private Acceptor onTypeResolutionFailure(StartTagInfo startTagInfo, String str, StringRef stringRef) {
        if (stringRef == null) {
            return null;
        }
        stringRef.str = this._docDecl.localizeMessage(XSREDocDecl.ERR_UNDEFINED_TYPE, str);
        return super.createChildAcceptor(startTagInfo, stringRef);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ContentModelAcceptor, com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor
    public Acceptor createAcceptor(Expression expression, Expression expression2, ElementExp[] elementExpArr, int i10) {
        if (elementExpArr == null || i10 <= 1) {
            return new XSAcceptor((XSREDocDecl) this.docDecl, expression, elementExpArr != null ? elementExpArr[0] : null, expression2);
        }
        REDocumentDeclaration rEDocumentDeclaration = this.docDecl;
        return new XSAcceptor((XSREDocDecl) rEDocumentDeclaration, elementExpArr[0].contentModel.getExpandedExp(rEDocumentDeclaration.pool), elementExpArr[0], null);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor, com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public Acceptor createChildAcceptor(StartTagInfo startTagInfo, StringRef stringRef) {
        Expression expressionCreateData;
        String attribute = startTagInfo.getAttribute("http://www.w3.org/2001/XMLSchema-instance", "type");
        String attribute2 = startTagInfo.getAttribute("http://www.w3.org/2001/XMLSchema-instance", "nil");
        if (attribute == null && attribute2 == null) {
            return super.createChildAcceptor(startTagInfo, stringRef);
        }
        this._docDecl.getCCCEC().get(getExpression(), startTagInfo, true);
        int iNumMatchedElements = this._docDecl.getCCCEC().numMatchedElements();
        if (iNumMatchedElements != 0 && iNumMatchedElements == 1) {
            ElementExp elementExp = this._docDecl.getCCCEC().getMatchedElements()[0];
            if (!(elementExp instanceof ElementDeclExp.XSElementExp)) {
                return super.createChildAcceptor(startTagInfo, stringRef);
            }
            ElementDeclExp.XSElementExp xSElementExp = (ElementDeclExp.XSElementExp) elementExp;
            if (attribute2 != null) {
                if (!xSElementExp.parent.isNillable) {
                    if (stringRef == null) {
                        return null;
                    }
                    stringRef.str = this._docDecl.localizeMessage(XSREDocDecl.ERR_NON_NILLABLE_ELEMENT, startTagInfo.qName);
                    return new XSAcceptor(this._docDecl, Expression.epsilon, xSElementExp, null);
                }
                if (attribute2.trim().equals("true")) {
                    if (Debug.debug) {
                        System.out.println("xsi:nil is found");
                    }
                    return new XSAcceptor(this._docDecl, Expression.epsilon, xSElementExp, null);
                }
            }
            if (attribute == null) {
                return super.createChildAcceptor(startTagInfo, stringRef);
            }
            String[] strArr = (String[]) QnameType.theInstance.createJavaObject(attribute, startTagInfo.context);
            if (strArr == null) {
                return onTypeResolutionFailure(startTagInfo, attribute, stringRef);
            }
            if (strArr[0].equals("http://www.w3.org/2001/XMLSchema")) {
                try {
                    expressionCreateData = this._docDecl.grammar.getPool().createData(DatatypeFactory.getTypeByName(strArr[1]));
                } catch (DatatypeException unused) {
                    return onTypeResolutionFailure(startTagInfo, attribute, stringRef);
                }
            } else {
                XMLSchemaSchema byNamespace = this._docDecl.grammar.getByNamespace(strArr[0]);
                if (byNamespace == null) {
                    return onTypeResolutionFailure(startTagInfo, attribute, stringRef);
                }
                XMLSchemaTypeExp typeDefinition = xSElementExp.parent.getTypeDefinition();
                ComplexTypeExp complexTypeExp = byNamespace.complexTypes.get(strArr[1]);
                if (complexTypeExp == null) {
                    SimpleTypeExp simpleTypeExp = byNamespace.simpleTypes.get(strArr[1]);
                    if (simpleTypeExp == null) {
                        return onTypeResolutionFailure(startTagInfo, attribute, stringRef);
                    }
                    if ((typeDefinition instanceof SimpleTypeExp) && simpleTypeExp.getDatatype().isDerivedTypeOf(((SimpleTypeExp) typeDefinition).getDatatype(), true ^ xSElementExp.parent.isRestrictionBlocked())) {
                        expressionCreateData = simpleTypeExp;
                    }
                    return onNotSubstitutableType(startTagInfo, attribute, stringRef);
                }
                if (!complexTypeExp.isDerivedTypeOf(typeDefinition, xSElementExp.parent.block | typeDefinition.getBlock()) && (!"anyType".equals(typeDefinition.name) || !(typeDefinition instanceof ComplexTypeExp) || !"http://www.w3.org/2001/XMLSchema".equals(((ComplexTypeExp) typeDefinition).parent.targetNamespace))) {
                    return onNotSubstitutableType(startTagInfo, attribute, stringRef);
                }
                expressionCreateData = complexTypeExp;
            }
            return new XSAcceptor(this._docDecl, expressionCreateData, xSElementExp, null);
        }
        return super.createChildAcceptor(startTagInfo, stringRef);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.SimpleAcceptor, com.ctc.wstx.shaded.msv_core.verifier.Acceptor
    public Acceptor createClone() {
        return new XSAcceptor(this._docDecl, getExpression(), this.owner, this.continuation);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.regexp.ExpressionAcceptor
    public boolean onAttribute(AttributeToken attributeToken, StringRef stringRef) {
        if (!attributeToken.namespaceURI.equals("http://www.w3.org/2001/XMLSchema-instance")) {
            return super.onAttribute(attributeToken, stringRef);
        }
        attributeToken.match(this._docDecl.xsiAttExp);
        return true;
    }
}
