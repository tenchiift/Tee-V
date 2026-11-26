package com.ctc.wstx.shaded.msv_core.verifier.identity;

import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.driver.textui.Debug;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.ElementDeclExp;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.IdentityConstraint;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.KeyRefConstraint;
import com.ctc.wstx.shaded.msv_core.grammar.xmlschema.XMLSchemaGrammar;
import com.ctc.wstx.shaded.msv_core.util.LightStack;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;
import com.ctc.wstx.shaded.msv_core.verifier.ErrorInfo;
import com.ctc.wstx.shaded.msv_core.verifier.ValidityViolation;
import com.ctc.wstx.shaded.msv_core.verifier.Verifier;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.xmlschema.XSREDocDecl;
import java.text.MessageFormat;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.ResourceBundle;
import java.util.Set;
import java.util.Vector;
import org.xml.sax.ErrorHandler;
import org.xml.sax.Locator;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
public class IDConstraintChecker extends Verifier {
    public static final String ERR_DOUBLE_MATCH = "IdentityConstraint.DoubleMatch";
    public static final String ERR_NOT_UNIQUE = "IdentityConstraint.NotUnique";
    public static final String ERR_NOT_UNIQUE_DIAG = "IdentityConstraint.NotUnique.Diag";
    public static final String ERR_UNDEFINED_KEY = "IdentityConstraint.UndefinedKey";
    public static final String ERR_UNMATCHED_KEY_FIELD = "IdentityConstraint.UnmatchedKeyField";
    private final Map<IdentityConstraint, LightStack> activeScopes;
    protected final XMLSchemaGrammar grammar;
    private final Map<SelectorMatcher, Set<Object>> keyValues;
    protected final Vector<Matcher> matchers;
    private final Map<SelectorMatcher, SelectorMatcher> referenceScope;

    public IDConstraintChecker(XMLSchemaGrammar xMLSchemaGrammar, ErrorHandler errorHandler) {
        super(new XSREDocDecl(xMLSchemaGrammar), errorHandler);
        this.matchers = new Vector<>();
        this.keyValues = new HashMap();
        this.referenceScope = new HashMap();
        this.activeScopes = new HashMap();
        this.grammar = xMLSchemaGrammar;
    }

    public static String localizeMessage(String str, Object obj) {
        return localizeMessage(str, new Object[]{obj});
    }

    public static String localizeMessage(String str, Object[] objArr) {
        return MessageFormat.format(ResourceBundle.getBundle("com.ctc.wstx.shaded.msv_core.verifier.identity.Messages").getString(str), objArr);
    }

    public void add(Matcher matcher) {
        this.matchers.add(matcher);
    }

