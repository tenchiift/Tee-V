package com.ctc.wstx.shaded.msv_core.writer.relaxng;

import com.ctc.wstx.shaded.msv_core.grammar.AttributeExp;
import com.ctc.wstx.shaded.msv_core.grammar.BinaryExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceExp;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ConcurExp;
import com.ctc.wstx.shaded.msv_core.grammar.DataExp;
import com.ctc.wstx.shaded.msv_core.grammar.DifferenceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ElementExp;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionCloner;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.grammar.InterleaveExp;
import com.ctc.wstx.shaded.msv_core.grammar.ListExp;
import com.ctc.wstx.shaded.msv_core.grammar.MixedExp;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.NameClassVisitor;
import com.ctc.wstx.shaded.msv_core.grammar.NamespaceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.OneOrMoreExp;
import com.ctc.wstx.shaded.msv_core.grammar.OtherExp;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SequenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ValueExp;
import com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker;
import com.ctc.wstx.shaded.msv_core.grammar.util.PossibleNamesCollector;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDVocabulary;
import com.ctc.wstx.shaded.msv_core.reader.trex.ng.RELAXNGReader;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import com.ctc.wstx.shaded.msv_core.writer.GrammarWriter;
import com.ctc.wstx.shaded.msv_core.writer.SAXRuntimeException;
import com.ctc.wstx.shaded.msv_core.writer.XMLWriter;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import org.xml.sax.DocumentHandler;
import org.xml.sax.SAXException;
import org.xml.sax.helpers.LocatorImpl;

/* JADX INFO: loaded from: classes.dex */
public class RELAXNGWriter implements GrammarWriter, Context {
    protected String defaultNs;
    protected Map<Expression, String> exp2name;
    protected Grammar grammar;
    protected NameClassVisitor nameClassWriter;
    protected XMLWriter writer = new XMLWriter();
    protected SmartPatternWriter patternWriter = new SmartPatternWriter(this);

    public class SmartPatternWriter extends PatternWriter {
        public SmartPatternWriter(Context context) {
            super(context);
        }

        @Override // com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onAttribute(AttributeExp attributeExp) {
            NameClass nameClass = attributeExp.nameClass;
            if ((nameClass instanceof SimpleNameClass) && ((SimpleNameClass) nameClass).namespaceURI.equals("")) {
                this.writer.start("attribute", new String[]{"name", ((SimpleNameClass) attributeExp.nameClass).localName});
            } else {
                this.writer.start("attribute");
                this.context.writeNameClass(attributeExp.nameClass);
            }
            Expression expression = attributeExp.exp;
            if (expression != Expression.anyString) {
                visitUnary(expression);
            }
            this.writer.end("attribute");
        }

