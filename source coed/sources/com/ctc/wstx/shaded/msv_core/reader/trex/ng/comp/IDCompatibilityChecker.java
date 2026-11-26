package com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataOrValueExp;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker;
import com.ctc.wstx.shaded.msv_core.grammar.util.RefExpRemover;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Vector;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
class IDCompatibilityChecker extends CompatibilityChecker {
    private static final String CERR_COMPETING = "RELAXNGReader.Compatibility.ID.Competing";
    private static final String CERR_COMPETING2 = "RELAXNGReader.Compatibility.ID.Competing2";
    private static final String CERR_ID_TYPE_WITH_NON_SIMPLE_ATTNAME = "RELAXNGReader.Compatibility.ID.IDTypeWithNonSimpleAttName";
    private static final String CERR_ID_TYPE_WITH_NON_SIMPLE_ELEMENTNAME = "RELAXNGReader.Compatibility.ID.IDTypeWithNonSimpleElementName";
    private static final String CERR_MALPLACED_ID_TYPE = "RELAXNGReader.Compatibility.ID.MalplacedIDType";

    public static class IDAttMap {
        final Map<StringPair, Object> idatts = new HashMap();
        final ElementExp sampleDecl;

        public IDAttMap(ElementExp elementExp) {
            this.sampleDecl = elementExp;
        }
    }

