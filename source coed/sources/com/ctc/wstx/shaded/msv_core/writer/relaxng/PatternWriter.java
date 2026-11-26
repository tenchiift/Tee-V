package com.ctc.wstx.shaded.msv_core.writer.relaxng;

import androidx.appcompat.app.q;
import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.ConcreteType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.DataTypeWithFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.EnumerationFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.FinalComponent;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.FractionDigitsFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.LengthFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.ListType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.MaxLengthFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.MinLengthFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.PatternFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.RangeFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.TokenType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.TotalDigitsFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.UnionType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.WhiteSpaceFacet;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.BinaryExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ConcurExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid;
import com.ctc.wstx.shaded.msv_core.grammar.InterleaveExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.MixedExp;
import com.ctc.wstx.shaded.msv_core.grammar.OneOrMoreExp;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SequenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.grammar.relax.EmptyStringType;
import com.ctc.wstx.shaded.msv_core.grammar.relax.NoneType;
import com.ctc.wstx.shaded.msv_core.writer.XMLWriter;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.di;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public abstract class PatternWriter implements ExpressionVisitorVoid {
    protected final Context context;
    protected final XMLWriter writer;

    public PatternWriter(Context context) {
        this.writer = context.getWriter();
        this.context = context;
    }

    public boolean isPredefinedType(Datatype datatype) {
        return ((datatype instanceof DataTypeWithFacet) || (datatype instanceof UnionType) || (datatype instanceof ListType) || (datatype instanceof FinalComponent) || (datatype instanceof EmptyStringType) || (datatype instanceof NoneType)) ? false : true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onAnyString() {
        this.writer.element("text");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onAttribute(AttributeExp attributeExp) {
        this.writer.start("attribute");
        this.context.writeNameClass(attributeExp.nameClass);
        visitUnary(attributeExp.exp);
        this.writer.end("attribute");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onChoice(ChoiceExp choiceExp) {
        Expression expression = choiceExp.exp1;
        Expression expression2 = Expression.epsilon;
        if (expression == expression2) {
            onOptional(choiceExp.exp2);
        } else if (choiceExp.exp2 == expression2) {
            onOptional(expression);
        } else {
            visitBinExp("choice", choiceExp, ChoiceExp.class);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onConcur(ConcurExp concurExp) {
        throw new IllegalArgumentException("the grammar includes concur, which is not supported");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onData(DataExp dataExp) {
        Datatype datatype = dataExp.dt;
        if (!(datatype instanceof XSDatatypeImpl)) {
            this.writer.element("data-unknown", new String[]{"class", datatype.getClass().getName()});
            return;
        }
        XSDatatypeImpl xSDatatypeImpl = (XSDatatypeImpl) datatype;
        if (isPredefinedType(datatype)) {
            this.writer.element("data", new String[]{"type", xSDatatypeImpl.getName()});
        } else {
            serializeDataType(xSDatatypeImpl);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onElement(ElementExp elementExp) {
        this.writer.start("element");
        this.context.writeNameClass(elementExp.getNameClass());
        visitUnary(elementExp.contentModel);
        this.writer.end("element");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onEpsilon() {
        this.writer.element("empty");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onInterleave(InterleaveExp interleaveExp) {
        visitBinExp("interleave", interleaveExp, InterleaveExp.class);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onList(ListExp listExp) {
        this.writer.start("list");
        visitUnary(listExp.exp);
        this.writer.end("list");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onMixed(MixedExp mixedExp) {
        this.writer.start("mixed");
        visitUnary(mixedExp.exp);
        this.writer.end("mixed");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onNullSet() {
        this.writer.element("notAllowed");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onOneOrMore(OneOrMoreExp oneOrMoreExp) {
        this.writer.start("oneOrMore");
        visitUnary(oneOrMoreExp.exp);
        this.writer.end("oneOrMore");
    }

    public void onOptional(Expression expression) {
        if (expression instanceof OneOrMoreExp) {
            onZeroOrMore((OneOrMoreExp) expression);
            return;
        }
        this.writer.start("optional");
        visitUnary(expression);
        this.writer.end("optional");
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public abstract void onOther(OtherExp otherExp);

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public abstract void onRef(ReferenceExp referenceExp);

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onSequence(SequenceExp sequenceExp) {
        visitBinExp("group", sequenceExp, SequenceExp.class);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
    public void onValue(ValueExp valueExp) {
        Datatype datatype = valueExp.dt;
        if (!(datatype instanceof XSDatatypeImpl)) {
            throw new UnsupportedOperationException(valueExp.dt.getClass().getName());
        }
        XSDatatypeImpl xSDatatypeImpl = (XSDatatypeImpl) datatype;
        final ArrayList arrayList = new ArrayList();
        String strConvertToLexicalValue = xSDatatypeImpl.convertToLexicalValue(valueExp.value, new SerializationContext() { // from class: com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter.1
            @Override // com.ctc.wstx.shaded.msv_core.datatype.SerializationContext
            public String getNamespacePrefix(String str) {
                int size = arrayList.size() / 2;
                arrayList.add("xmlns:ns" + size);
                arrayList.add(str);
                return "ns" + size;
            }
        });
        if (xSDatatypeImpl != TokenType.theInstance) {
            arrayList.add("type");
            arrayList.add(xSDatatypeImpl.getName());
        }
        this.writer.start("value", (String[]) arrayList.toArray(new String[0]));
        this.writer.characters(strConvertToLexicalValue);
        this.writer.end("value");
    }

    public void onZeroOrMore(OneOrMoreExp oneOrMoreExp) {
        this.writer.start("zeroOrMore");
        visitUnary(oneOrMoreExp.exp);
        this.writer.end("zeroOrMore");
    }

    public void param(String str, String str2) {
        this.writer.start(di.am, new String[]{"name", str});
        this.writer.characters(str2);
        this.writer.end(di.am);
    }

    public void serializeDataType(XSDatatype xSDatatype) {
        if (xSDatatype instanceof UnionType) {
            serializeUnionType((UnionType) xSDatatype);
            return;
        }
        HashSet hashSet = new HashSet();
        Vector vector = new Vector();
        XSDatatype baseType = xSDatatype;
        while (true) {
            if (!(baseType instanceof DataTypeWithFacet) && !(baseType instanceof FinalComponent)) {
                if (baseType instanceof ListType) {
                    serializeListType((XSDatatypeImpl) xSDatatype);
                    return;
                }
                if (!(baseType instanceof ConcreteType)) {
                    throw new Error(baseType.getClass().getName());
                }
                if (baseType instanceof EmptyStringType) {
                    this.writer.element("value");
                    return;
                }
                if (baseType instanceof NoneType) {
                    this.writer.element("notAllowed");
                    return;
                }
                this.writer.start("data", new String[]{"type", baseType.getName()});
                int size = vector.size() - 1;
                while (true) {
                    if (size < 0) {
                        this.writer.end("data");
                        return;
                    }
                    DataTypeWithFacet dataTypeWithFacet = (DataTypeWithFacet) vector.get(size);
                    if (dataTypeWithFacet instanceof LengthFacet) {
                        param(XSDatatype.FACET_LENGTH, Long.toString(((LengthFacet) dataTypeWithFacet).length));
                    } else if (dataTypeWithFacet instanceof MinLengthFacet) {
                        param(XSDatatype.FACET_MINLENGTH, Long.toString(((MinLengthFacet) dataTypeWithFacet).minLength));
                    } else if (dataTypeWithFacet instanceof MaxLengthFacet) {
                        param(XSDatatype.FACET_MAXLENGTH, Long.toString(((MaxLengthFacet) dataTypeWithFacet).maxLength));
                    } else if (dataTypeWithFacet instanceof PatternFacet) {
                        PatternFacet patternFacet = (PatternFacet) dataTypeWithFacet;
                        String string = "";
                        for (int i10 = 0; i10 < patternFacet.getRegExps().length; i10++) {
                            if (string.length() != 0) {
                                string = string.concat(aw.aI);
                            }
                            StringBuilder sbD = q.d(string);
                            sbD.append(patternFacet.patterns[i10]);
                            string = sbD.toString();
                        }
                        param(XSDatatype.FACET_PATTERN, string);
                    } else if (dataTypeWithFacet instanceof TotalDigitsFacet) {
                        param(XSDatatype.FACET_TOTALDIGITS, Long.toString(((TotalDigitsFacet) dataTypeWithFacet).precision));
                    } else if (dataTypeWithFacet instanceof FractionDigitsFacet) {
                        param(XSDatatype.FACET_FRACTIONDIGITS, Long.toString(((FractionDigitsFacet) dataTypeWithFacet).scale));
                    } else if (dataTypeWithFacet instanceof RangeFacet) {
                        param(dataTypeWithFacet.facetName, dataTypeWithFacet.convertToLexicalValue(((RangeFacet) dataTypeWithFacet).limitValue, null));
                    } else if (!(dataTypeWithFacet instanceof WhiteSpaceFacet)) {
                        throw new Error();
                    }
                    size--;
                }
            } else if (baseType instanceof FinalComponent) {
                baseType = baseType.getBaseType();
            } else {
                DataTypeWithFacet dataTypeWithFacet2 = (DataTypeWithFacet) baseType;
                String str = dataTypeWithFacet2.facetName;
                if (str.equals(XSDatatype.FACET_ENUMERATION)) {
                    serializeEnumeration((XSDatatypeImpl) xSDatatype, (EnumerationFacet) baseType);
                    return;
                }
                if (str.equals(XSDatatype.FACET_WHITESPACE)) {
                    System.err.println("warning: unsupported whiteSpace facet is ignored");
                    baseType = baseType.getBaseType();
                } else {
                    if (!hashSet.contains(str) || hashSet.equals(XSDatatype.FACET_PATTERN)) {
                        hashSet.add(str);
                        vector.add(baseType);
                    }
                    baseType = dataTypeWithFacet2.baseType;
                }
            }
        }
    }

    public void serializeEnumeration(XSDatatypeImpl xSDatatypeImpl, EnumerationFacet enumerationFacet) {
        Object[] array = enumerationFacet.values.toArray();
        if (array.length > 1) {
            this.writer.start("choice");
        }
        for (Object obj : array) {
            final Vector vector = new Vector();
            String strConvertToLexicalValue = xSDatatypeImpl.convertToLexicalValue(obj, new SerializationContext() { // from class: com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter.2
                @Override // com.ctc.wstx.shaded.msv_core.datatype.SerializationContext
                public String getNamespacePrefix(String str) {
                    int size = vector.size() / 2;
                    vector.add("xmlns:ns" + size);
                    vector.add(str);
                    return "ns" + size;
                }
            });
            boolean zIsValid = xSDatatypeImpl.isValid(strConvertToLexicalValue, new ValidationContext() { // from class: com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter.3
                @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
                public String getBaseUri() {
                    return null;
                }

                @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
                public boolean isNotation(String str) {
                    return true;
                }

                @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
                public boolean isUnparsedEntity(String str) {
                    return true;
                }

                @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
                public String resolveNamespacePrefix(String str) {
                    if (!str.startsWith("ns")) {
                        return null;
                    }
                    return (String) vector.get((Integer.parseInt(str.substring(2)) * 2) + 1);
                }
            });
            vector.add("type");
            vector.add(xSDatatypeImpl.getConcreteType().getName());
            if (zIsValid) {
                this.writer.start("value", (String[]) vector.toArray(new String[0]));
                this.writer.characters(strConvertToLexicalValue);
                this.writer.end("value");
            }
        }
        if (array.length > 1) {
            this.writer.end("choice");
        }
    }

    public void serializeListType(XSDatatypeImpl xSDatatypeImpl) {
        ListType listType = (ListType) xSDatatypeImpl.getConcreteType();
        int i10 = 0;
        if (xSDatatypeImpl.getFacetObject(XSDatatype.FACET_LENGTH) != null) {
            int i11 = ((LengthFacet) xSDatatypeImpl.getFacetObject(XSDatatype.FACET_LENGTH)).length;
            this.writer.start("list");
            while (i10 < i11) {
                serializeDataType(listType.itemType);
                i10++;
            }
            this.writer.end("list");
            return;
        }
        if (xSDatatypeImpl.getFacetObject(XSDatatype.FACET_MAXLENGTH) != null) {
            throw new UnsupportedOperationException("warning: maxLength facet to list type is not properly converted.");
        }
        MinLengthFacet minLengthFacet = (MinLengthFacet) xSDatatypeImpl.getFacetObject(XSDatatype.FACET_MINLENGTH);
        this.writer.start("list");
        if (minLengthFacet != null) {
            while (i10 < minLengthFacet.minLength) {
                serializeDataType(listType.itemType);
                i10++;
            }
        }
        this.writer.start("zeroOrMore");
        serializeDataType(listType.itemType);
        this.writer.end("zeroOrMore");
        this.writer.end("list");
    }

    public void serializeUnionType(UnionType unionType) {
        this.writer.start("choice");
        int i10 = 0;
        while (true) {
            XSDatatypeImpl[] xSDatatypeImplArr = unionType.memberTypes;
            if (i10 >= xSDatatypeImplArr.length) {
                this.writer.end("choice");
                return;
            } else {
                serializeDataType(xSDatatypeImplArr[i10]);
                i10++;
            }
        }
    }

    public void visitBinExp(String str, BinaryExp binaryExp, Class<?> cls) {
        this.writer.start(str);
        for (Expression expression : binaryExp.getChildren()) {
            expression.visit(this);
        }
        this.writer.end(str);
    }

    public void visitUnary(Expression expression) {
        if (!(expression instanceof SequenceExp)) {
            expression.visit(this);
            return;
        }
        SequenceExp sequenceExp = (SequenceExp) expression;
        visitUnary(sequenceExp.exp1);
        sequenceExp.exp2.visit(this);
    }
}