    public boolean addKeyValue(SelectorMatcher selectorMatcher, KeyValue keyValue) {
        Set<Object> set = this.keyValues.get(selectorMatcher);
        if (set == null) {
            Map<SelectorMatcher, Set<Object>> map = this.keyValues;
            HashSet hashSet = new HashSet();
            map.put(selectorMatcher, hashSet);
            set = hashSet;
        }
        return set.add(keyValue);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Verifier, org.xml.sax.ContentHandler
    public void characters(char[] cArr, int i10, int i11) throws SAXException {
        super.characters(cArr, i10, i11);
        int size = this.matchers.size();
        for (int i12 = 0; i12 < size; i12++) {
            this.matchers.get(i12).characters(cArr, i10, i11);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Verifier, org.xml.sax.ContentHandler
    public void endDocument() throws SAXException {
        super.endDocument();
        Map.Entry[] entryArr = (Map.Entry[]) this.keyValues.entrySet().toArray(new Map.Entry[this.keyValues.size()]);
        if (Debug.debug) {
            System.out.println("key/keyref check: there are " + this.keyValues.size() + " scope(s)");
        }
        for (int i10 = 0; i10 < entryArr.length; i10++) {
            SelectorMatcher selectorMatcher = (SelectorMatcher) entryArr[i10].getKey();
            Set set = (Set) entryArr[i10].getValue();
            if (selectorMatcher.idConst instanceof KeyRefConstraint) {
                Set<Object> set2 = this.keyValues.get(this.referenceScope.get(selectorMatcher));
                KeyValue[] keyValueArr = (KeyValue[]) set.toArray(new KeyValue[set.size()]);
                for (int i11 = 0; i11 < keyValueArr.length; i11++) {
                    if (set2 == null || !set2.contains(keyValueArr[i11])) {
                        Locator locator = keyValueArr[i11].locator;
                        IdentityConstraint identityConstraint = selectorMatcher.idConst;
                        reportError(locator, null, ERR_UNDEFINED_KEY, new Object[]{identityConstraint.namespaceURI, identityConstraint.localName});
                    }
                }
            }
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Verifier, com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier, org.xml.sax.ContentHandler
    public void endElement(String str, String str2, String str3) throws SAXException {
        super.endElement(str, str2, str3);
        Datatype[] lastCharacterType = getLastCharacterType();
        Datatype datatype = (lastCharacterType == null || lastCharacterType.length == 0) ? null : getLastCharacterType()[0];
        for (int size = this.matchers.size() - 1; size >= 0; size--) {
            this.matchers.get(size).endElement(datatype);
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Verifier
    public Datatype[] feedAttribute(Acceptor acceptor, String str, String str2, String str3, String str4) throws SAXException {
        Datatype[] datatypeArrFeedAttribute = super.feedAttribute(acceptor, str, str2, str3, str4);
        int size = this.matchers.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.matchers.get(i10).onAttribute(str, str2, str4, (datatypeArrFeedAttribute == null || datatypeArrFeedAttribute.length == 0) ? null : datatypeArrFeedAttribute[0]);
        }
        return datatypeArrFeedAttribute;
    }

    public SelectorMatcher getActiveScope(IdentityConstraint identityConstraint) {
        LightStack lightStack = this.activeScopes.get(identityConstraint);
        if (lightStack == null || lightStack.size() == 0) {
            return null;
        }
        return (SelectorMatcher) lightStack.top();
    }

    public KeyValue[] getKeyValues(SelectorMatcher selectorMatcher) {
        Set<Object> set = this.keyValues.get(selectorMatcher);
        return set == null ? new KeyValue[0] : (KeyValue[]) set.toArray(new KeyValue[set.size()]);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Verifier
    public void onNextAcceptorReady(StartTagInfo startTagInfo, Acceptor acceptor) throws SAXException {
        ElementDeclExp.XSElementExp xSElementExp;
        Vector<Object> vector;
        int size = this.matchers.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.matchers.get(i10).startElement(startTagInfo.namespaceURI, startTagInfo.localName);
        }
        Object ownerType = acceptor.getOwnerType();
        if (!(ownerType instanceof ElementDeclExp.XSElementExp) || (vector = (xSElementExp = (ElementDeclExp.XSElementExp) ownerType).identityConstraints) == null) {
            return;
        }
        int size2 = vector.size();
        for (int i11 = 0; i11 < size2; i11++) {
            add(new SelectorMatcher(this, (IdentityConstraint) xSElementExp.identityConstraints.get(i11), startTagInfo.namespaceURI, startTagInfo.localName));
        }
        for (int i12 = 0; i12 < size2; i12++) {
            IdentityConstraint identityConstraint = (IdentityConstraint) xSElementExp.identityConstraints.get(i12);
            if (identityConstraint instanceof KeyRefConstraint) {
                this.referenceScope.put(getActiveScope(identityConstraint), getActiveScope(((KeyRefConstraint) identityConstraint).key));
            }
        }
    }

    public void popActiveScope(IdentityConstraint identityConstraint, SelectorMatcher selectorMatcher) {
        LightStack lightStack = this.activeScopes.get(identityConstraint);
        if (lightStack == null) {
            throw new Error();
        }
        if (lightStack.pop() != selectorMatcher) {
            throw new Error();
        }
    }

    public void pushActiveScope(IdentityConstraint identityConstraint, SelectorMatcher selectorMatcher) {
        LightStack lightStack = this.activeScopes.get(identityConstraint);
        if (lightStack == null) {
            Map<IdentityConstraint, LightStack> map = this.activeScopes;
            LightStack lightStack2 = new LightStack();
            map.put(identityConstraint, lightStack2);
            lightStack = lightStack2;
        }
        lightStack.push(selectorMatcher);
    }

    public void remove(Matcher matcher) {
        this.matchers.remove(matcher);
    }

    public void reportError(ErrorInfo errorInfo, String str, Object[] objArr) throws SAXException {
        reportError(getLocator(), errorInfo, str, objArr);
    }

    public void reportError(Locator locator, ErrorInfo errorInfo, String str, Object[] objArr) throws SAXException {
        this.hadError = true;
        this.errorHandler.error(new ValidityViolation(locator, localizeMessage(str, objArr), errorInfo));
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.Verifier, org.xml.sax.ContentHandler
    public void startDocument() throws SAXException {
        super.startDocument();
        this.keyValues.clear();
    }
}
