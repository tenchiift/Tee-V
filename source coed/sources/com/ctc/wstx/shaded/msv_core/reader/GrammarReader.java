package com.ctc.wstx.shaded.msv_core.reader;

import androidx.appcompat.app.q;
import com.applovin.impl.v8;
import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.AnyURIType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.DurationType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.GDayType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.GMonthDayType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.GMonthType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.GYearMonthType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.GYearType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.NormalizedStringType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.NumberType;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype;
import com.ctc.wstx.shaded.msv_core.grammar.Expression;
import com.ctc.wstx.shaded.msv_core.grammar.ExpressionPool;
import com.ctc.wstx.shaded.msv_core.grammar.Grammar;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceContainer;
import com.ctc.wstx.shaded.msv_core.grammar.ReferenceExp;
import com.ctc.wstx.shaded.msv_core.reader.datatype.xsd.XSDatatypeExp;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.Uri;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken;
import java.io.IOException;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Vector;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.parsers.SAXParserFactory;
import javax.xml.transform.Source;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.sax.SAXResult;
import javax.xml.transform.sax.SAXSource;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.w3c.dom.ls.LSInput;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;
import org.xml.sax.XMLReader;
import org.xml.sax.helpers.DefaultHandler;
import org.xml.sax.helpers.LocatorImpl;
import org.xml.sax.helpers.XMLFilterImpl;

/* JADX INFO: loaded from: classes.dex */
public abstract class GrammarReader extends XMLFilterImpl implements IDContextProvider2 {
    public static final String ERR_BAD_ATTRIBUTE_VALUE = "GrammarReader.BadAttributeValue";
    public static final String ERR_BAD_TYPE = "GrammarReader.BadType";
    public static final String ERR_CHARACTERS = "GrammarReader.Characters";
    public static final String ERR_CONFLICTING_ATTRIBUTES = "GrammarReader.ConflictingAttribute";
    public static final String ERR_DATATYPE_ALREADY_DEFINED = "GrammarReader.DataTypeAlreadyDefined";
    public static final String ERR_DISALLOWED_ATTRIBUTE = "GrammarReader.DisallowedAttribute";
    public static final String ERR_FRAGMENT_IDENTIFIER = "GrammarReader.FragmentIdentifier";
    public static final String ERR_ILLEGAL_FINAL_VALUE = "GrammarReader.IllegalFinalValue";
    public static final String ERR_MALPLACED_ELEMENT = "GrammarReader.MalplacedElement";
    public static final String ERR_MISSING_ATTRIBUTE = "GrammarReader.MissingAttribute";
    public static final String ERR_MISSING_ATTRIBUTE_2 = "GrammarReader.MissingAttribute.2";
    public static final String ERR_MISSING_CHILD_EXPRESSION = "GrammarReader.Abstract.MissingChildExpression";
    public static final String ERR_MISSING_CHILD_TYPE = "GrammarReader.Abstract.MissingChildType";
    public static final String ERR_MISSING_TOPLEVEL = "GrammarReader.Abstract.MissingTopLevel";
    public static final String ERR_MORE_THAN_ONE_CHILD_EXPRESSION = "GrammarReader.Abstract.MoreThanOneChildExpression";
    public static final String ERR_MORE_THAN_ONE_CHILD_TYPE = "GrammarReader.Abstract.MoreThanOneChildType";
    public static final String ERR_RECURSIVE_DATATYPE = "GrammarReader.RecursiveDatatypeDefinition";
    public static final String ERR_RECURSIVE_INCLUDE = "GrammarReader.RecursiveInclude";
    public static final String ERR_RUNAWAY_EXPRESSION = "GrammarReader.Abstract.RunAwayExpression";
    public static final String ERR_UNDEFINED_DATATYPE = "GrammarReader.UndefinedDataType";
    public static final String WRN_DEPRECATED_TYPENAME = "GrammarReader.Warning.DeprecatedTypeName";
    public static final String WRN_MAYBE_WRONG_NAMESPACE = "GrammarReader.Warning.MaybeWrongNamespace";
    public static final PrefixResolver basePrefixResolver = new PrefixResolver() { // from class: com.ctc.wstx.shaded.msv_core.reader.GrammarReader.1
        @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.PrefixResolver
        public String resolve(String str) {
            if (str.equals("xml")) {
                return XMLValidationSchema.SCHEMA_ID_DTD;
            }
            return null;
        }
    };
    public final Controller controller;
    private Locator locator;
    public final SAXParserFactory parserFactory;
    private InclusionContext pendingIncludes;
    public final ExpressionPool pool;
    public PrefixResolver prefixResolver = basePrefixResolver;
    public final BackwardReferenceMap backwardReference = new BackwardReferenceMap();
    private final Map<Object, Locator> declaredLocations = new HashMap();
    private final Vector<BackPatch> backPatchJobs = new Vector<>();
    private final Vector<BackPatch> delayedBackPatchJobs = new Vector<>();

