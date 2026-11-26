package com.ctc.wstx.shaded.msv_core.scanner.dtd;

import a3.c;
import a9.a;
import androidx.appcompat.app.t;
import com.ctc.wstx.api.InvalidCharHandler;
import com.ctc.wstx.cfg.XmlConsts;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.IOException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashSet;
import java.util.Hashtable;
import java.util.Locale;
import java.util.Set;
import java.util.Vector;
import org.xml.sax.EntityResolver;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;
import org.xml.sax.SAXException;
import org.xml.sax.SAXParseException;

/* JADX INFO: loaded from: classes.dex */
public class DTDParser {
    public static final String TYPE_CDATA = "CDATA";
    public static final String TYPE_ENTITIES = "ENTITIES";
    public static final String TYPE_ENTITY = "ENTITY";
    public static final String TYPE_ENUMERATION = "ENUMERATION";
    public static final String TYPE_ID = "ID";
    public static final String TYPE_IDREF = "IDREF";
    public static final String TYPE_IDREFS = "IDREFS";
    public static final String TYPE_NMTOKEN = "NMTOKEN";
    public static final String TYPE_NMTOKENS = "NMTOKENS";
    public static final String TYPE_NOTATION = "NOTATION";
    private static final String XmlLang = "xml:lang";
    static final Catalog messages = new Catalog();
    static final String strANY = "ANY";
    static final String strEMPTY = "EMPTY";
    private boolean doLexicalPE;
    private DTDEventListener dtdHandler;
    private InputEntity in;
    private Locale locale;
    private NameCache nameCache;
    private char[] nameTmp;
    private EntityResolver resolver;
    private StringBuffer strTmp;
    private char[] charTmp = new char[2];
    protected final Set<String> declaredElements = new HashSet();
    private SimpleHashtable params = new SimpleHashtable(7);
    Hashtable<String, Object> notations = new Hashtable<>(7);
    SimpleHashtable entities = new SimpleHashtable(17);
    private SimpleHashtable ids = new SimpleHashtable();

    public static final class Catalog extends MessageCatalog {
        public Catalog() {
            super(DTDParser.class);
        }
    }

    public static class NameCache {
        NameCacheEntry[] hashtable = new NameCacheEntry[541];

        public String lookup(char[] cArr, int i10) {
            return lookupEntry(cArr, i10).name;
        }

        public NameCacheEntry lookupEntry(char[] cArr, int i10) {
            int i11 = 0;
            for (int i12 = 0; i12 < i10; i12++) {
                i11 = (i11 * 31) + cArr[i12];
            }
            int i13 = Integer.MAX_VALUE & i11;
            NameCacheEntry[] nameCacheEntryArr = this.hashtable;
            int length = i13 % nameCacheEntryArr.length;
            for (NameCacheEntry nameCacheEntry = nameCacheEntryArr[length]; nameCacheEntry != null; nameCacheEntry = nameCacheEntry.next) {
                if (nameCacheEntry.matches(cArr, i10)) {
                    return nameCacheEntry;
                }
            }
            NameCacheEntry nameCacheEntry2 = new NameCacheEntry();
            char[] cArr2 = new char[i10];
            nameCacheEntry2.chars = cArr2;
            System.arraycopy(cArr, 0, cArr2, 0, i10);
            String str = new String(nameCacheEntry2.chars);
            nameCacheEntry2.name = str;
            nameCacheEntry2.name = str.intern();
            NameCacheEntry[] nameCacheEntryArr2 = this.hashtable;
            nameCacheEntry2.next = nameCacheEntryArr2[length];
            nameCacheEntryArr2[length] = nameCacheEntry2;
            return nameCacheEntry2;
        }
    }

    public static class NameCacheEntry {
        char[] chars;
        String name;
        NameCacheEntry next;

        public boolean matches(char[] cArr, int i10) {
            if (this.chars.length != i10) {
                return false;
            }
            for (int i11 = 0; i11 < i10; i11++) {
                if (cArr[i11] != this.chars[i11]) {
                    return false;
                }
            }
            return true;
        }
    }

    private void builtin(String str, String str2) {
        this.entities.put(str, new InternalEntity(str, str2.toCharArray()));
    }

    private void expandEntityInLiteral(String str, SimpleHashtable simpleHashtable, boolean z10) throws SAXException, IOException {
        Object obj = simpleHashtable.get(str);
        if (obj instanceof InternalEntity) {
            InternalEntity internalEntity = (InternalEntity) obj;
            pushReader(internalEntity.buf, str, !internalEntity.isPE);
        } else if (obj instanceof ExternalEntity) {
            if (!z10) {
                fatal("P-013", new Object[]{str});
            }
            pushReader((ExternalEntity) obj);
        } else if (obj == null) {
            fatal(simpleHashtable == this.params ? "V-022" : "P-014", new Object[]{str});
        }
    }

    private void externalParameterEntity(ExternalEntity externalEntity) throws SAXException, IOException {
        InputEntity inputEntity = this.in;
        maybeTextDecl();
        while (!inputEntity.isEOF()) {
            if (this.in.isEOF()) {
                this.in = this.in.pop();
            } else {
                this.doLexicalPE = false;
                if (!maybeWhitespace() && !maybePEReference()) {
                    this.doLexicalPE = true;
                    if (!maybeMarkupDecl() && !maybeConditionalSect()) {
                        break;
                    }
                }
            }
        }
        if (inputEntity.isEOF()) {
            return;
        }
        fatal("P-059", new Object[]{this.in.getName()});
    }

    private void fatal(String str) throws SAXException {
        fatal(str, null);
    }

    private void fatal(String str, Object[] objArr) throws SAXException {
        SAXParseException sAXParseException = new SAXParseException(messages.getMessage(this.locale, str, objArr), getPublicId(), getSystemId(), getLineNumber(), getColumnNumber());
        this.dtdHandler.fatalError(sAXParseException);
        throw sAXParseException;
    }

    private short getFrequency() throws SAXException, IOException {
        char cVar = getc();
        if (cVar == '?') {
            this.strTmp.append(cVar);
            return (short) 2;
        }
        if (cVar == '+') {
            this.strTmp.append(cVar);
            return (short) 1;
        }
        if (cVar == '*') {
            this.strTmp.append(cVar);
            return (short) 0;
        }
        ungetc();
        return (short) 3;
    }

