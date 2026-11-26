package com.ctc.wstx.shaded.msv_core.reader.dtd;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeException;
import com.ctc.wstx.shaded.msv.relaxng_datatype.DatatypeLibrary;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.ngimpl.DataTypeLibraryImpl;
import com.ctc.wstx.shaded.msv_core.grammar.ChoiceNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.NameClass;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.grammar.SimpleNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.dtd.LocalNameClass;
import com.ctc.wstx.shaded.msv_core.grammar.trex.ElementPattern;
import com.ctc.wstx.shaded.msv_core.grammar.trex.TREXGrammar;
import com.ctc.wstx.shaded.msv_core.reader.Controller;
import com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.InputEntity;
import com.ctc.wstx.shaded.msv_core.util.StringPair;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;
import org.xml.sax.helpers.LocatorImpl;

/* JADX INFO: loaded from: classes.dex */
public class DTDReader implements DTDEventListener {
    protected static final String ABANDON_URI_SNIFFING = "*";
    public static final String ERR_UNDECLARED_PREFIX = "DTDReader.UndeclaredPrefix";
    public static final String ERR_UNDEFINED_ELEMENT = "DTDReader.UndefinedElement";
    public static final String WRN_ATTEMPT_TO_USE_NAMESPACE = "DTDReader.Warning.AttemptToUseNamespace";
    protected short connectorType;
    protected Expression contentModel;
    protected Context contextStack;
    protected final Controller controller;
    protected final TREXGrammar grammar;
    protected Locator locator;
    private DatatypeLibrary datatypeLibrary = new DataTypeLibraryImpl();
    protected final Map<String, Set<String>> namespaces = createInitialNamespaceMap();
    protected final Map<String, Object> elementDecls = new HashMap();
    protected final Map<String, Map<String, Object>> attributeDecls = new HashMap();
    protected final short CONNECTOR_UNKNOWN = -999;
    private boolean reportedXmlnsWarning = false;
    private final Map<Object, Locator> declaredLocations = new HashMap();

    public static class AttModel {
        boolean required;
        Expression value;

        public AttModel(Expression expression, boolean z10) {
            this.value = expression;
            this.required = z10;
        }
    }

    public class Context {
        final short connectorType;
        final Expression exp;
        final Context previous;

        public Context(Context context, Expression expression, short s10) {
            this.exp = expression;
            this.connectorType = s10;
            this.previous = context;
        }
    }

    public DTDReader(GrammarReaderController grammarReaderController, ExpressionPool expressionPool) {
        this.controller = new Controller(grammarReaderController);
        this.grammar = new TREXGrammar(expressionPool);
    }

    public static final Map<String, Set<String>> createInitialNamespaceMap() {
        HashMap map = new HashMap();
        HashSet hashSet = new HashSet();
        hashSet.add(XMLValidationSchema.SCHEMA_ID_DTD);
        map.put("xml", hashSet);
        return map;
    }

    private Set<String> getPossibleNamespaces(String str) {
        Set<String> set = this.namespaces.get(str);
        if (set != null) {
            return set;
        }
        HashSet hashSet = new HashSet();
        this.namespaces.put(str, hashSet);
        return hashSet;
    }

    public static TREXGrammar parse(InputSource inputSource, GrammarReaderController grammarReaderController) {
        return parse(inputSource, grammarReaderController, new ExpressionPool());
    }