    public interface BackPatch {
        State getOwnerState();

        void patch();
    }

    public class BackwardReferenceMap {
        private final Map<Object, ArrayList<Object>> impl = new HashMap();

        public BackwardReferenceMap() {
        }

        public Locator[] getReferer(Object obj) {
            if (!this.impl.containsKey(obj)) {
                return null;
            }
            ArrayList<Object> arrayList = this.impl.get(obj);
            Locator[] locatorArr = new Locator[arrayList.size()];
            arrayList.toArray(locatorArr);
            return locatorArr;
        }

        public void memorizeLink(Object obj) {
            ArrayList<Object> arrayList;
            if (this.impl.containsKey(obj)) {
                arrayList = this.impl.get(obj);
            } else {
                ArrayList<Object> arrayList2 = new ArrayList<>();
                this.impl.put(obj, arrayList2);
                arrayList = arrayList2;
            }
            arrayList.add(new LocatorImpl(GrammarReader.this.getLocator()));
        }
    }

    public class ChainPrefixResolver implements PrefixResolver {
        public final String prefix;
        public final PrefixResolver previous;
        public final String uri;

        public ChainPrefixResolver(String str, String str2) {
            this.prefix = str;
            this.uri = str2;
            this.previous = GrammarReader.this.prefixResolver;
        }

        @Override // com.ctc.wstx.shaded.msv_core.reader.GrammarReader.PrefixResolver
        public String resolve(String str) {
            return str.equals(this.prefix) ? this.uri : this.previous.resolve(str);
        }
    }

    public class InclusionContext {
        final Locator locator;
        final PrefixResolver prefixResolver;
        final InclusionContext previousContext;
        final String systemId;

        public InclusionContext(PrefixResolver prefixResolver, Locator locator, String str, InclusionContext inclusionContext) {
            this.prefixResolver = prefixResolver;
            this.locator = locator;
            this.systemId = str;
            this.previousContext = inclusionContext;
        }
    }

    public interface PrefixResolver {
        String resolve(String str);
    }

    public GrammarReader(GrammarReaderController grammarReaderController, SAXParserFactory sAXParserFactory, ExpressionPool expressionPool, State state) {
        this.controller = new Controller(grammarReaderController);
        this.parserFactory = sAXParserFactory;
        if (sAXParserFactory != null && !sAXParserFactory.isNamespaceAware()) {
            throw new IllegalArgumentException("parser factory must be namespace-aware");
        }
        this.pool = expressionPool;
        pushState(state, null, null);
    }

    public static SAXParserFactory createParserFactory() {
        SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
        sAXParserFactoryNewInstance.setNamespaceAware(true);
        return sAXParserFactoryNewInstance;
    }

    public static Source inputSourceFromLSInput(LSInput lSInput) {
        Source sAXSource;
        if (lSInput instanceof DOMLSInput) {
            sAXSource = new DOMSource(((DOMLSInput) lSInput).getElement());
        } else {
            InputSource inputSource = new InputSource();
            if (lSInput.getCharacterStream() != null) {
                inputSource.setCharacterStream(lSInput.getCharacterStream());
            }
            if (lSInput.getByteStream() != null) {
                inputSource.setByteStream(lSInput.getByteStream());
            }
            if (lSInput.getStringData() != null) {
                inputSource.setCharacterStream(new StringReader(lSInput.getStringData()));
            }
            if (lSInput.getPublicId() != null) {
                inputSource.setPublicId(lSInput.getPublicId());
            }
            sAXSource = new SAXSource(inputSource);
        }
        if (lSInput.getSystemId() != null) {
            sAXSource.setSystemId(lSInput.getSystemId());
        }
        return sAXSource;
    }

    private void popInclusionContext() {
        InclusionContext inclusionContext = this.pendingIncludes;
        this.prefixResolver = inclusionContext.prefixResolver;
        setLocator(inclusionContext.locator);
        this.pendingIncludes = this.pendingIncludes.previousContext;
    }