    private String getMarkupDeclname(String str, boolean z10) throws SAXException, IOException {
        whitespace(str);
        String strMaybeGetName = maybeGetName();
        if (strMaybeGetName == null) {
            fatal("P-005", new Object[]{messages.getMessage(this.locale, str)});
        }
        return strMaybeGetName;
    }

    private void getMixed(String str, InputEntity inputEntity) throws SAXException, IOException {
        maybeWhitespace();
        if (peek(")*") || peek(")")) {
            if (this.in != inputEntity) {
                error("V-014", new Object[]{str});
            }
            this.strTmp.append(')');
            return;
        }
        ArrayList arrayList = new ArrayList();
        while (peek(aw.aI)) {
            this.strTmp.append('|');
            maybeWhitespace();
            this.doLexicalPE = true;
            String strMaybeGetName = maybeGetName();
            if (strMaybeGetName == null) {
                fatal("P-042", new Object[]{str, Integer.toHexString(getc())});
            }
            if (arrayList.contains(strMaybeGetName)) {
                error("V-015", new Object[]{strMaybeGetName});
            } else {
                arrayList.add(strMaybeGetName);
                this.dtdHandler.mixedElement(strMaybeGetName);
            }
            this.strTmp.append(strMaybeGetName);
            maybeWhitespace();
        }
        if (!peek(")*")) {
            fatal("P-043", new Object[]{str, new Character(getc())});
        }
        if (this.in != inputEntity) {
            error("V-014", new Object[]{str});
        }
        this.strTmp.append(')');
    }

    private short getMixedOrChildren(String str) throws SAXException, IOException {
        this.strTmp = new StringBuffer();
        nextChar('(', "F-028", str);
        InputEntity inputEntity = this.in;
        maybeWhitespace();
        this.strTmp.append('(');
        if (!peek("#PCDATA")) {
            this.dtdHandler.startContentModel(str, (short) 3);
            getcps(str, inputEntity);
            return (short) 3;
        }
        this.strTmp.append("#PCDATA");
        this.dtdHandler.startContentModel(str, (short) 2);
        getMixed(str, inputEntity);
        return (short) 2;
    }

    private String getNmtoken() throws SAXException, IOException {
        char cVar = getc();
        if (!XmlChars.isNameChar(cVar)) {
            fatal("P-006", new Object[]{new Character(cVar)});
        }
        return nameCharString(cVar).name;
    }

    private String getQuotedString(String str, String str2) throws SAXException, IOException {
        char cVar = this.in.getc();
        if (cVar != '\'' && cVar != '\"') {
            fatal("P-015", new Object[]{messages.getMessage(this.locale, str, new Object[]{str2})});
        }
        this.strTmp = new StringBuffer();
        while (true) {
            char cVar2 = this.in.getc();
            if (cVar2 == cVar) {
                return this.strTmp.toString();
            }
            this.strTmp.append(cVar2);
        }
    }

    private char getc() throws SAXException, IOException {
        if (!this.doLexicalPE) {
            return this.in.getc();
        }
        while (this.in.isEOF()) {
            if (this.in.isInternal() || (this.doLexicalPE && !this.in.isDocument())) {
                this.in = this.in.pop();
            } else {
                fatal("P-064", new Object[]{this.in.getName()});
            }
        }
        char cVar = this.in.getc();
        if (cVar != '%' || !this.doLexicalPE) {
            return cVar;
        }
        String strMaybeGetName = maybeGetName();
        if (strMaybeGetName == null) {
            fatal("P-011");
        }
        nextChar(';', "F-021", strMaybeGetName);
        Object obj = this.params.get(strMaybeGetName);
        pushReader(" ".toCharArray(), null, false);
        if (obj instanceof InternalEntity) {
            pushReader(((InternalEntity) obj).buf, strMaybeGetName, false);
        } else if (obj instanceof ExternalEntity) {
            pushReader((ExternalEntity) obj);
        } else {
            if (obj != null) {
                throw new InternalError();
            }
            fatal("V-022");
        }
        pushReader(" ".toCharArray(), null, false);
        return this.in.getc();
    }

    private void getcps(String str, InputEntity inputEntity) throws SAXException, IOException {
        String str2;
        this.dtdHandler.startModelGroup();
        char cVar = 0;
        boolean z10 = false;
        do {
            String strMaybeGetName = maybeGetName();
            if (strMaybeGetName != null) {
                this.strTmp.append(strMaybeGetName);
                this.dtdHandler.childElement(strMaybeGetName, getFrequency());
            } else if (peek("(")) {
                InputEntity inputEntity2 = this.in;
                this.strTmp.append('(');
                maybeWhitespace();
                getcps(str, inputEntity2);
            } else {
                if (cVar == 0) {
                    str2 = "P-039";
                } else {
                    str2 = cVar == ',' ? "P-037" : "P-038";
                }
                fatal(str2, new Object[]{new Character(getc())});
            }
            maybeWhitespace();
            if (z10) {
                char cVar2 = getc();
                if (cVar2 == cVar) {
                    this.strTmp.append(cVar);
                    maybeWhitespace();
                    reportConnector(cVar);
                } else if (cVar2 == ')') {
                    ungetc();
                } else {
                    fatal(cVar == 0 ? "P-041" : "P-040", new Object[]{new Character(cVar2), new Character(cVar)});
                    maybeWhitespace();
                }
            } else {
                cVar = getc();
                if (cVar == ',' || cVar == '|') {
                    reportConnector(cVar);
                    this.strTmp.append(cVar);
                    z10 = true;
                    maybeWhitespace();
                } else {
                    ungetc();
                }
            }
        } while (!peek(")"));
        if (this.in != inputEntity) {
            error("V-014", new Object[]{str});
        }
        this.strTmp.append(')');
        this.dtdHandler.endModelGroup(getFrequency());
    }

    private void init() {
        this.in = null;
        this.strTmp = new StringBuffer();
        this.nameTmp = new char[20];
        this.nameCache = new NameCache();
        this.doLexicalPE = false;
        this.entities.clear();
        this.notations.clear();
        this.params.clear();
        this.declaredElements.clear();
        builtin("amp", "&#38;");
        builtin("lt", "&#60;");
        builtin("gt", ">");
        builtin("quot", "\"");
        builtin("apos", "'");
        if (this.locale == null) {
            this.locale = Locale.getDefault();
        }
        if (this.resolver == null) {
            this.resolver = new Resolver();
        }
        if (this.dtdHandler == null) {
            this.dtdHandler = new DTDHandlerBase();
        }
    }

