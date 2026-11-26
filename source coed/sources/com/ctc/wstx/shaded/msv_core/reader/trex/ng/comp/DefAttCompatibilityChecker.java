package com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.OneOrMoreExp;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker;
import com.ctc.wstx.shaded.msv_core.grammar.util.RefExpRemover;
import com.ctc.wstx.shaded.msv_core.util.DatatypeRef;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.ResidualCalculator;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
class DefAttCompatibilityChecker extends CompatibilityChecker {
    public static final String CERR_DEFVALUE_COMPETING_ELEMENTS = "RELAXNGReader.Compatibility.DefaultValue.CompetingElements";
    public static final String CERR_DEFVALUE_COMPLEX_ELEMENTNAME = "RELAXNGReader.Compatibility.DefaultValue.ComplexElementName";
    public static final String CERR_DEFVALUE_CONTEXT_DEPENDENT_TYPE = "RELAXNGReader.Compatibility.DefaultValue.ContextDependentType";
    public static final String CERR_DEFVALUE_DIFFERENT_VALUES = "RELAXNGReader.Compatibility.DefaultValue.DifferentValues";
    public static final String CERR_DEFVALUE_INVALID = "RELAXNGReader.Compatibility.DefaultValue.Invalid";
    public static final String CERR_DEFVALUE_NAME_IS_NOT_SIMPLE = "RELAXNGReader.Compatibility.DefaultValue.NameIsNotSimple";
    public static final String CERR_DEFVALUE_NOT_OPTIONAL = "RELAXNGReader.Compatibility.DefaultValue.NotOptional";
    public static final String CERR_DEFVALUE_REPEATABLE = "RELAXNGReader.Compatibility.DefaultValue.Repeatable";
    private ExpressionWalker contextDependentTypeChecker;
    private final Map defaultedAttributes;
    private final RefExpRemover refRemover;

    public static final class Abort extends RuntimeException {
        private Abort() {
        }
    }

    public static final class DefAttMap {
        final Map<StringPair, String> defaultAttributes;
        final ElementExp sampleDecl;

        public DefAttMap(ElementExp elementExp, Map<StringPair, String> map) {
            this.sampleDecl = elementExp;
            this.defaultAttributes = map;
        }
    }