    private Locator[] prepareLocation(Locator[] locatorArr) {
        if (locatorArr == null) {
            return getLocator() != null ? new Locator[]{getLocator()} : new Locator[0];
        }
        int i10 = 0;
        for (Locator locator : locatorArr) {
            if (locator != null) {
                i10++;
            }
        }
        if (locatorArr.length == i10) {
            return locatorArr;
        }
        Locator[] locatorArr2 = new Locator[i10];
        int i11 = 0;
        for (Locator locator2 : locatorArr) {
            if (locator2 != null) {
                locatorArr2[i11] = locator2;
                i11++;
            }
        }
        return locatorArr2;
    }

    private void pushInclusionContext() {
        this.pendingIncludes = new InclusionContext(this.prefixResolver, getLocator(), getLocator().getSystemId(), this.pendingIncludes);
        this.prefixResolver = basePrefixResolver;
        setLocator(null);
    }

    private final void runBackPatchJob(Vector<BackPatch> vector) {
        for (BackPatch backPatch : vector) {
            setLocator(backPatch.getOwnerState().getLocation());
            backPatch.patch();
        }
    }

    public final void _parse(Object obj, Locator locator) {
        try {
            XMLReader xMLReader = this.parserFactory.newSAXParser().getXMLReader();
            xMLReader.setContentHandler(this);
            xMLReader.setErrorHandler(this.controller);
            xMLReader.setEntityResolver(this.controller);
            if (obj instanceof InputSource) {
                xMLReader.parse((InputSource) obj);
            }
            if (obj instanceof String) {
                xMLReader.parse((String) obj);
            }
        } catch (IOException e10) {
            this.controller.error(e10, locator);
        } catch (ParserConfigurationException e11) {
            this.controller.error(e11, locator);
        } catch (SAXParseException e12) {
            this.controller.error(e12);
        } catch (SAXException e13) {
            this.controller.error(e13, locator);
        }
    }

    public final void addBackPatchJob(BackPatch backPatch) {
        this.backPatchJobs.add(backPatch);
    }

    public final void addBackPatchJob(XSDatatypeExp xSDatatypeExp) {
        this.delayedBackPatchJobs.add(xSDatatypeExp);
    }

    public final String combineURI(String str, String str2) {
        return Uri.resolve(str, str2);
    }

    public final String combineURL(String str, String str2) {
        return Uri.resolve(str, str2);
    }

    public abstract State createExpressionChildState(State state, StartTagInfo startTagInfo);

    public void detectUndefinedOnes(ReferenceContainer referenceContainer, String str) {
        for (ReferenceExp referenceExp : referenceContainer) {
            if (!referenceExp.isDefined()) {
                reportError(this.backwardReference.getReferer(referenceExp), str, new Object[]{referenceExp.name});
                referenceExp.exp = Expression.nullSet;
            }
        }
    }

    @Override // org.xml.sax.helpers.XMLFilterImpl, org.xml.sax.ContentHandler
    public void endPrefixMapping(String str) throws SAXException {
        this.prefixResolver = ((ChainPrefixResolver) this.prefixResolver).previous;
        super.endPrefixMapping(str);
    }