    private boolean isXmlLang(String str) {
        char cCharAt;
        int i10 = 2;
        if (str.length() < 2) {
            return false;
        }
        char cCharAt2 = str.charAt(1);
        if (cCharAt2 != '-') {
            if (((cCharAt2 >= 'a' && cCharAt2 <= 'z') || (cCharAt2 >= 'A' && cCharAt2 <= 'Z')) && (((cCharAt = str.charAt(0)) >= 'a' && cCharAt <= 'z') || (cCharAt >= 'A' && cCharAt <= 'Z'))) {
            }
        }
        char cCharAt3 = str.charAt(0);
        if (cCharAt3 != 'i' && cCharAt3 != 'I' && cCharAt3 != 'x' && cCharAt3 != 'X') {
            return false;
        }
        cCharAt = cCharAt3;
        i10 = 1;
        while (i10 < str.length() && (cCharAt = str.charAt(i10)) == '-') {
            while (true) {
                i10++;
                if (i10 >= str.length()) {
                    break;
                }
                cCharAt = str.charAt(i10);
                if (cCharAt < 'a' || cCharAt > 'z') {
                    if (cCharAt < 'A' || cCharAt > 'Z') {
                        break;
                    }
                }
            }
        }
        return str.length() == i10 && cCharAt != '-';
    }

