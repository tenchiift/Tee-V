package com.ctc.wstx.shaded.msv_core.reader.xmlschema;

import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.AttributeWildcard;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ComplexTypeExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.SimpleTypeExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaSchema;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReader;
import com.ctc.wstx.shaded.msv_core.reader.SequenceState;
import com.ctc.wstx.shaded.msv_core.reader.State;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.FacetStateParent;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeIncubator;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;

/* JADX INFO: loaded from: classes.dex */
public class SimpleContentRestrictionState extends SequenceState implements FacetStateParent, XSTypeOwner, AnyAttributeOwner {
    private String base;
    private XMLSchemaSchema baseSchema;
    private String[] baseTypeName;
    protected XSTypeIncubator incubator;
    protected ComplexTypeExp parentDecl;

    public class BaseContentTypeRenderer implements XSDatatypeExp.Renderer {
        private BaseContentTypeRenderer() {
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp.Renderer
        public XSDatatype render(XSDatatypeExp.RenderingContext renderingContext) {
            SimpleContentRestrictionState simpleContentRestrictionState = SimpleContentRestrictionState.this;
            XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) simpleContentRestrictionState.reader;
            SimpleTypeExp simpleTypeExp = simpleContentRestrictionState.baseSchema.simpleTypes.get(SimpleContentRestrictionState.this.baseTypeName[1]);
            if (simpleTypeExp != null) {
                return simpleTypeExp.getType().getType(renderingContext);
            }
            ComplexTypeExp complexTypeExp = SimpleContentRestrictionState.this.baseSchema.complexTypes.get(SimpleContentRestrictionState.this.baseTypeName[1]);
            if (complexTypeExp == null) {
                return StringType.theInstance;
            }
            final XSDatatypeExp[] xSDatatypeExpArr = new XSDatatypeExp[1];
            complexTypeExp.body.visit(new ExpressionWalker() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState.BaseContentTypeRenderer.1
                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onAttribute(AttributeExp attributeExp) {
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onRef(ReferenceExp referenceExp) {
                    if (referenceExp instanceof XSDatatypeExp) {
                        xSDatatypeExpArr[0] = (XSDatatypeExp) referenceExp;
                    } else {
                        super.onRef(referenceExp);
                    }
                }
            });
            XSDatatypeExp xSDatatypeExp = xSDatatypeExpArr[0];
            if (xSDatatypeExp != null) {
                return xSDatatypeExp.getType(renderingContext);
            }
            xMLSchemaReader.reportError(XMLSchemaReader.ERR_INVALID_BASETYPE_FOR_SIMPLECONTENT, SimpleContentRestrictionState.this.base);
            return StringType.theInstance;
        }
    }