    public DefAttCompatibilityChecker(RELAXNGCompReader rELAXNGCompReader, Map<AttributeExp, String> map) {
        super(rELAXNGCompReader);
        this.refRemover = new RefExpRemover(this.reader.pool, false);
        this.contextDependentTypeChecker = new ExpressionWalker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker.2
            private void check(Datatype datatype, StringPair stringPair) {
                if (datatype.isContextDependent()) {
                    DefAttCompatibilityChecker.this.reportCompError(null, DefAttCompatibilityChecker.CERR_DEFVALUE_CONTEXT_DEPENDENT_TYPE, new Object[]{stringPair.localName});
                    throw new Abort();
                }
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
            public void onData(DataExp dataExp) {
                check(dataExp.dt, dataExp.name);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
            public void onValue(ValueExp valueExp) {
                check(valueExp.dt, valueExp.name);
            }
        };
        this.defaultedAttributes = map;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isEpsilon(Expression expression) {
        Expression expression2 = Expression.epsilon;
        return expression == expression2 || expression.visit(this.refRemover) == expression2;
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.CompatibilityChecker
    public void setCompatibility(boolean z10) {
        this.grammar.isDefaultAttributeValueCompatible = z10;
    }

    public void test() {
        this.grammar.isDefaultAttributeValueCompatible = true;
        if (this.defaultedAttributes.size() == 0) {
            return;
        }
        ResidualCalculator residualCalculator = new ResidualCalculator(this.reader.pool);
        for (Map.Entry entry : this.defaultedAttributes.entrySet()) {
            AttributeExp attributeExp = (AttributeExp) entry.getKey();
            String str = (String) entry.getValue();
            if (!(attributeExp.nameClass instanceof SimpleNameClass)) {
                reportCompError(new Locator[]{this.reader.getDeclaredLocationOf(attributeExp)}, CERR_DEFVALUE_NAME_IS_NOT_SIMPLE);
            }
            try {
                attributeExp.exp.visit(this.contextDependentTypeChecker);
                if (!residualCalculator.calcResidual(attributeExp.exp, new StringToken(residualCalculator, str, (IDContextProvider2) null, (DatatypeRef) null)).isEpsilonReducible()) {
                    reportCompError(new Locator[]{this.reader.getDeclaredLocationOf(attributeExp)}, CERR_DEFVALUE_INVALID, new Object[]{str});
                }
            } catch (Abort unused) {
            }
        }
        if (this.grammar.isDefaultAttributeValueCompatible) {
            final HashMap map = new HashMap();
            final HashSet<ElementExp> hashSet = new HashSet();
            this.grammar.visit(new ExpressionWalker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.DefAttCompatibilityChecker.1
                private boolean inOneOrMore = false;
                private boolean inChoice = false;
                private boolean inOptionalChoice = false;
                private boolean inSimpleElement = false;
                private Map<StringPair, String> currentAttributes = null;
                private SimpleNameClass currentElementName = null;

                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onAttribute(AttributeExp attributeExp2) {
                    if (DefAttCompatibilityChecker.this.defaultedAttributes.containsKey(attributeExp2)) {
                        if (!this.inOptionalChoice || !this.inChoice) {
                            DefAttCompatibilityChecker defAttCompatibilityChecker = DefAttCompatibilityChecker.this;
                            defAttCompatibilityChecker.reportCompError(new Locator[]{defAttCompatibilityChecker.reader.getDeclaredLocationOf(attributeExp2)}, DefAttCompatibilityChecker.CERR_DEFVALUE_NOT_OPTIONAL);
                            return;
                        }
                        if (this.inOneOrMore) {
                            DefAttCompatibilityChecker defAttCompatibilityChecker2 = DefAttCompatibilityChecker.this;
                            defAttCompatibilityChecker2.reportCompError(new Locator[]{defAttCompatibilityChecker2.reader.getDeclaredLocationOf(attributeExp2)}, DefAttCompatibilityChecker.CERR_DEFVALUE_REPEATABLE);
                            return;
                        }
                        if (!this.inSimpleElement) {
                            DefAttCompatibilityChecker defAttCompatibilityChecker3 = DefAttCompatibilityChecker.this;
                            defAttCompatibilityChecker3.reportCompError(new Locator[]{defAttCompatibilityChecker3.reader.getDeclaredLocationOf(attributeExp2)}, DefAttCompatibilityChecker.CERR_DEFVALUE_COMPLEX_ELEMENTNAME);
                            return;
                        }
                        String str2 = (String) DefAttCompatibilityChecker.this.defaultedAttributes.get(attributeExp2);
                        String strPut = this.currentAttributes.put(new StringPair((SimpleNameClass) attributeExp2.nameClass), str2);
                        if (strPut == null || strPut.equals(str2)) {
                            return;
                        }
                        DefAttCompatibilityChecker defAttCompatibilityChecker4 = DefAttCompatibilityChecker.this;
                        defAttCompatibilityChecker4.reportCompError(new Locator[]{defAttCompatibilityChecker4.reader.getDeclaredLocationOf(attributeExp2)}, DefAttCompatibilityChecker.CERR_DEFVALUE_DIFFERENT_VALUES, new Object[]{strPut, str2, this.currentElementName.localName, ((SimpleNameClass) attributeExp2.nameClass).localName});
                    }
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onChoice(ChoiceExp choiceExp) {
                    boolean z10 = this.inOptionalChoice;
                    boolean z11 = this.inChoice;
                    this.inChoice = true;
                    if (!DefAttCompatibilityChecker.this.isEpsilon(choiceExp.exp1) && !DefAttCompatibilityChecker.this.isEpsilon(choiceExp.exp2)) {
                        this.inOptionalChoice = false;
                    }
                    super.onChoice(choiceExp);
                    this.inOptionalChoice = z10;
                    this.inChoice = z11;
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onElement(ElementExp elementExp) {
                    StringPair stringPair;
                    if (hashSet.add(elementExp)) {
                        boolean z10 = this.inSimpleElement;
                        boolean z11 = this.inOptionalChoice;
                        boolean z12 = this.inChoice;
                        boolean z13 = this.inOneOrMore;
                        SimpleNameClass simpleNameClass = this.currentElementName;
                        Map<StringPair, String> map2 = this.currentAttributes;
                        boolean z14 = elementExp.getNameClass() instanceof SimpleNameClass;
                        this.inSimpleElement = z14;
                        this.inOptionalChoice = true;
                        this.inChoice = false;
                        this.inOneOrMore = false;
                        if (z14) {
                            SimpleNameClass simpleNameClass2 = (SimpleNameClass) elementExp.getNameClass();
                            this.currentElementName = simpleNameClass2;
                            stringPair = new StringPair(simpleNameClass2);
                            this.currentAttributes = new HashMap();
                        } else {
                            stringPair = null;
                            this.currentElementName = null;
                        }
                        elementExp.contentModel.visit(this);
                        if (stringPair != null) {
                            DefAttMap defAttMap = (DefAttMap) map.get(stringPair);
                            if (defAttMap == null) {
                                map.put(stringPair, new DefAttMap(elementExp, this.currentAttributes));
                            } else if (!defAttMap.defaultAttributes.equals(this.currentAttributes)) {
                                DefAttCompatibilityChecker defAttCompatibilityChecker = DefAttCompatibilityChecker.this;
                                defAttCompatibilityChecker.reportCompError(new Locator[]{defAttCompatibilityChecker.reader.getDeclaredLocationOf(defAttMap.sampleDecl), DefAttCompatibilityChecker.this.reader.getDeclaredLocationOf(elementExp)}, DefAttCompatibilityChecker.CERR_DEFVALUE_COMPETING_ELEMENTS, new Object[]{((SimpleNameClass) defAttMap.sampleDecl.getNameClass()).localName});
                                map.remove(stringPair);
                            }
                        }
                        this.inSimpleElement = z10;
                        this.inOptionalChoice = z11;
                        this.inChoice = z12;
                        this.inOneOrMore = z13;
                        this.currentElementName = simpleNameClass;
                        this.currentAttributes = map2;
                    }
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onList(ListExp listExp) {
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                public void onOneOrMore(OneOrMoreExp oneOrMoreExp) {
                    boolean z10 = this.inOneOrMore;
                    this.inOneOrMore = true;
                    oneOrMoreExp.exp.visit(this);
                    this.inOneOrMore = z10;
                }
            });
            for (ElementExp elementExp : hashSet) {
                NameClass nameClass = elementExp.getNameClass();
                if (!(nameClass instanceof SimpleNameClass)) {
                    for (Map.Entry entry2 : map.entrySet()) {
                        if (nameClass.accepts((StringPair) entry2.getKey())) {
                            DefAttMap defAttMap = (DefAttMap) entry2.getValue();
                            if (defAttMap.defaultAttributes.size() > 0) {
                                reportCompError(new Locator[]{this.reader.getDeclaredLocationOf(defAttMap.sampleDecl), this.reader.getDeclaredLocationOf(elementExp)}, CERR_DEFVALUE_COMPETING_ELEMENTS, new Object[]{((SimpleNameClass) defAttMap.sampleDecl.getNameClass()).localName});
                                return;
                            }
                        }
                    }
                }
            }
        }
    }
}