    public static TREXGrammar parse(InputSource inputSource, GrammarReaderController grammarReaderController, ExpressionPool expressionPool) {
        try {
            DTDReader dTDReader = new DTDReader(grammarReaderController, expressionPool);
            DTDParser dTDParser = new DTDParser();
            dTDParser.setDtdHandler(dTDReader);
            dTDParser.setEntityResolver(grammarReaderController);
            dTDParser.parse(inputSource);
            return dTDReader.getResult();
        } catch (SAXParseException unused) {
            return null;
        } catch (Exception e10) {
            grammarReaderController.error(new Locator[0], e10.getMessage(), e10);
            return null;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void attributeDecl(String str, String str2, String str3, String[] strArr, short s10, String str4) throws SAXException {
        if (str2.startsWith("xmlns")) {
            if (!this.reportedXmlnsWarning) {
                this.controller.warning(new Locator[]{this.locator}, Localizer.localize(WRN_ATTEMPT_TO_USE_NAMESPACE));
            }
            this.reportedXmlnsWarning = true;
            if (str4 == null) {
                str4 = "*";
            }
            (str2.equals("xmlns") ? getPossibleNamespaces("") : getPossibleNamespaces(str2.substring(6))).add(str4);
            return;
        }
        Map<String, Object> map = this.attributeDecls.get(str);
        if (map == null) {
            map = new HashMap<>();
            this.attributeDecls.put(str, map);
        }
        AttModel attModel = new AttModel(createAttributeBody(str, str2, str3, strArr, s10, str4), s10 == 3);
        setDeclaredLocationOf(attModel);
        map.put(str2, attModel);
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void characters(char[] cArr, int i10, int i11) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void childElement(String str, short s10) {
        Expression expressionProcessOccurs = processOccurs(this.grammar.namedPatterns.getOrCreate(str), s10);
        if (this.connectorType != -999) {
            combineToContentModel(expressionProcessOccurs);
        } else {
            if (this.contentModel != null) {
                throw new Error();
            }
            this.contentModel = expressionProcessOccurs;
        }
    }

    public void combineToContentModel(Expression expression) {
        short s10 = this.connectorType;
        if (s10 == 0) {
            this.contentModel = this.grammar.pool.createChoice(this.contentModel, expression);
        } else {
            if (s10 != 1) {
                throw new Error();
            }
            this.contentModel = this.grammar.pool.createSequence(this.contentModel, expression);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void comment(String str) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void connector(short s10) throws SAXException {
        short s11 = this.connectorType;
        if (s11 == -999) {
            this.connectorType = s10;
        } else if (s11 != s10) {
            throw new Error();
        }
    }

    public Expression createAttributeBody(String str, String str2, String str3, String[] strArr, short s10, String str4) throws SAXException {
        Datatype datatypeCreateDatatype = createDatatype(str3);
        StringPair stringPair = new StringPair("", str3);
        if (strArr == null) {
            return s10 == 2 ? this.grammar.pool.createValue(datatypeCreateDatatype, stringPair, datatypeCreateDatatype.createValue(str4, null)) : this.grammar.pool.createData(datatypeCreateDatatype, stringPair);
        }
        Expression expressionCreateChoice = Expression.nullSet;
        for (String str5 : strArr) {
            ExpressionPool expressionPool = this.grammar.pool;
            expressionCreateChoice = expressionPool.createChoice(expressionCreateChoice, expressionPool.createValue(datatypeCreateDatatype, stringPair, datatypeCreateDatatype.createValue(str5, null)));
        }
        return expressionCreateChoice;
    }

    public Datatype createDatatype(String str) {
        try {
            if ("CDATA".equals(str)) {
                return this.datatypeLibrary.createDatatype("normalizedString");
            }
            return DTDParser.TYPE_ENUMERATION.equals(str) ? this.datatypeLibrary.createDatatype("token") : this.datatypeLibrary.createDatatype(str);
        } catch (DatatypeException e10) {
            e10.printStackTrace();
            throw new InternalError();
        }
    }

    public ReferenceExp createElementDeclaration(String str) {
        Map<String, Object> map = this.attributeDecls.get(str);
        Expression expressionCreateSequence = Expression.epsilon;
        if (map != null) {
            for (String str2 : map.keySet()) {
                AttModel attModel = (AttModel) map.get(str2);
                Expression expressionCreateAttribute = this.grammar.pool.createAttribute(getNameClass(str2, true), attModel.value, null);
                if (!attModel.required) {
                    expressionCreateAttribute = this.grammar.pool.createOptional(expressionCreateAttribute);
                }
                expressionCreateSequence = this.grammar.pool.createSequence(expressionCreateSequence, expressionCreateAttribute);
            }
        }
        ReferenceExp orCreate = this.grammar.namedPatterns.getOrCreate(str);
        ElementPattern elementPattern = new ElementPattern(getNameClass(str, false), this.grammar.pool.createSequence(expressionCreateSequence, (Expression) this.elementDecls.get(str)));
        orCreate.exp = elementPattern;
        this.declaredLocations.put(elementPattern, getDeclaredLocationOf(orCreate));
        return orCreate;
    }

    public Expression createElementDeclarations() {
        Expression expressionCreateChoice = Expression.nullSet;
        Iterator<String> it = this.elementDecls.keySet().iterator();
        while (it.hasNext()) {
            expressionCreateChoice = this.grammar.pool.createChoice(expressionCreateChoice, createElementDeclaration(it.next()));
        }
        return expressionCreateChoice;
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void endCDATA() throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void endContentModel(String str, short s10) {
        Expression expression = this.contentModel;
        if (expression == null) {
            throw new Error();
        }
        if (s10 == 0) {
            this.contentModel = Expression.epsilon;
        } else if (s10 == 2) {
            if (expression != Expression.nullSet) {
                ExpressionPool expressionPool = this.grammar.pool;
                this.contentModel = expressionPool.createMixed(expressionPool.createZeroOrMore(expression));
            } else {
                this.contentModel = Expression.anyString;
            }
        }
        setDeclaredLocationOf(this.grammar.namedPatterns.getOrCreate(str));
        this.elementDecls.put(str, this.contentModel);
        this.contentModel = null;
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void endDTD() throws SAXException {
        Expression expressionCreateElementDeclarations = createElementDeclarations();
        ReferenceExp anyExp = getAnyExp();
        ExpressionPool expressionPool = this.grammar.pool;
        anyExp.exp = expressionPool.createMixed(expressionPool.createZeroOrMore(expressionCreateElementDeclarations));
        TREXGrammar tREXGrammar = this.grammar;
        tREXGrammar.exp = expressionCreateElementDeclarations;
        for (ReferenceExp referenceExp : tREXGrammar.namedPatterns.getAll()) {
            if (referenceExp.exp == null) {
                this.controller.error(new Locator[]{this.locator}, Localizer.localize(ERR_UNDEFINED_ELEMENT, new Object[]{referenceExp.name}), null);
            }
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void endModelGroup(short s10) {
        Expression expressionProcessOccurs = processOccurs(this.contentModel, s10);
        Context context = this.contextStack;
        Expression expression = context.exp;
        this.contentModel = expression;
        this.connectorType = context.connectorType;
        this.contextStack = context.previous;
        if (expression == null) {
            this.contentModel = expressionProcessOccurs;
        } else {
            combineToContentModel(expressionProcessOccurs);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void error(SAXParseException sAXParseException) throws SAXException {
        this.controller.error(sAXParseException);
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void externalGeneralEntityDecl(String str, String str2, String str3) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void externalParameterEntityDecl(String str, String str2, String str3) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void fatalError(SAXParseException sAXParseException) throws SAXException {
        this.controller.fatalError(sAXParseException);
    }

    public final ReferenceExp getAnyExp() {
        return this.grammar.namedPatterns.getOrCreate("$  all  $");
    }

    public Locator getDeclaredLocationOf(Object obj) {
        return this.declaredLocations.get(obj);
    }

    public NameClass getNameClass(String str, boolean z10) {
        String[] strArrSplitQName = splitQName(str);
        if (strArrSplitQName[0].length() == 0 && z10) {
            return new SimpleNameClass(strArrSplitQName[0], strArrSplitQName[1]);
        }
        Set<String> set = this.namespaces.get(strArrSplitQName[0]);
        if (set == null) {
            if (strArrSplitQName[0].equals("")) {
                return new SimpleNameClass("", strArrSplitQName[1]);
            }
            this.controller.error(new Locator[]{this.locator}, Localizer.localize(ERR_UNDECLARED_PREFIX, strArrSplitQName[0]), null);
            return new LocalNameClass(strArrSplitQName[1]);
        }
        if (set.contains("*")) {
            return new LocalNameClass(strArrSplitQName[1]);
        }
        String[] strArr = (String[]) set.toArray(new String[set.size()]);
        NameClass simpleNameClass = new SimpleNameClass(strArr[0], strArrSplitQName[1]);
        int i10 = 1;
        while (i10 < set.size()) {
            ChoiceNameClass choiceNameClass = new ChoiceNameClass(simpleNameClass, new SimpleNameClass(strArr[i10], strArrSplitQName[1]));
            i10++;
            simpleNameClass = choiceNameClass;
        }
        return simpleNameClass;
    }

    public TREXGrammar getResult() {
        if (this.controller.hadError()) {
            return null;
        }
        return this.grammar;
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void ignorableWhitespace(char[] cArr, int i10, int i11) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void internalGeneralEntityDecl(String str, String str2) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void internalParameterEntityDecl(String str, String str2) throws SAXException {
    }

    public boolean isUnparsedEntity(String str) {
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void mixedElement(String str) {
        Expression expression = this.contentModel;
        if (expression == null) {
            throw new Error();
        }
        TREXGrammar tREXGrammar = this.grammar;
        this.contentModel = tREXGrammar.pool.createChoice(expression, tREXGrammar.namedPatterns.getOrCreate(str));
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void notationDecl(String str, String str2, String str3) throws SAXException {
    }

    public Expression processOccurs(Expression expression, short s10) {
        if (s10 == 0) {
            return this.grammar.pool.createZeroOrMore(expression);
        }
        if (s10 == 1) {
            return this.grammar.pool.createOneOrMore(expression);
        }
        if (s10 == 2) {
            return this.grammar.pool.createOptional(expression);
        }
        if (s10 == 3) {
            return expression;
        }
        throw new Error();
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void processingInstruction(String str, String str2) throws SAXException {
    }

    public String resolveNamespacePrefix(String str) {
        throw new Error();
    }

    public void setDatatypeLibrary(DatatypeLibrary datatypeLibrary) {
        this.datatypeLibrary = datatypeLibrary;
    }

    public void setDeclaredLocationOf(Object obj) {
        this.declaredLocations.put(obj, new LocatorImpl(this.locator));
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void setDocumentLocator(Locator locator) {
        this.locator = locator;
    }

    public String[] splitQName(String str) {
        int iIndexOf = str.indexOf(58);
        return iIndexOf < 0 ? new String[]{"", str} : new String[]{str.substring(0, iIndexOf), str.substring(iIndexOf + 1)};
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void startCDATA() throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void startContentModel(String str, short s10) {
        if (this.contentModel != null) {
            throw new Error();
        }
        if (s10 == 2) {
            this.contentModel = Expression.nullSet;
        }
        if (s10 == 1) {
            this.contentModel = getAnyExp();
        }
        if (s10 == 0) {
            this.contentModel = Expression.epsilon;
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void startDTD(InputEntity inputEntity) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void startModelGroup() {
        this.contextStack = new Context(this.contextStack, this.contentModel, this.connectorType);
        this.contentModel = null;
        this.connectorType = (short) -999;
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void unparsedEntityDecl(String str, String str2, String str3, String str4) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDEventListener
    public void warning(SAXParseException sAXParseException) throws SAXException {
        this.controller.warning(sAXParseException);
    }
}
