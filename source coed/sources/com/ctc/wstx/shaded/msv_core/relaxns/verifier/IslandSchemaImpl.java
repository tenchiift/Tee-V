package com.ctc.wstx.shaded.msv_core.relaxns.verifier;

import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.AttributesDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.AttributesVerifier;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.ElementDecl;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandVerifier;
import com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.SchemaProvider;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionCloner;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.DeclImpl;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalAttributeExp;
import com.ctc.wstx.shaded.msv_core.relaxns.grammar.ExternalElementExp;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.REDocumentDeclaration;
import java.io.Serializable;
import java.text.MessageFormat;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.ResourceBundle;
import java.util.Set;
import org.xml.sax.ErrorHandler;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;

/* JADX INFO: loaded from: classes.dex */
public abstract class IslandSchemaImpl implements IslandSchema, Serializable {
    protected final Map<String, ElementDecl> elementDecls = new HashMap();
    protected final Map<String, AttributesDecl> attributesDecls = new HashMap();

    public static class Binder extends ExpressionCloner {
        public static final String ERR_UNDEFINED_NAMESPACE = "IslandSchemaImpl.UndefinedNamespace";
        public static final String ERR_UNEXPORTED_ATTRIBUTE_DECL = "IslandSchemaImpl.UnexportedAttributeDecl";
        public static final String ERR_UNEXPORTED_ELEMENT_DECL = "IslandSchemaImpl.UnexportedElementDecl";
        public static final String ERR_UNSUPPROTED_ATTRIBUTES_IMPORT = "IslandSchemaImpl.UnsupportedAttributesImport";
        private final Set<Object> boundElements;
        protected final ErrorHandler errorHandler;
        protected final SchemaProvider provider;

        public Binder(SchemaProvider schemaProvider, ErrorHandler errorHandler, ExpressionPool expressionPool) {
            super(expressionPool);
            this.boundElements = new HashSet();
            this.provider = schemaProvider;
            this.errorHandler = errorHandler;
        }

        public String localize(String str) {
            return localize(str, (Object[]) null);
        }

        public String localize(String str, Object obj) {
            return localize(str, new Object[]{obj});
        }

        public String localize(String str, Object obj, Object obj2) {
            return localize(str, new Object[]{obj, obj2});
        }

        public String localize(String str, Object[] objArr) {
            return MessageFormat.format(ResourceBundle.getBundle("com.ctc.wstx.shaded.msv_core.relaxns.verifier.Messages").getString(str), objArr);
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
        public Expression onAttribute(AttributeExp attributeExp) {
            return attributeExp;
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
        public Expression onElement(ElementExp elementExp) {
            try {
                if (!(elementExp instanceof ExternalElementExp)) {
                    if (this.boundElements.contains(elementExp)) {
                        return elementExp;
                    }
                    this.boundElements.add(elementExp);
                    elementExp.contentModel = elementExp.contentModel.visit(this);
                    return elementExp;
                }
                ExternalElementExp externalElementExp = (ExternalElementExp) elementExp;
                IslandSchema schemaByNamespace = this.provider.getSchemaByNamespace(externalElementExp.namespaceURI);
                if (schemaByNamespace == null) {
                    this.errorHandler.error(new SAXParseException(localize(ERR_UNDEFINED_NAMESPACE, externalElementExp.namespaceURI), externalElementExp.source));
                    return elementExp;
                }
                ElementDecl elementDeclByName = schemaByNamespace.getElementDeclByName(externalElementExp.ruleName);
                externalElementExp.rule = elementDeclByName;
                if (elementDeclByName != null) {
                    return elementDeclByName instanceof DeclImpl ? ((DeclImpl) elementDeclByName).exp : elementExp;
                }
                this.errorHandler.error(new SAXParseException(localize(ERR_UNEXPORTED_ELEMENT_DECL, externalElementExp.ruleName), externalElementExp.source));
                return elementExp;
            } catch (SAXException unused) {
                return elementExp;
            }
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
        public Expression onOther(OtherExp otherExp) {
            try {
                if (!(otherExp instanceof ExternalAttributeExp)) {
                    return otherExp.exp.visit(this);
                }
                ExternalAttributeExp externalAttributeExp = (ExternalAttributeExp) otherExp;
                IslandSchema schemaByNamespace = this.provider.getSchemaByNamespace(externalAttributeExp.namespaceURI);
                if (schemaByNamespace == null) {
                    this.errorHandler.error(new SAXParseException(localize(ERR_UNDEFINED_NAMESPACE, externalAttributeExp.namespaceURI), externalAttributeExp.source));
                    return otherExp;
                }
                AttributesDecl attributesDeclByName = schemaByNamespace.getAttributesDeclByName(externalAttributeExp.role);
                if (attributesDeclByName == null) {
                    this.errorHandler.error(new SAXParseException(localize(ERR_UNEXPORTED_ATTRIBUTE_DECL, externalAttributeExp.role), externalAttributeExp.source));
                    return otherExp;
                }
                if (attributesDeclByName instanceof DeclImpl) {
                    return ((DeclImpl) attributesDeclByName).exp;
                }
                this.errorHandler.error(new SAXParseException(localize(ERR_UNSUPPROTED_ATTRIBUTES_IMPORT), externalAttributeExp.source));
                return otherExp;
            } catch (SAXException unused) {
                return otherExp;
            }
        }

        @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
        public Expression onRef(ReferenceExp referenceExp) {
            return referenceExp.exp.visit(this);
        }
    }

    public void bind(ReferenceContainer referenceContainer, Binder binder) {
        for (ReferenceExp referenceExp : referenceContainer.getAll()) {
            referenceExp.exp = referenceExp.exp.visit(binder);
        }
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public AttributesVerifier createNewAttributesVerifier(String str, AttributesDecl[] attributesDeclArr) {
        throw new Error("not implemented");
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public IslandVerifier createNewVerifier(String str, ElementDecl[] elementDeclArr) {
        DeclImpl[] declImplArr = new DeclImpl[elementDeclArr.length];
        System.arraycopy(elementDeclArr, 0, declImplArr, 0, elementDeclArr.length);
        return new TREXIslandVerifier(new RulesAcceptor(new REDocumentDeclaration(getGrammar()), declImplArr));
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public AttributesDecl getAttributesDeclByName(String str) {
        return this.attributesDecls.get(str);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public AttributesDecl[] getAttributesDecls() {
        DeclImpl[] declImplArr = new DeclImpl[this.attributesDecls.size()];
        this.attributesDecls.values().toArray(declImplArr);
        return declImplArr;
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public ElementDecl getElementDeclByName(String str) {
        return this.elementDecls.get(str);
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public ElementDecl[] getElementDecls() {
        DeclImpl[] declImplArr = new DeclImpl[this.elementDecls.size()];
        this.elementDecls.values().toArray(declImplArr);
        return declImplArr;
    }

    public abstract Grammar getGrammar();

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public Iterator<AttributesDecl> iterateAttributesDecls() {
        return this.attributesDecls.values().iterator();
    }

    @Override // com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.IslandSchema
    public Iterator<ElementDecl> iterateElementDecls() {
        return this.elementDecls.values().iterator();
    }
}