    public IDCompatibilityChecker(RELAXNGCompReader rELAXNGCompReader) {
        super(rELAXNGCompReader);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void _assert(boolean z10) {
        if (!z10) {
            throw new Error("assertion failed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String getSemanticsStr(int i10) {
        if (i10 == 1) {
            return DTDParser.TYPE_ID;
        }
        if (i10 == 2) {
            return DTDParser.TYPE_IDREF;
        }
        if (i10 == 3) {
            return DTDParser.TYPE_IDREFS;
        }
        throw new Error();
    }

    @Override // com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.CompatibilityChecker
    public void setCompatibility(boolean z10) {
        this.grammar.isIDcompatible = z10;
    }

    public void test() {
        this.grammar.isIDcompatible = true;
        final HashMap map = new HashMap();
        final HashSet<ElementExp> hashSet = new HashSet();
        final RefExpRemover refExpRemover = new RefExpRemover(this.reader.pool, false);
        this.reader.getGrammar().visit(new ExpressionWalker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker.1
            private StringPair elementName = null;
            private ElementExp curElm = null;
            private IDAttMap curAtts = null;

            private void checkIdType(DataOrValueExp dataOrValueExp) {
                if (dataOrValueExp.getType().getIdType() != 0) {
                    IDCompatibilityChecker iDCompatibilityChecker = IDCompatibilityChecker.this;
                    iDCompatibilityChecker.reportCompError(new Locator[]{iDCompatibilityChecker.reader.getDeclaredLocationOf(dataOrValueExp)}, IDCompatibilityChecker.CERR_MALPLACED_ID_TYPE, new Object[]{dataOrValueExp.getName().localName, IDCompatibilityChecker.getSemanticsStr(dataOrValueExp.getType().getIdType())});
                }
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
            public void onAttribute(AttributeExp attributeExp) {
                Expression expression = attributeExp.exp;
                if (!(expression instanceof DataOrValueExp)) {
                    expression.visit(this);
                    return;
                }
                DataOrValueExp dataOrValueExp = (DataOrValueExp) expression;
                if (dataOrValueExp.getType().getIdType() == 0) {
                    return;
                }
                NameClass nameClass = attributeExp.nameClass;
                if (!(nameClass instanceof SimpleNameClass)) {
                    IDCompatibilityChecker iDCompatibilityChecker = IDCompatibilityChecker.this;
                    iDCompatibilityChecker.reportCompError(new Locator[]{iDCompatibilityChecker.reader.getDeclaredLocationOf(attributeExp)}, IDCompatibilityChecker.CERR_ID_TYPE_WITH_NON_SIMPLE_ATTNAME, new Object[]{dataOrValueExp.getName().localName, IDCompatibilityChecker.getSemanticsStr(dataOrValueExp.getType().getIdType())});
                    return;
                }
                StringPair stringPair = new StringPair((SimpleNameClass) nameClass);
                if (this.elementName == null) {
                    IDCompatibilityChecker iDCompatibilityChecker2 = IDCompatibilityChecker.this;
                    iDCompatibilityChecker2.reportCompError(new Locator[]{iDCompatibilityChecker2.reader.getDeclaredLocationOf(attributeExp), IDCompatibilityChecker.this.reader.getDeclaredLocationOf(this.curElm)}, IDCompatibilityChecker.CERR_ID_TYPE_WITH_NON_SIMPLE_ELEMENTNAME, new Object[]{dataOrValueExp.getName().localName, IDCompatibilityChecker.getSemanticsStr(dataOrValueExp.getType().getIdType())});
                } else {
                    if (this.curAtts == null) {
                        this.curAtts = new IDAttMap(this.curElm);
                    }
                    this.curAtts.idatts.put(stringPair, dataOrValueExp.getName());
                }
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
            public void onData(DataExp dataExp) {
                checkIdType(dataExp);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
            public void onElement(ElementExp elementExp) {
                IDAttMap iDAttMap;
                if (hashSet.add(elementExp)) {
                    StringPair stringPair = this.elementName;
                    IDAttMap iDAttMap2 = this.curAtts;
                    ElementExp elementExp2 = this.curElm;
                    NameClass nameClass = elementExp.getNameClass();
                    if (nameClass instanceof SimpleNameClass) {
                        StringPair stringPair2 = new StringPair((SimpleNameClass) nameClass);
                        this.elementName = stringPair2;
                        this.curAtts = (IDAttMap) map.get(stringPair2);
                    } else {
                        this.elementName = null;
                    }
                    this.curElm = elementExp;
                    elementExp.contentModel.visit(refExpRemover).visit(this);
                    StringPair stringPair3 = this.elementName;
                    if (stringPair3 != null && (iDAttMap = this.curAtts) != null) {
                        map.put(stringPair3, iDAttMap);
                    }
                    this.elementName = stringPair;
                    this.curAtts = iDAttMap2;
                    this.curElm = elementExp2;
                }
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
            public void onValue(ValueExp valueExp) {
                checkIdType(valueExp);
            }
        });
        if (this.grammar.isIDcompatible) {
            final Vector vector = new Vector();
            for (final ElementExp elementExp : hashSet) {
                vector.clear();
                for (Map.Entry entry : map.entrySet()) {
                    if (elementExp.getNameClass().accepts((StringPair) entry.getKey())) {
                        vector.add(entry.getValue());
                    }
                }
                if (vector.size() != 0) {
                    elementExp.contentModel.visit(refExpRemover).visit(new ExpressionWalker() { // from class: com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.IDCompatibilityChecker.2
                        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                        public void onAttribute(AttributeExp attributeExp) {
                            Object obj = attributeExp.exp;
                            if (obj instanceof DataOrValueExp) {
                                DataOrValueExp dataOrValueExp = (DataOrValueExp) obj;
                                if (dataOrValueExp.getType().getIdType() != 0) {
                                    IDCompatibilityChecker._assert(vector.size() == 1);
                                    SimpleNameClass simpleNameClass = (SimpleNameClass) attributeExp.nameClass;
                                    IDAttMap iDAttMap = (IDAttMap) vector.get(0);
                                    if (dataOrValueExp.getName().equals(iDAttMap.idatts.get(new StringPair(simpleNameClass)))) {
                                        return;
                                    }
                                    IDCompatibilityChecker iDCompatibilityChecker = IDCompatibilityChecker.this;
                                    iDCompatibilityChecker.reportCompError(new Locator[]{iDCompatibilityChecker.reader.getDeclaredLocationOf(attributeExp), IDCompatibilityChecker.this.reader.getDeclaredLocationOf(iDAttMap.sampleDecl)}, IDCompatibilityChecker.CERR_COMPETING, new Object[]{dataOrValueExp.getName().localName, IDCompatibilityChecker.getSemanticsStr(dataOrValueExp.getType().getIdType())});
                                    return;
                                }
                            }
                            for (int size = vector.size() - 1; size >= 0; size--) {
                                IDAttMap iDAttMap2 = (IDAttMap) vector.get(size);
                                for (Map.Entry<StringPair, Object> entry2 : iDAttMap2.idatts.entrySet()) {
                                    if (attributeExp.nameClass.accepts(entry2.getKey())) {
                                        IDCompatibilityChecker iDCompatibilityChecker2 = IDCompatibilityChecker.this;
                                        iDCompatibilityChecker2.reportCompError(new Locator[]{iDCompatibilityChecker2.reader.getDeclaredLocationOf(attributeExp), IDCompatibilityChecker.this.reader.getDeclaredLocationOf(elementExp), IDCompatibilityChecker.this.reader.getDeclaredLocationOf(iDAttMap2.sampleDecl)}, IDCompatibilityChecker.CERR_COMPETING2, new Object[]{entry2.getKey().localName, ((StringPair) entry2.getValue()).localName});
                                        return;
                                    }
                                }
                            }
                        }

                        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                        public void onElement(ElementExp elementExp2) {
                        }

                        @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
                        public void onList(ListExp listExp) {
                        }
                    });
                }
            }
        }
    }
}