    /* JADX WARN: Code duplicated, block: B:69:0x0147  */
    /* JADX WARN: Code duplicated, block: B:70:0x014b  */
    /* JADX WARN: Code duplicated, block: B:72:0x0153 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:73:0x0155  */
    /* JADX WARN: Code duplicated, block: B:76:0x0168  */
    /* JADX WARN: Code duplicated, block: B:78:0x016e  */
    /* JADX WARN: Code duplicated, block: B:79:0x0175  */
    /* JADX WARN: Code duplicated, block: B:81:0x017d A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:82:0x017f  */
    /* JADX WARN: Code duplicated, block: B:85:0x018d  */
    /* JADX WARN: Code duplicated, block: B:87:0x0193  */
    /* JADX WARN: Code duplicated, block: B:88:0x019a  */
    /* JADX WARN: Code duplicated, block: B:96:0x01b7  */
    private boolean maybeAttlistDecl() throws SAXException, IOException {
        String str;
        Vector vector;
        String string;
        short s10;
        InputEntity inputEntityPeekDeclaration = peekDeclaration("!ATTLIST");
        if (inputEntityPeekDeclaration == null) {
            return false;
        }
        String markupDeclname = getMarkupDeclname("F-016", true);
        while (true) {
            if (peek(">")) {
                break;
            }
            maybeWhitespace();
            if (getc() == '%') {
                String strMaybeGetName = maybeGetName();
                if (strMaybeGetName != null) {
                    nextChar(';', "F-021", strMaybeGetName);
                    whitespace("F-021");
                } else {
                    fatal("P-011");
                }
            }
            ungetc();
            String strMaybeGetName2 = maybeGetName();
            if (strMaybeGetName2 == null) {
                fatal("P-044", new Object[]{new Character(getc())});
            }
            whitespace("F-001");
            if (peek("CDATA")) {
                str = "CDATA";
            } else {
                str = TYPE_IDREFS;
                if (!peek(TYPE_IDREFS)) {
                    str = TYPE_IDREF;
                    if (!peek(TYPE_IDREF)) {
                        if (peek(TYPE_ID)) {
                            vector = null;
                            str = TYPE_ID;
                        } else {
                            str = TYPE_ENTITY;
                            if (!peek(TYPE_ENTITY)) {
                                str = TYPE_ENTITIES;
                                if (!peek(TYPE_ENTITIES)) {
                                    str = TYPE_NMTOKENS;
                                    if (!peek(TYPE_NMTOKENS)) {
                                        str = TYPE_NMTOKEN;
                                        if (!peek(TYPE_NMTOKEN)) {
                                            str = TYPE_NOTATION;
                                            if (peek(TYPE_NOTATION)) {
                                                whitespace("F-002");
                                                nextChar('(', "F-029", null);
                                                maybeWhitespace();
                                                vector = new Vector();
                                                do {
                                                    String strMaybeGetName3 = maybeGetName();
                                                    if (strMaybeGetName3 == null) {
                                                        fatal("P-068");
                                                    }
                                                    if (this.notations.get(strMaybeGetName3) == null) {
                                                        this.notations.put(strMaybeGetName3, strMaybeGetName3);
                                                    }
                                                    vector.addElement(strMaybeGetName3);
                                                    maybeWhitespace();
                                                    if (peek(aw.aI)) {
                                                        maybeWhitespace();
                                                    }
                                                } while (!peek(")"));
                                            } else if (peek("(")) {
                                                maybeWhitespace();
                                                vector = new Vector();
                                                do {
                                                    vector.addElement(getNmtoken());
                                                    maybeWhitespace();
                                                    if (peek(aw.aI)) {
                                                        maybeWhitespace();
                                                    }
                                                } while (!peek(")"));
                                                str = TYPE_ENUMERATION;
                                            } else {
                                                fatal("P-045", new Object[]{strMaybeGetName2, new Character(getc())});
                                                str = null;
                                                vector = null;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                whitespace("F-003");
                if (peek("#REQUIRED")) {
                    string = null;
                    s10 = 3;
                } else if (peek("#FIXED")) {
                    if (str == TYPE_ID) {
                        error("V-017", new Object[]{strMaybeGetName2});
                    }
                    whitespace("F-004");
                    parseLiteral(false);
                    if (str == "CDATA") {
                        string = normalize(false);
                    } else {
                        string = this.strTmp.toString();
                    }
                    s10 = 2;
                } else if (peek("#IMPLIED")) {
                    string = null;
                    s10 = 0;
                } else {
                    if (str == TYPE_ID) {
                        error("V-018", new Object[]{strMaybeGetName2});
                    }
                    parseLiteral(false);
                    if (str == "CDATA") {
                        string = normalize(false);
                    } else {
                        string = this.strTmp.toString();
                    }
                    s10 = 1;
                }
                if (XmlLang.equals(strMaybeGetName2) && string != null && !isXmlLang(string)) {
                    error("P-033", new Object[]{string});
                }
                this.dtdHandler.attributeDecl(markupDeclname, strMaybeGetName2, str, vector != null ? (String[]) vector.toArray(new String[0]) : null, s10, string);
                maybeWhitespace();
            }
            vector = null;
            whitespace("F-003");
            if (peek("#REQUIRED")) {
                string = null;
                s10 = 3;
            } else if (peek("#FIXED")) {
                if (str == TYPE_ID) {
                    error("V-017", new Object[]{strMaybeGetName2});
                }
                whitespace("F-004");
                parseLiteral(false);
                if (str == "CDATA") {
                    string = normalize(false);
                } else {
                    string = this.strTmp.toString();
                }
                s10 = 2;
            } else if (peek("#IMPLIED")) {
                if (str == TYPE_ID) {
                    error("V-018", new Object[]{strMaybeGetName2});
                }
                parseLiteral(false);
                if (str == "CDATA") {
                    string = normalize(false);
                } else {
                    string = this.strTmp.toString();
                }
                s10 = 1;
            } else {
                string = null;
                s10 = 0;
            }
            if (XmlLang.equals(strMaybeGetName2)) {
                error("P-033", new Object[]{string});
            }
            this.dtdHandler.attributeDecl(markupDeclname, strMaybeGetName2, str, vector != null ? (String[]) vector.toArray(new String[0]) : null, s10, string);
            maybeWhitespace();
        }
        if (inputEntityPeekDeclaration != this.in) {
            error("V-013", null);
        }
        return true;
    }

    private boolean maybeComment(boolean z10) throws SAXException, IOException {
        if (!this.in.peek(z10 ? "!--" : "<!--", null)) {
            return false;
        }
        boolean z11 = this.doLexicalPE;
        this.doLexicalPE = false;
        while (true) {
            try {
                if (getc() != '-') {
                    continue;
                } else {
                    if (getc() == '-') {
                        nextChar('>', "F-022", null);
                        this.doLexicalPE = z11;
                        return true;
                    }
                    ungetc();
                }
            } catch (EndOfInputException unused) {
                if (this.in.isInternal()) {
                    error("V-021", null);
                }
                fatal("P-017");
            }
        }
    }

    private boolean maybeConditionalSect() throws SAXException, IOException {
        InputEntity inputEntity;
        if (!peek("<![")) {
            return false;
        }
        InputEntity inputEntity2 = this.in;
        maybeWhitespace();
        String strMaybeGetName = maybeGetName();
        if (strMaybeGetName == null) {
            fatal("P-046");
        }
        maybeWhitespace();
        nextChar('[', "F-030", null);
        if ("INCLUDE".equals(strMaybeGetName)) {
            while (true) {
                if (!this.in.isEOF() || (inputEntity = this.in) == inputEntity2) {
                    if (this.in.isEOF()) {
                        error("V-020", null);
                    }
                    if (peek("]]>")) {
                        break;
                    }
                    this.doLexicalPE = false;
                    if (!maybeWhitespace() && !maybePEReference()) {
                        this.doLexicalPE = true;
                        if (!maybeMarkupDecl() && !maybeConditionalSect()) {
                            fatal("P-047");
                        }
                    }
                } else {
                    this.in = inputEntity.pop();
                }
            }
        } else if ("IGNORE".equals(strMaybeGetName)) {
            this.doLexicalPE = false;
            int i10 = 1;
            while (i10 > 0) {
                char cVar = getc();
                if (cVar == '<') {
                    if (peek("![")) {
                        i10++;
                    }
                } else if (cVar == ']' && peek("]>")) {
                    i10--;
                }
            }
        } else {
            fatal("P-048", new Object[]{strMaybeGetName});
        }
        return true;
    }

    private boolean maybeElementDecl() throws SAXException, IOException {
        short mixedOrChildren;
        InputEntity inputEntityPeekDeclaration = peekDeclaration("!ELEMENT");
        if (inputEntityPeekDeclaration == null) {
            return false;
        }
        String markupDeclname = getMarkupDeclname("F-015", true);
        if (this.declaredElements.contains(markupDeclname)) {
            error("V-012", new Object[]{markupDeclname});
        } else {
            this.declaredElements.add(markupDeclname);
        }
        whitespace("F-000");
        if (peek(strEMPTY)) {
            this.dtdHandler.startContentModel(markupDeclname, (short) 0);
            mixedOrChildren = 0;
        } else if (peek(strANY)) {
            this.dtdHandler.startContentModel(markupDeclname, (short) 1);
            mixedOrChildren = 1;
        } else {
            mixedOrChildren = getMixedOrChildren(markupDeclname);
        }
        this.dtdHandler.endContentModel(markupDeclname, mixedOrChildren);
        maybeWhitespace();
        char cVar = getc();
        if (cVar != '>') {
            fatal("P-036", new Object[]{markupDeclname, new Character(cVar)});
        }
        if (inputEntityPeekDeclaration != this.in) {
            error("V-013", null);
        }
        return true;
    }

    private boolean maybeEntityDecl() throws SAXException, IOException {
        SimpleHashtable simpleHashtable;
        InputEntity inputEntityPeekDeclaration = peekDeclaration("!ENTITY");
        if (inputEntityPeekDeclaration == null) {
            return false;
        }
        this.doLexicalPE = false;
        whitespace("F-005");
        if (this.in.peekc('%')) {
            whitespace("F-006");
            simpleHashtable = this.params;
        } else {
            simpleHashtable = this.entities;
        }
        ungetc();
        this.doLexicalPE = true;
        String markupDeclname = getMarkupDeclname("F-017", false);
        whitespace("F-007");
        ExternalEntity externalEntityMaybeExternalID = maybeExternalID();
        boolean z10 = simpleHashtable.get(markupDeclname) == null;
        if (!z10 && simpleHashtable == this.entities) {
            warning("P-054", new Object[]{markupDeclname});
        }
        if (externalEntityMaybeExternalID == null) {
            this.doLexicalPE = false;
            parseLiteral(true);
            this.doLexicalPE = true;
            if (z10) {
                int length = this.strTmp.length();
                char[] cArr = new char[length];
                if (length != 0) {
                    this.strTmp.getChars(0, length, cArr, 0);
                }
                InternalEntity internalEntity = new InternalEntity(markupDeclname, cArr);
                internalEntity.isPE = simpleHashtable == this.params;
                internalEntity.isFromInternalSubset = false;
                simpleHashtable.put(markupDeclname, internalEntity);
                if (simpleHashtable == this.entities) {
                    this.dtdHandler.internalGeneralEntityDecl(markupDeclname, new String(cArr));
                }
            }
        } else {
            if (simpleHashtable == this.entities && maybeWhitespace() && peek("NDATA")) {
                String markupDeclname2 = getMarkupDeclname("F-018", false);
                externalEntityMaybeExternalID.notation = markupDeclname2;
                if (this.notations.get(markupDeclname2) == null) {
                    this.notations.put(externalEntityMaybeExternalID.notation, Boolean.TRUE);
                }
            }
            externalEntityMaybeExternalID.name = markupDeclname;
            externalEntityMaybeExternalID.isPE = simpleHashtable == this.params;
            externalEntityMaybeExternalID.isFromInternalSubset = false;
            if (z10) {
                simpleHashtable.put(markupDeclname, externalEntityMaybeExternalID);
                String str = externalEntityMaybeExternalID.notation;
                if (str != null) {
                    this.dtdHandler.unparsedEntityDecl(markupDeclname, externalEntityMaybeExternalID.publicId, externalEntityMaybeExternalID.systemId, str);
                } else if (simpleHashtable == this.entities) {
                    this.dtdHandler.externalGeneralEntityDecl(markupDeclname, externalEntityMaybeExternalID.publicId, externalEntityMaybeExternalID.systemId);
                }
            }
        }
        maybeWhitespace();
        nextChar('>', "F-031", markupDeclname);
        if (inputEntityPeekDeclaration != this.in) {
            error("V-013", null);
        }
        return true;
    }

    private ExternalEntity maybeExternalID() throws SAXException, IOException {
        String publicId;
        if (peek("PUBLIC")) {
            whitespace("F-009");
            publicId = parsePublicId();
        } else {
            if (!peek("SYSTEM")) {
                return null;
            }
            publicId = null;
        }
        ExternalEntity externalEntity = new ExternalEntity(this.in);
        externalEntity.publicId = publicId;
        whitespace("F-008");
        externalEntity.systemId = parseSystemId();
        return externalEntity;
    }

    private String maybeGetName() throws SAXException, IOException {
        NameCacheEntry nameCacheEntryMaybeGetNameCacheEntry = maybeGetNameCacheEntry();
        if (nameCacheEntryMaybeGetNameCacheEntry == null) {
            return null;
        }
        return nameCacheEntryMaybeGetNameCacheEntry.name;
    }

    private NameCacheEntry maybeGetNameCacheEntry() throws SAXException, IOException {
        char cVar = getc();
        if (XmlChars.isLetter(cVar) || cVar == ':' || cVar == '_') {
            return nameCharString(cVar);
        }
        ungetc();
        return null;
    }

    private boolean maybeMarkupDecl() throws SAXException, IOException {
        return maybeElementDecl() || maybeAttlistDecl() || maybeEntityDecl() || maybeNotationDecl() || maybePI(false) || maybeComment(false);
    }

    private boolean maybeNotationDecl() throws SAXException, IOException {
        InputEntity inputEntityPeekDeclaration = peekDeclaration("!NOTATION");
        if (inputEntityPeekDeclaration == null) {
            return false;
        }
        String markupDeclname = getMarkupDeclname("F-019", false);
        ExternalEntity externalEntity = new ExternalEntity(this.in);
        whitespace("F-011");
        if (peek("PUBLIC")) {
            whitespace("F-009");
            externalEntity.publicId = parsePublicId();
            if (maybeWhitespace()) {
                if (peek(">")) {
                    ungetc();
                } else {
                    externalEntity.systemId = parseSystemId();
                }
            }
        } else if (peek("SYSTEM")) {
            whitespace("F-008");
            externalEntity.systemId = parseSystemId();
        } else {
            fatal("P-062");
        }
        maybeWhitespace();
        nextChar('>', "F-032", markupDeclname);
        if (inputEntityPeekDeclaration != this.in) {
            error("V-013", null);
        }
        String str = externalEntity.systemId;
        if (str != null && str.indexOf(35) != -1) {
            error("P-056", new Object[]{externalEntity.systemId});
        }
        Object obj = this.notations.get(markupDeclname);
        if (obj == null || !(obj instanceof ExternalEntity)) {
            this.notations.put(markupDeclname, externalEntity);
            this.dtdHandler.notationDecl(markupDeclname, externalEntity.publicId, externalEntity.systemId);
        } else {
            warning("P-063", new Object[]{markupDeclname});
        }
        return true;
    }

    private boolean maybePEReference() throws SAXException, IOException {
        if (!this.in.peekc('%')) {
            return false;
        }
        String strMaybeGetName = maybeGetName();
        if (strMaybeGetName == null) {
            fatal("P-011");
        }
        nextChar(';', "F-021", strMaybeGetName);
        Object obj = this.params.get(strMaybeGetName);
        if (obj instanceof InternalEntity) {
            pushReader(((InternalEntity) obj).buf, strMaybeGetName, false);
        } else if (obj instanceof ExternalEntity) {
            ExternalEntity externalEntity = (ExternalEntity) obj;
            pushReader(externalEntity);
            externalParameterEntity(externalEntity);
        } else if (obj == null) {
            error("V-022", new Object[]{strMaybeGetName});
        }
        return true;
    }

    private boolean maybePI(boolean z10) throws SAXException, IOException {
        boolean z11 = this.doLexicalPE;
        if (!this.in.peek(z10 ? aw.f3do : "<?", null)) {
            return false;
        }
        this.doLexicalPE = false;
        String strMaybeGetName = maybeGetName();
        if (strMaybeGetName == null) {
            fatal("P-018");
        }
        if ("xml".equals(strMaybeGetName)) {
            fatal("P-019");
        }
        if ("xml".equalsIgnoreCase(strMaybeGetName)) {
            fatal("P-020", new Object[]{strMaybeGetName});
        }
        if (maybeWhitespace()) {
            this.strTmp = new StringBuffer();
            while (true) {
                try {
                    char cVar = this.in.getc();
                    if (cVar == '?' && this.in.peekc('>')) {
                        break;
                    }
                    this.strTmp.append(cVar);
                } catch (EndOfInputException unused) {
                    fatal("P-021");
                }
            }
            this.dtdHandler.processingInstruction(strMaybeGetName, this.strTmp.toString());
        } else {
            if (!this.in.peek("?>", null)) {
                fatal("P-022");
            }
            this.dtdHandler.processingInstruction(strMaybeGetName, "");
        }
        this.doLexicalPE = z11;
        return true;
    }

    private String maybeReadAttribute(String str, boolean z10) throws SAXException, IOException {
        if (!maybeWhitespace()) {
            if (!z10) {
                return null;
            }
            fatal("P-024", new Object[]{str});
        }
        if (!peek(str)) {
            if (!z10) {
                ungetc();
                return null;
            }
            fatal("P-024", new Object[]{str});
        }
        maybeWhitespace();
        nextChar('=', "F-023", null);
        maybeWhitespace();
        return getQuotedString("F-035", str);
    }

    private void maybeTextDecl() throws SAXException, IOException {
        if (peek("<?xml")) {
            readVersion(false, "1.0");
            readEncoding(true);
            maybeWhitespace();
            if (peek("?>")) {
                return;
            }
            fatal("P-057");
        }
    }

    private boolean maybeWhitespace() throws SAXException, IOException {
        if (!this.doLexicalPE) {
            return this.in.maybeWhitespace();
        }
        char cVar = getc();
        boolean z10 = false;
        while (true) {
            if (cVar != ' ' && cVar != '\t' && cVar != '\n' && cVar != '\r') {
                ungetc();
                return z10;
            }
            z10 = true;
            if (this.in.isEOF() && !this.in.isInternal()) {
                return true;
            }
            cVar = getc();
        }
    }

    private NameCacheEntry nameCharString(char c10) throws SAXException, IOException {
        this.nameTmp[0] = c10;
        int i10 = 1;
        while (true) {
            char nameChar = this.in.getNameChar();
            if (nameChar == 0) {
                return this.nameCache.lookupEntry(this.nameTmp, i10);
            }
            char[] cArr = this.nameTmp;
            if (i10 >= cArr.length) {
                char[] cArr2 = new char[cArr.length + 10];
                System.arraycopy(cArr, 0, cArr2, 0, cArr.length);
                this.nameTmp = cArr2;
            }
            this.nameTmp[i10] = nameChar;
            i10++;
        }
    }

    private void nextChar(char c10, String str, String str2) throws SAXException, IOException {
        while (this.in.isEOF() && !this.in.isDocument()) {
            this.in = this.in.pop();
        }
        if (this.in.peekc(c10)) {
            return;
        }
        fatal("P-008", new Object[]{new Character(c10), messages.getMessage(this.locale, str), str2 == null ? "" : c.d('\"', "\"", str2)});
    }

    private String normalize(boolean z10) {
        boolean z11;
        String string = this.strTmp.toString();
        String strTrim = string.trim();
        int i10 = 0;
        if (string != strTrim) {
            string = strTrim;
            z11 = true;
        } else {
            z11 = false;
        }
        this.strTmp = new StringBuffer();
        while (i10 < string.length()) {
            char cCharAt = string.charAt(i10);
            if (XmlChars.isSpace(cCharAt)) {
                this.strTmp.append(' ');
                while (true) {
                    int i11 = i10 + 1;
                    if (i11 >= string.length() || !XmlChars.isSpace(string.charAt(i11))) {
                        break;
                    }
                    i10 = i11;
                    z11 = true;
                }
            } else {
                this.strTmp.append(cCharAt);
            }
            i10++;
        }
        return z11 ? this.strTmp.toString() : string;
    }

    private int parseCharNumber() throws SAXException, IOException {
        int i10;
        int i11;
        int i12 = 0;
        if (getc() != 'x') {
            ungetc();
            while (true) {
                char cVar = getc();
                if (cVar >= '0' && cVar <= '9') {
                    i12 = (i12 * 10) + (cVar - '0');
                } else {
                    if (cVar == ';') {
                        return i12;
                    }
                    fatal("P-049");
                }
            }
        } else {
            while (true) {
                char cVar2 = getc();
                if (cVar2 >= '0' && cVar2 <= '9') {
                    i10 = i12 << 4;
                    i11 = cVar2 - '0';
                } else if (cVar2 >= 'a' && cVar2 <= 'f') {
                    i10 = i12 << 4;
                    i11 = cVar2 - 'W';
                } else if (cVar2 >= 'A' && cVar2 <= 'F') {
                    i10 = i12 << 4;
                    i11 = cVar2 - '7';
                } else {
                    if (cVar2 == ';') {
                        return i12;
                    }
                    fatal("P-050");
                }
                i12 = i11 + i10;
            }
        }
    }

    private void parseInternal(InputSource inputSource) throws SAXException, IOException {
        InputEntity inputEntity;
        InputEntity inputEntityPop;
        if (inputSource == null) {
            fatal("P-000");
        }
        try {
            try {
                InputEntity inputEntity2 = InputEntity.getInputEntity(this.dtdHandler, this.locale);
                this.in = inputEntity2;
                inputEntity2.init(inputSource, (String) null, (InputEntity) null, false);
                this.dtdHandler.startDTD(this.in);
                externalParameterEntity(new ExternalEntity(this.in));
                if (!this.in.isEOF()) {
                    fatal("P-001", new Object[]{Integer.toHexString(getc())});
                }
                afterRoot();
                this.dtdHandler.endDTD();
                this.strTmp = null;
                this.nameTmp = null;
                this.nameCache = null;
                inputEntity = this.in;
                if (inputEntity != null) {
                    inputEntity.close();
                    this.in = null;
                }
            } catch (EndOfInputException unused) {
                if (this.in.isDocument()) {
                    fatal("P-003", null);
                } else {
                    String name = this.in.getName();
                    do {
                        inputEntityPop = this.in.pop();
                        this.in = inputEntityPop;
                    } while (inputEntityPop.isInternal());
                    fatal("P-002", new Object[]{name});
                }
                this.strTmp = null;
                this.nameTmp = null;
                this.nameCache = null;
                inputEntity = this.in;
                if (inputEntity != null) {
                }
            } catch (RuntimeException e10) {
                System.err.print("Internal DTD parser error: ");
                e10.printStackTrace();
                throw new SAXParseException(e10.getMessage() != null ? e10.getMessage() : e10.getClass().getName(), getPublicId(), getSystemId(), getLineNumber(), getColumnNumber());
            }
            this.params.clear();
            this.entities.clear();
            this.notations.clear();
            this.declaredElements.clear();
            this.ids.clear();
        } catch (Throwable th2) {
            this.strTmp = null;
            this.nameTmp = null;
            this.nameCache = null;
            InputEntity inputEntity3 = this.in;
            if (inputEntity3 != null) {
                inputEntity3.close();
                this.in = null;
            }
            this.params.clear();
            this.entities.clear();
            this.notations.clear();
            this.declaredElements.clear();
            this.ids.clear();
            throw th2;
        }
    }

    private void parseLiteral(boolean z10) throws SAXException, IOException {
        char cVar = getc();
        InputEntity inputEntity = this.in;
        if (cVar != '\'' && cVar != '\"') {
            fatal("P-007");
        }
        this.strTmp = new StringBuffer();
        while (true) {
            InputEntity inputEntity2 = this.in;
            if (inputEntity2 == inputEntity || !inputEntity2.isEOF()) {
                char cVar2 = getc();
                if (cVar2 == cVar && this.in == inputEntity) {
                    return;
                }
                if (cVar2 == '&') {
                    String strMaybeGetName = maybeGetName();
                    if (strMaybeGetName != null) {
                        nextChar(';', "F-020", strMaybeGetName);
                        if (z10) {
                            this.strTmp.append('&');
                            this.strTmp.append(strMaybeGetName);
                            this.strTmp.append(';');
                        } else {
                            expandEntityInLiteral(strMaybeGetName, this.entities, z10);
                        }
                    } else if (getc() == '#') {
                        int charNumber = parseCharNumber();
                        if (charNumber > 65535) {
                            int iSurrogatesToCharTmp = surrogatesToCharTmp(charNumber);
                            this.strTmp.append(this.charTmp[0]);
                            if (iSurrogatesToCharTmp == 2) {
                                this.strTmp.append(this.charTmp[1]);
                            }
                        } else {
                            this.strTmp.append((char) charNumber);
                        }
                    } else {
                        fatal("P-009");
                    }
                } else {
                    if (cVar2 == '%' && z10) {
                        String strMaybeGetName2 = maybeGetName();
                        if (strMaybeGetName2 != null) {
                            nextChar(';', "F-021", strMaybeGetName2);
                            expandEntityInLiteral(strMaybeGetName2, this.params, z10);
                        } else {
                            fatal("P-011");
                        }
                    }
                    if (!z10) {
                        if (cVar2 == ' ' || cVar2 == '\t' || cVar2 == '\n' || cVar2 == '\r') {
                            this.strTmp.append(' ');
                        } else if (cVar2 == '<') {
                            fatal("P-012");
                        }
                    }
                    this.strTmp.append(cVar2);
                }
            } else {
                this.in = this.in.pop();
            }
        }
    }

    private String parsePublicId() throws SAXException, IOException {
        String quotedString = getQuotedString("F-033", null);
        for (int i10 = 0; i10 < quotedString.length(); i10++) {
            char cCharAt = quotedString.charAt(i10);
            if (" \r\n-'()+,./:=?;!*#@$_%0123456789".indexOf(cCharAt) == -1 && ((cCharAt < 'A' || cCharAt > 'Z') && (cCharAt < 'a' || cCharAt > 'z'))) {
                fatal("P-016", new Object[]{new Character(cCharAt)});
            }
        }
        StringBuffer stringBuffer = new StringBuffer();
        this.strTmp = stringBuffer;
        stringBuffer.append(quotedString);
        return normalize(false);
    }

    private String parseSystemId() throws SAXException, IOException {
        String quotedString = getQuotedString("F-034", null);
        int iIndexOf = quotedString.indexOf(58);
        if (iIndexOf == -1 || quotedString.indexOf(47) < iIndexOf) {
            String systemId = this.in.getSystemId();
            if (systemId == null) {
                fatal("P-055", new Object[]{quotedString});
            }
            if (quotedString.length() == 0) {
                quotedString = ".";
            }
            String strSubstring = systemId.substring(0, systemId.lastIndexOf(47) + 1);
            if (quotedString.charAt(0) == '/') {
                throw new InternalError();
            }
            quotedString = a.d(strSubstring, quotedString);
        }
        if (quotedString.indexOf(35) != -1) {
            error("P-056", new Object[]{quotedString});
        }
        return quotedString;
    }

    private boolean peek(String str) throws SAXException, IOException {
        return this.in.peek(str, null);
    }

    private InputEntity peekDeclaration(String str) throws SAXException, IOException {
        if (!this.in.peekc('<')) {
            return null;
        }
        InputEntity inputEntity = this.in;
        if (inputEntity.peek(str, null)) {
            return inputEntity;
        }
        this.in.ungetc();
        return null;
    }

    private void pushReader(char[] cArr, String str, boolean z10) throws SAXException {
        InputEntity inputEntity = InputEntity.getInputEntity(this.dtdHandler, this.locale);
        inputEntity.init(cArr, str, this.in, !z10);
        this.in = inputEntity;
    }

    private boolean pushReader(ExternalEntity externalEntity) throws SAXException, IOException {
        InputEntity inputEntity = InputEntity.getInputEntity(this.dtdHandler, this.locale);
        try {
            inputEntity.init(externalEntity.getInputSource(this.resolver), externalEntity.name, this.in, externalEntity.isPE);
            this.in = inputEntity;
            return true;
        } catch (IOException e10) {
            String strC = "unable to open the external entity from :" + externalEntity.systemId;
            if (externalEntity.publicId != null) {
                strC = a0.a.c(t.f(strC, " (public id:"), externalEntity.publicId, ")");
            }
            this.dtdHandler.fatalError(new SAXParseException(strC, getPublicId(), getSystemId(), getLineNumber(), getColumnNumber(), e10));
            throw e10;
        }
    }

    private void readEncoding(boolean z10) throws SAXException, IOException {
        String strMaybeReadAttribute = maybeReadAttribute(XmlConsts.XML_DECL_KW_ENCODING, z10);
        if (strMaybeReadAttribute == null) {
            return;
        }
        for (int i10 = 0; i10 < strMaybeReadAttribute.length(); i10++) {
            char cCharAt = strMaybeReadAttribute.charAt(i10);
            if ((cCharAt < 'A' || cCharAt > 'Z') && ((cCharAt < 'a' || cCharAt > 'z') && (i10 == 0 || ((cCharAt < '0' || cCharAt > '9') && cCharAt != '-' && cCharAt != '_' && cCharAt != '.')))) {
                fatal("P-060", new Object[]{new Character(cCharAt)});
            }
        }
        String encoding = this.in.getEncoding();
        if (encoding == null || strMaybeReadAttribute.equalsIgnoreCase(encoding)) {
            return;
        }
        warning("P-061", new Object[]{strMaybeReadAttribute, encoding});
    }

    private void readVersion(boolean z10, String str) throws SAXException, IOException {
        String strMaybeReadAttribute = maybeReadAttribute("version", z10);
        if (z10 && strMaybeReadAttribute == null) {
            fatal("P-025", new Object[]{str});
        }
        if (strMaybeReadAttribute != null) {
            int length = strMaybeReadAttribute.length();
            for (int i10 = 0; i10 < length; i10++) {
                char cCharAt = strMaybeReadAttribute.charAt(i10);
                if ((cCharAt < '0' || cCharAt > '9') && cCharAt != '_' && cCharAt != '.' && ((cCharAt < 'a' || cCharAt > 'z') && ((cCharAt < 'A' || cCharAt > 'Z') && cCharAt != ':' && cCharAt != '-'))) {
                    fatal("P-026", new Object[]{strMaybeReadAttribute});
                }
            }
        }
        if (strMaybeReadAttribute == null || strMaybeReadAttribute.equals(str)) {
            return;
        }
        error("P-027", new Object[]{str, strMaybeReadAttribute});
    }

    private void reportConnector(char c10) throws SAXException {
        if (c10 == ',') {
            this.dtdHandler.connector((short) 1);
        } else {
            if (c10 != '|') {
                throw new Error();
            }
            this.dtdHandler.connector((short) 0);
        }
    }

    private int surrogatesToCharTmp(int i10) throws SAXException {
        if (i10 <= 65535) {
            if (XmlChars.isChar(i10)) {
                this.charTmp[0] = (char) i10;
                return 1;
            }
        } else if (i10 <= 1114111) {
            int i11 = i10 - 65536;
            char[] cArr = this.charTmp;
            cArr[0] = (char) (((i11 >> 10) & 1023) | InvalidCharHandler.FailingHandler.SURR1_FIRST);
            cArr[1] = (char) ((i11 & 1023) | 56320);
            return 2;
        }
        fatal("P-051", new Object[]{Integer.toHexString(i10)});
        return -1;
    }

    private void ungetc() {
        this.in.ungetc();
    }

    private void warning(String str, Object[] objArr) throws SAXException {
        this.dtdHandler.warning(new SAXParseException(messages.getMessage(this.locale, str, objArr), getPublicId(), getSystemId(), getLineNumber(), getColumnNumber()));
    }

    private void whitespace(String str) throws SAXException, IOException {
        if (maybeWhitespace()) {
            return;
        }
        fatal("P-004", new Object[]{messages.getMessage(this.locale, str)});
    }

    public void afterRoot() throws SAXException {
        Enumeration<Object> enumerationKeys = this.ids.keys();
        while (enumerationKeys.hasMoreElements()) {
            String str = (String) enumerationKeys.nextElement();
            if (Boolean.FALSE == ((Boolean) this.ids.get(str))) {
                error("V-024", new Object[]{str});
            }
        }
    }

    public Locale chooseLocale(String[] strArr) throws SAXException {
        Locale localeChooseLocale = messages.chooseLocale(strArr);
        if (localeChooseLocale != null) {
            setLocale(localeChooseLocale);
        }
        return localeChooseLocale;
    }

    public void error(String str, Object[] objArr) throws SAXException {
        this.dtdHandler.error(new SAXParseException(messages.getMessage(this.locale, str, objArr), getPublicId(), getSystemId(), getLineNumber(), getColumnNumber()));
    }

    public int getColumnNumber() {
        InputEntity inputEntity = this.in;
        if (inputEntity == null) {
            return -1;
        }
        return inputEntity.getColumnNumber();
    }

    public DTDEventListener getDtdHandler() {
        return this.dtdHandler;
    }

    public EntityResolver getEntityResolver() {
        return this.resolver;
    }

    public int getLineNumber() {
        InputEntity inputEntity = this.in;
        if (inputEntity == null) {
            return -1;
        }
        return inputEntity.getLineNumber();
    }

    public Locale getLocale() {
        return this.locale;
    }

    public String getPublicId() {
        InputEntity inputEntity = this.in;
        if (inputEntity == null) {
            return null;
        }
        return inputEntity.getPublicId();
    }

    public String getSystemId() {
        InputEntity inputEntity = this.in;
        if (inputEntity == null) {
            return null;
        }
        return inputEntity.getSystemId();
    }

    public void parse(String str) throws SAXException, IOException {
        init();
        InputSource inputSourceResolveEntity = this.resolver.resolveEntity(null, str);
        if (inputSourceResolveEntity == null) {
            inputSourceResolveEntity = Resolver.createInputSource(new URL(str), false);
        } else if (inputSourceResolveEntity.getSystemId() == null) {
            warning("P-065", null);
            inputSourceResolveEntity.setSystemId(str);
        }
        parseInternal(inputSourceResolveEntity);
    }

    public void parse(InputSource inputSource) throws SAXException, IOException {
        init();
        parseInternal(inputSource);
    }

    public void setDtdHandler(DTDEventListener dTDEventListener) {
        this.dtdHandler = dTDEventListener;
        if (dTDEventListener != null) {
            dTDEventListener.setDocumentLocator(new Locator() { // from class: com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser.1
                @Override // org.xml.sax.Locator
                public int getColumnNumber() {
                    return DTDParser.this.getColumnNumber();
                }

                @Override // org.xml.sax.Locator
                public int getLineNumber() {
                    return DTDParser.this.getLineNumber();
                }

                @Override // org.xml.sax.Locator
                public String getPublicId() {
                    return DTDParser.this.getPublicId();
                }

                @Override // org.xml.sax.Locator
                public String getSystemId() {
                    return DTDParser.this.getSystemId();
                }
            });
        }
    }

    public void setEntityResolver(EntityResolver entityResolver) {
        this.resolver = entityResolver;
    }

    public void setLocale(Locale locale) throws SAXException {
        if (locale != null) {
            Catalog catalog = messages;
            if (!catalog.isLocaleSupported(locale.toString())) {
                throw new SAXException(catalog.getMessage(this.locale, "P-078", new Object[]{locale}));
            }
        }
        this.locale = locale;
    }
}