    public XSDatatype getBackwardCompatibleType(String str) {
        XSDatatype xSDatatype;
        if (str.equals("uriReference")) {
            xSDatatype = AnyURIType.theInstance;
        } else if (str.equals("number")) {
            xSDatatype = NumberType.theInstance;
        } else if (str.equals("timeDuration")) {
            xSDatatype = DurationType.theInstance;
        } else if (str.equals("CDATA")) {
            xSDatatype = NormalizedStringType.theInstance;
        } else if (str.equals("year")) {
            xSDatatype = GYearType.theInstance;
        } else if (str.equals("yearMonth")) {
            xSDatatype = GYearMonthType.theInstance;
        } else if (str.equals("month")) {
            xSDatatype = GMonthType.theInstance;
        } else if (str.equals("monthDay")) {
            xSDatatype = GMonthDayType.theInstance;
        } else {
            xSDatatype = str.equals("day") ? GDayType.theInstance : null;
        }
        if (xSDatatype != null) {
            reportWarning(WRN_DEPRECATED_TYPENAME, str, xSDatatype.displayName());
        }
        return xSDatatype;
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public String getBaseUri() {
        return getCurrentState().getBaseURI();
    }

    public final State getCurrentState() {
        return (State) super.getContentHandler();
    }

    public Locator getDeclaredLocationOf(Object obj) {
        return this.declaredLocations.get(obj);
    }

    public Locator getLocator() {
        return this.locator;
    }

    public abstract Grammar getResultAsGrammar();

    public Expression interceptExpression(State state, Expression expression) {
        return expression;
    }

    public abstract boolean isGrammarElement(StartTagInfo startTagInfo);

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public boolean isNotation(String str) {
        return true;
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public boolean isUnparsedEntity(String str) {
        return true;
    }

    public Iterator<Object> iterateInscopeNamespaces() {
        return new Iterator<Object>() { // from class: com.ctc.wstx.shaded.msv_core.reader.GrammarReader.2
            private PrefixResolver resolver;

            {
                this.resolver = proceed(GrammarReader.this.prefixResolver);
            }

            private PrefixResolver proceed(PrefixResolver prefixResolver) {
                while (prefixResolver instanceof ChainPrefixResolver) {
                    ChainPrefixResolver chainPrefixResolver = (ChainPrefixResolver) prefixResolver;
                    if (GrammarReader.this.resolveNamespacePrefix(chainPrefixResolver.prefix) == chainPrefixResolver.uri) {
                        return prefixResolver;
                    }
                    prefixResolver = chainPrefixResolver.previous;
                }
                return prefixResolver;
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                return this.resolver instanceof ChainPrefixResolver;
            }

            @Override // java.util.Iterator
            public Object next() {
                final ChainPrefixResolver chainPrefixResolver = (ChainPrefixResolver) this.resolver;
                this.resolver = proceed(chainPrefixResolver.previous);
                return new Map.Entry<Object, Object>() { // from class: com.ctc.wstx.shaded.msv_core.reader.GrammarReader.2.1
                    @Override // java.util.Map.Entry
                    public Object getKey() {
                        return chainPrefixResolver.prefix;
                    }

                    @Override // java.util.Map.Entry
                    public Object getValue() {
                        return chainPrefixResolver.uri;
                    }

                    @Override // java.util.Map.Entry
                    public Object setValue(Object obj) {
                        throw new UnsupportedOperationException();
                    }
                };
            }

            @Override // java.util.Iterator
            public void remove() {
                throw new UnsupportedOperationException();
            }
        };
    }

    public abstract String localizeMessage(String str, Object[] objArr);

    @Override // com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2
    public final void onID(Datatype datatype, StringToken stringToken) {
    }

    @Override // org.xml.sax.helpers.XMLFilterImpl, org.xml.sax.XMLReader
    public final void parse(String str) {
        _parse(str, null);
    }

    public void parse(Source source) throws TransformerException {
        InputSource inputSourceSourceToInputSource = SAXSource.sourceToInputSource(source);
        if (inputSourceSourceToInputSource != null) {
            parse(inputSourceSourceToInputSource);
            return;
        }
        LocatorImpl locatorImpl = new LocatorImpl();
        locatorImpl.setSystemId(source.getSystemId());
        setLocator(locatorImpl);
        TransformerFactory transformerFactoryNewInstance = TransformerFactory.newInstance();
        transformerFactoryNewInstance.newTransformer().transform(source, new SAXResult(this));
    }

    @Override // org.xml.sax.helpers.XMLFilterImpl, org.xml.sax.XMLReader
    public final void parse(InputSource inputSource) {
        _parse(inputSource, null);
    }

    public void popState() {
        State state = getCurrentState().parentState;
        if (state != null) {
            super.setContentHandler(state);
        } else {
            super.setContentHandler(new DefaultHandler());
        }
    }

    public void pushState(State state, State state2, StartTagInfo startTagInfo) {
        super.setContentHandler(state);
        state.init(this, state2, startTagInfo);
    }

    public final void reportError(Exception exc, String str) {
        reportError(str, (Object[]) null, exc, (Locator[]) null);
    }

    public final void reportError(Exception exc, String str, Object obj) {
        reportError(str, new Object[]{obj}, exc, (Locator[]) null);
    }

    public final void reportError(String str) {
        reportError(str, (Object[]) null, (Exception) null, (Locator[]) null);
    }

    public final void reportError(String str, Object obj) {
        reportError(str, new Object[]{obj}, (Exception) null, (Locator[]) null);
    }

    public final void reportError(String str, Object obj, Object obj2) {
        reportError(str, new Object[]{obj, obj2}, (Exception) null, (Locator[]) null);
    }

    public final void reportError(String str, Object obj, Object obj2, Object obj3) {
        reportError(str, new Object[]{obj, obj2, obj3}, (Exception) null, (Locator[]) null);
    }

    public final void reportError(String str, Object[] objArr, Exception exc, Locator[] locatorArr) {
        this.controller.error(prepareLocation(locatorArr), localizeMessage(str, objArr), exc);
    }

    public final void reportError(Locator[] locatorArr, String str, Object[] objArr) {
        reportError(str, objArr, (Exception) null, locatorArr);
    }

    public final void reportWarning(String str) {
        reportWarning(str, (Object[]) null, (Locator[]) null);
    }

    public final void reportWarning(String str, Object obj) {
        reportWarning(str, new Object[]{obj}, (Locator[]) null);
    }

    public final void reportWarning(String str, Object obj, Object obj2) {
        reportWarning(str, new Object[]{obj, obj2}, (Locator[]) null);
    }

    public final void reportWarning(String str, Object[] objArr, Locator[] locatorArr) {
        this.controller.warning(prepareLocation(locatorArr), localizeMessage(str, objArr));
    }

    public final InputSource resolveLocation(State state, String str) throws AbortException {
        try {
            String strCombineURI = combineURI(state.getBaseURI(), str);
            InputSource inputSourceResolveEntity = this.controller.resolveEntity(null, strCombineURI);
            return inputSourceResolveEntity == null ? new InputSource(strCombineURI) : inputSourceResolveEntity;
        } catch (IOException e10) {
            this.controller.error(e10, getLocator());
            throw AbortException.theInstance;
        } catch (SAXException e11) {
            this.controller.error(e11, getLocator());
            throw AbortException.theInstance;
        }
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public String resolveNamespacePrefix(String str) {
        return this.prefixResolver.resolve(str);
    }

    public final void runBackPatchJob() {
        Locator locator = getLocator();
        runBackPatchJob(this.backPatchJobs);
        runBackPatchJob(this.delayedBackPatchJobs);
        setLocator(locator);
    }

    public void setDeclaredLocationOf(Object obj) {
        this.declaredLocations.put(obj, new LocatorImpl(getLocator()));
    }

    @Override // org.xml.sax.helpers.XMLFilterImpl, org.xml.sax.ContentHandler
    public void setDocumentLocator(Locator locator) {
        super.setDocumentLocator(locator);
        setLocator(locator);
    }

    public void setLocator(Locator locator) {
        this.locator = locator;
    }

    public String[] splitQName(String str) {
        int iIndexOf = str.indexOf(58);
        if (iIndexOf < 0) {
            String strResolve = this.prefixResolver.resolve("");
            return new String[]{strResolve != null ? strResolve : "", str, str};
        }
        String strResolve2 = this.prefixResolver.resolve(str.substring(0, iIndexOf));
        if (strResolve2 == null) {
            return null;
        }
        return new String[]{strResolve2, str.substring(iIndexOf + 1), str};
    }

    @Override // org.xml.sax.helpers.XMLFilterImpl, org.xml.sax.ContentHandler
    public void startPrefixMapping(String str, String str2) throws SAXException {
        this.prefixResolver = new ChainPrefixResolver(str, str2);
        super.startPrefixMapping(str, str2);
    }

    public void switchSource(State state, String str, State state2) throws AbortException {
        if (str.indexOf(35) < 0) {
            switchSource(resolveLocation(state, str), state2);
        } else {
            reportError(ERR_FRAGMENT_IDENTIFIER, str);
            throw AbortException.theInstance;
        }
    }

    public void switchSource(Source source, State state) {
        String systemId = source.getSystemId();
        for (InclusionContext inclusionContext = this.pendingIncludes; inclusionContext != null; inclusionContext = inclusionContext.previousContext) {
            String str = inclusionContext.systemId;
            if (str != null && str.equals(systemId)) {
                String strC = "";
                for (InclusionContext inclusionContext2 = this.pendingIncludes; inclusionContext2 != inclusionContext; inclusionContext2 = inclusionContext2.previousContext) {
                    strC = q.c(new StringBuilder(), inclusionContext2.systemId, " > ", strC);
                }
                reportError(ERR_RECURSIVE_INCLUDE, v8.d(systemId, " > ", strC, systemId));
                return;
            }
        }
        pushInclusionContext();
        State currentState = getCurrentState();
        try {
            pushState(state, null, null);
            try {
                parse(source);
            } catch (TransformerConfigurationException e10) {
                this.controller.error("transform error", e10);
            } catch (TransformerException e11) {
                this.controller.error("transform error", e11);
            }
            super.setContentHandler(currentState);
            popInclusionContext();
        } catch (Throwable th2) {
            super.setContentHandler(currentState);
            popInclusionContext();
            throw th2;
        }
    }

    public void switchSource(InputSource inputSource, State state) {
        switchSource(new SAXSource(inputSource), state);
    }
}