    public SimpleContentRestrictionState(ComplexTypeExp complexTypeExp) {
        this.parentDecl = complexTypeExp;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression annealExpression(Expression expression) {
        XSDatatype xSDatatypeResolveBuiltinDataType;
        final XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        this.parentDecl.derivationMethod = 1;
        try {
            Expression expressionCreateSequence = xMLSchemaReader.pool.createSequence(super.annealExpression(expression), getIncubator().derive(null, null));
            if (!xMLSchemaReader.isSchemaNamespace(this.baseTypeName[0]) || (xSDatatypeResolveBuiltinDataType = xMLSchemaReader.resolveBuiltinDataType(this.baseTypeName[1])) == null) {
                xMLSchemaReader.addBackPatchJob(new GrammarReader.BackPatch() { // from class: com.ctc.wstx.shaded.msv_core.reader.xmlschema.SimpleContentRestrictionState.1
                    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch
                    public State getOwnerState() {
                        return SimpleContentRestrictionState.this;
                    }

                    @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.BackPatch
                    public void patch() {
                        SimpleTypeExp simpleTypeExp = SimpleContentRestrictionState.this.baseSchema.simpleTypes.get(SimpleContentRestrictionState.this.baseTypeName[1]);
                        if (simpleTypeExp != null) {
                            SimpleContentRestrictionState.this.parentDecl.simpleBaseType = simpleTypeExp.getType();
                            State._assert(SimpleContentRestrictionState.this.parentDecl.simpleBaseType != null);
                            return;
                        }
                        ComplexTypeExp complexTypeExp = SimpleContentRestrictionState.this.baseSchema.complexTypes.get(SimpleContentRestrictionState.this.baseTypeName[1]);
                        if (complexTypeExp != null) {
                            SimpleContentRestrictionState.this.parentDecl.complexBaseType = complexTypeExp;
                        } else {
                            xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDEFINED_COMPLEX_OR_SIMPLE_TYPE, SimpleContentRestrictionState.this.base);
                        }
                    }
                });
                return expressionCreateSequence;
            }
            this.parentDecl.simpleBaseType = new XSDatatypeExp(xSDatatypeResolveBuiltinDataType, xMLSchemaReader.pool);
            return expressionCreateSequence;
        } catch (DatatypeException e10) {
            xMLSchemaReader.reportError(e10, GrammarReader.ERR_BAD_TYPE, e10.getMessage());
            return Expression.nullSet;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.SimpleState
    public State createChildState(StartTagInfo startTagInfo) {
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        if (this.incubator == null && startTagInfo.localName.equals("simpleType")) {
            return xMLSchemaReader.sfactory.simpleType(this, startTagInfo);
        }
        State stateCreateAttributeState = xMLSchemaReader.createAttributeState(this, startTagInfo);
        return stateCreateAttributeState != null ? stateCreateAttributeState : xMLSchemaReader.createFacetState(this, startTagInfo);
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.FacetStateParent
    public XSTypeIncubator getIncubator() {
        XSDatatype xSDatatypeResolveBuiltinDataType;
        if (this.incubator == null) {
            XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
            String[] strArr = this.baseTypeName;
            if (strArr == null) {
                this.incubator = new XSDatatypeExp(StringType.theInstance, xMLSchemaReader.pool).createIncubator();
            } else {
                if (xMLSchemaReader.isSchemaNamespace(strArr[0]) && (xSDatatypeResolveBuiltinDataType = xMLSchemaReader.resolveBuiltinDataType(this.baseTypeName[1])) != null) {
                    this.incubator = new XSDatatypeExp(xSDatatypeResolveBuiltinDataType, xMLSchemaReader.pool).createIncubator();
                }
                if (this.incubator == null) {
                    String[] strArr2 = this.baseTypeName;
                    this.incubator = new XSDatatypeExp(strArr2[0], strArr2[1], xMLSchemaReader, new BaseContentTypeRenderer()).createIncubator();
                }
            }
        }
        return this.incubator;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner
    public String getTargetNamespaceUri() {
        return ((XMLSchemaReader) this.reader).currentSchema.targetNamespace;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.SequenceState, com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState
    public Expression initialExpression() {
        return Expression.epsilon;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSTypeOwner
    public void onEndChild(XSDatatypeExp xSDatatypeExp) {
        if (this.incubator != null) {
            throw new Error();
        }
        this.incubator = xSDatatypeExp.createIncubator();
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.xmlschema.AnyAttributeOwner
    public void setAttributeWildcard(AttributeWildcard attributeWildcard) {
        this.parentDecl.wildcard = attributeWildcard;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.ExpressionWithChildState, com.ctc.wstx.shaded.msv_core.reader.State
    public void startSelf() {
        super.startSelf();
        XMLSchemaReader xMLSchemaReader = (XMLSchemaReader) this.reader;
        String attribute = this.startTag.getAttribute("base");
        this.base = attribute;
        if (attribute == null) {
            xMLSchemaReader.reportError(GrammarReader.ERR_MISSING_ATTRIBUTE, this.startTag.localName, "base");
            return;
        }
        String[] strArrSplitQName = xMLSchemaReader.splitQName(attribute);
        this.baseTypeName = strArrSplitQName;
        if (strArrSplitQName == null) {
            xMLSchemaReader.reportError(XMLSchemaReader.ERR_UNDECLARED_PREFIX, this.base);
        } else {
            this.baseSchema = xMLSchemaReader.grammar.getByNamespace(strArrSplitQName[0]);
        }
    }
}