        @Override // com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onElement(ElementExp elementExp) {
            String str = RELAXNGWriter.this.exp2name.get(elementExp);
            if (str != null) {
                this.writer.element("ref", new String[]{"name", RELAXNGWriter.this.cleanName(str)});
            } else {
                writeElement(elementExp);
            }
        }

        @Override // com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onOther(OtherExp otherExp) {
            otherExp.exp.visit(this);
        }

        @Override // com.ctc.wstx.shaded.msv_core.writer.relaxng.PatternWriter, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
        public void onRef(ReferenceExp referenceExp) {
            String str = RELAXNGWriter.this.exp2name.get(referenceExp);
            if (str != null) {
                this.writer.element("ref", new String[]{"name", RELAXNGWriter.this.cleanName(str)});
            } else {
                referenceExp.exp.visit(this);
            }
        }

        public Expression simplify(Expression expression) {
            return expression.visit(new ExpressionCloner(RELAXNGWriter.this.grammar.getPool()) { // from class: com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter.SmartPatternWriter.1
                @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
                public Expression onAttribute(AttributeExp attributeExp) {
                    return attributeExp;
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
                public Expression onElement(ElementExp elementExp) {
                    return elementExp;
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
                public Expression onOther(OtherExp otherExp) {
                    return otherExp.exp.visit(this);
                }

                @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorExpression
                public Expression onRef(ReferenceExp referenceExp) {
                    return RELAXNGWriter.this.exp2name.containsKey(referenceExp) ? referenceExp : referenceExp.exp.visit(this);
                }
            });
        }

        /* JADX WARN: Code duplicated, block: B:7:0x0026  */
        public void writeElement(ElementExp elementExp) {
            NameClass nameClass = elementExp.getNameClass();
            if (nameClass instanceof SimpleNameClass) {
                SimpleNameClass simpleNameClass = (SimpleNameClass) nameClass;
                if (simpleNameClass.namespaceURI.equals(RELAXNGWriter.this.defaultNs)) {
                    this.writer.start("element", new String[]{"name", simpleNameClass.localName});
                } else {
                    this.writer.start("element");
                    RELAXNGWriter.this.writeNameClass(elementExp.getNameClass());
                }
            } else {
                this.writer.start("element");
                RELAXNGWriter.this.writeNameClass(elementExp.getNameClass());
            }
            visitUnary(simplify(elementExp.contentModel));
            this.writer.end("element");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String cleanName(String str) {
        return str.replaceAll("[():#/]", "_");
    }

    public NameClassVisitor createNameClassWriter() {
        return new NameClassWriter(this);
    }

    @Override // com.ctc.wstx.shaded.msv_core.writer.relaxng.Context
    public String getTargetNamespace() {
        return this.defaultNs;
    }

    @Override // com.ctc.wstx.shaded.msv_core.writer.relaxng.Context
    public XMLWriter getWriter() {
        return this.writer;
    }

    @Override // com.ctc.wstx.shaded.msv_core.writer.GrammarWriter
    public void setDocumentHandler(DocumentHandler documentHandler) {
        this.writer.setDocumentHandler(documentHandler);
    }

    public String sniffDefaultNs(Expression expression) {
        return (String) expression.visit(new ExpressionVisitor() { // from class: com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter.2
            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onAnyString() {
                return null;
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onAttribute(AttributeExp attributeExp) {
                return sniff(attributeExp.nameClass);
            }

            public Object onBinExp(BinaryExp binaryExp) {
                Object objVisit = binaryExp.exp1.visit(this);
                return objVisit == null ? binaryExp.exp2.visit(this) : objVisit;
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onChoice(ChoiceExp choiceExp) {
                return onBinExp(choiceExp);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onConcur(ConcurExp concurExp) {
                return onBinExp(concurExp);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onData(DataExp dataExp) {
                return null;
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onElement(ElementExp elementExp) {
                return sniff(elementExp.getNameClass());
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onEpsilon() {
                return null;
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onInterleave(InterleaveExp interleaveExp) {
                return onBinExp(interleaveExp);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onList(ListExp listExp) {
                return null;
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onMixed(MixedExp mixedExp) {
                return mixedExp.exp.visit(this);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onNullSet() {
                return null;
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onOneOrMore(OneOrMoreExp oneOrMoreExp) {
                return oneOrMoreExp.exp.visit(this);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onOther(OtherExp otherExp) {
                return otherExp.exp.visit(this);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onRef(ReferenceExp referenceExp) {
                return referenceExp.exp.visit(this);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onSequence(SequenceExp sequenceExp) {
                return onBinExp(sequenceExp);
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitor
            public Object onValue(ValueExp valueExp) {
                return null;
            }

            public String sniff(NameClass nameClass) {
                if (nameClass instanceof SimpleNameClass) {
                    return ((SimpleNameClass) nameClass).namespaceURI;
                }
                return null;
            }
        });
    }

    @Override // com.ctc.wstx.shaded.msv_core.writer.GrammarWriter
    public void write(Grammar grammar) throws SAXException {
        write(grammar, sniffDefaultNs(grammar.getTopLevel()));
    }

    public void write(Grammar grammar, String str) throws SAXException {
        this.defaultNs = str;
        this.grammar = grammar;
        final HashSet hashSet = new HashSet();
        final HashSet<Expression> hashSet2 = new HashSet();
        grammar.getTopLevel().visit(new ExpressionWalker() { // from class: com.ctc.wstx.shaded.msv_core.writer.relaxng.RELAXNGWriter.1
            @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
            public void onElement(ElementExp elementExp) {
                if (hashSet.contains(elementExp)) {
                    hashSet2.add(elementExp);
                } else {
                    hashSet.add(elementExp);
                    super.onElement(elementExp);
                }
            }

            @Override // com.ctc.wstx.shaded.msv_core.grammar.util.ExpressionWalker, com.ctc.wstx.shaded.msv_core.grammar.ExpressionVisitorVoid
            public void onRef(ReferenceExp referenceExp) {
                if (hashSet.contains(referenceExp)) {
                    hashSet2.add(referenceExp);
                } else {
                    hashSet.add(referenceExp);
                    super.onRef(referenceExp);
                }
            }
        });
        HashMap map = new HashMap();
        int i10 = 0;
        for (Expression expression : hashSet2) {
            if (expression instanceof ReferenceExp) {
                ReferenceExp referenceExp = (ReferenceExp) expression;
                String str2 = referenceExp.name;
                if (str2 == null) {
                    while (true) {
                        if (!map.containsKey("anonymous" + i10)) {
                            break;
                        } else {
                            i10++;
                        }
                    }
                    map.put("anonymous" + i10, expression);
                } else if (map.containsKey(str2)) {
                    int i11 = 2;
                    while (true) {
                        if (!map.containsKey(referenceExp.name + i11)) {
                            break;
                        } else {
                            i11++;
                        }
                    }
                    map.put(referenceExp.name + i11, expression);
                } else {
                    map.put(referenceExp.name, expression);
                }
            } else {
                if (!(expression instanceof ElementExp)) {
                    throw new Error();
                }
                NameClass nameClass = ((ElementExp) expression).getNameClass();
                if (nameClass instanceof SimpleNameClass) {
                    SimpleNameClass simpleNameClass = (SimpleNameClass) nameClass;
                    if (!map.containsKey(simpleNameClass.localName)) {
                        map.put(simpleNameClass.localName, expression);
                    }
                }
                while (true) {
                    if (!map.containsKey("element" + i10)) {
                        break;
                    } else {
                        i10++;
                    }
                }
                map.put("element" + i10, expression);
            }
        }
        this.exp2name = new HashMap();
        for (String str3 : map.keySet()) {
            this.exp2name.put((Expression) map.get(str3), str3);
        }
        this.nameClassWriter = createNameClassWriter();
        try {
            DocumentHandler documentHandler = this.writer.getDocumentHandler();
            documentHandler.setDocumentLocator(new LocatorImpl());
            documentHandler.startDocument();
            String str4 = this.defaultNs;
            if (str4 != null) {
                this.writer.start("grammar", new String[]{"ns", str4, "xmlns", RELAXNGReader.RELAXNGNamespace, "datatypeLibrary", XSDVocabulary.XMLSchemaNamespace});
            } else {
                this.writer.start("grammar", new String[]{"xmlns", RELAXNGReader.RELAXNGNamespace, "datatypeLibrary", XSDVocabulary.XMLSchemaNamespace});
            }
            this.writer.start("start");
            writeIsland(grammar.getTopLevel());
            this.writer.end("start");
            for (Expression expression2 : this.exp2name.keySet()) {
                String str5 = this.exp2name.get(expression2);
                if (expression2 instanceof ReferenceExp) {
                    expression2 = ((ReferenceExp) expression2).exp;
                }
                this.writer.start("define", new String[]{"name", cleanName(str5)});
                writeIsland(expression2);
                this.writer.end("define");
            }
            this.writer.end("grammar");
            documentHandler.endDocument();
        } catch (SAXRuntimeException e10) {
            throw e10.f9376e;
        }
    }

    public void writeIsland(Expression expression) {
        if (expression instanceof ElementExp) {
            this.patternWriter.writeElement((ElementExp) expression);
        } else {
            this.patternWriter.visitUnary(expression);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.writer.relaxng.Context
    public void writeNameClass(NameClass nameClass) {
        Set<StringPair> setCalc = PossibleNamesCollector.calc(nameClass);
        StringPair[] stringPairArr = (StringPair[]) setCalc.toArray(new StringPair[setCalc.size()]);
        HashSet hashSet = new HashSet();
        for (StringPair stringPair : stringPairArr) {
            hashSet.add(stringPair.namespaceURI);
        }
        String[] strArr = (String[]) hashSet.toArray(new String[hashSet.size()]);
        NameClass differenceNameClass = null;
        for (int i10 = 0; i10 < strArr.length; i10++) {
            if (strArr[i10] != PossibleNamesCollector.MAGIC) {
                NameClass namespaceNameClass = null;
                for (int i11 = 0; i11 < stringPairArr.length; i11++) {
                    if (stringPairArr[i11].namespaceURI.equals(strArr[i10])) {
                        StringPair stringPair2 = stringPairArr[i11];
                        if (stringPair2.localName != PossibleNamesCollector.MAGIC && nameClass.accepts(stringPair2) != nameClass.accepts(strArr[i10], PossibleNamesCollector.MAGIC)) {
                            namespaceNameClass = namespaceNameClass == null ? new SimpleNameClass(stringPairArr[i11]) : new ChoiceNameClass(namespaceNameClass, new SimpleNameClass(stringPairArr[i11]));
                        }
                    }
                }
                if (nameClass.accepts(strArr[i10], PossibleNamesCollector.MAGIC) != nameClass.accepts(PossibleNamesCollector.MAGIC, PossibleNamesCollector.MAGIC)) {
                    namespaceNameClass = namespaceNameClass == null ? new NamespaceNameClass(strArr[i10]) : new DifferenceNameClass(new NamespaceNameClass(strArr[i10]), namespaceNameClass);
                }
                differenceNameClass = differenceNameClass == null ? namespaceNameClass : new ChoiceNameClass(differenceNameClass, namespaceNameClass);
            }
        }
        if (nameClass.accepts(PossibleNamesCollector.MAGIC, PossibleNamesCollector.MAGIC)) {
            differenceNameClass = differenceNameClass == null ? NameClass.ALL : new DifferenceNameClass(NameClass.ALL, differenceNameClass);
        } else if (differenceNameClass == null) {
            this.writer.element("anyName");
            this.writer.element("notAllowed");
            return;
        }
        differenceNameClass.visit(this.nameClassWriter);
    }
}
