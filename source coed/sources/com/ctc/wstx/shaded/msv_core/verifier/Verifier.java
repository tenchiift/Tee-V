package com.ctc.wstx.shaded.msv_core.verifier;

import androidx.appcompat.app.r;
import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.datatype.xsd.StringType;
import com.ctc.wstx.shaded.msv_core.driver.textui.Debug;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.util.DatatypeRef;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringRef;
import java.io.PrintStream;
import java.text.MessageFormat;
import java.util.HashSet;
import java.util.Iterator;
import java.util.ResourceBundle;
import java.util.Set;
import org.xml.sax.Attributes;
import org.xml.sax.ErrorHandler;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes.dex */
public class Verifier extends AbstractVerifier implements IVerifier {
    private static final int DEFAULT_PANIC_LEVEL = 3;
    public static final String ERR_DUPLICATE_ID = "Verifier.Error.DuplicateId";
    public static final String ERR_MISSING_ATTRIBUTE = "Verifier.Error.MissingAttribute";
    public static final String ERR_UNCOMPLETED_CONTENT = "Verifier.Error.UncompletedContent";
    public static final String ERR_UNEXPECTED_ATTRIBUTE = "Verifier.Error.UnexpectedAttribute";
    public static final String ERR_UNEXPECTED_ELEMENT = "Verifier.Error.UnexpectedElement";
    public static final String ERR_UNEXPECTED_STARTTAG = "Verifier.Error.UnexpectedStartTag";
    public static final String ERR_UNEXPECTED_TEXT = "Verifier.Error.UnexpectedText";
    public static final String ERR_UNSOLD_IDREF = "Verifier.Error.UnsoldIDREF";
    protected Acceptor current;
    protected final DocumentDeclaration docDecl;
    private Set<String> duplicateIds;
    protected ErrorHandler errorHandler;
    protected boolean hadError;
    private boolean isFinished;
    Context stack = null;
    private int stringCareLevel = 2;
    private StringBuffer text = new StringBuffer();
    private final StartTagInfo sti = new StartTagInfo((String) null, (String) null, (String) null, (Attributes) null, (IDContextProvider2) null);
    protected int panicLevel = 0;
    private int initialPanicLevel = 3;
    private final DatatypeRef characterType = new DatatypeRef();
    private final DatatypeRef attributeType = new DatatypeRef();

    public static final class Context {
        final Acceptor acceptor;
        int panicLevel;
        final Context previous;
        final int stringCareLevel;

        public Context(Context context, Acceptor acceptor, int i10, int i11) {
            this.previous = context;
            this.acceptor = acceptor;
            this.stringCareLevel = i10;
            this.panicLevel = i11;
        }
    }

    public Verifier(DocumentDeclaration documentDeclaration, ErrorHandler errorHandler) {
        this.docDecl = documentDeclaration;
        this.errorHandler = errorHandler;
    }

    public static String localizeMessage(String str, Object[] objArr) {
        return MessageFormat.format(ResourceBundle.getBundle("com.ctc.wstx.shaded.msv_core.verifier.Messages").getString(str), objArr);
    }

    @Override // org.xml.sax.ContentHandler
    public void characters(char[] cArr, int i10, int i11) throws SAXException {
        if (this.stringCareLevel != 1) {
            this.text.append(cArr, i10, i11);
        }
    }

    @Override // org.xml.sax.ContentHandler
    public void endDocument() throws SAXException {
        if (this.performIDcheck) {
            if (!this.ids.keySet().containsAll(this.idrefs)) {
                this.hadError = true;
                for (Object obj : this.idrefs) {
                    if (!this.ids.keySet().contains(obj)) {
                        onError(localizeMessage(ERR_UNSOLD_IDREF, new Object[]{obj}), null);
                    }
                }
            }
            Set<String> set = this.duplicateIds;
            if (set != null) {
                Iterator<String> it = set.iterator();
                while (it.hasNext()) {
                    onError(localizeMessage(ERR_DUPLICATE_ID, new Object[]{it.next()}), null);
                }
            }
        }
        this.isFinished = true;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier, org.xml.sax.ContentHandler
    public void endElement(String str, String str2, String str3) throws SAXException {
        if (str == null) {
            str = "";
        }
        if (str2 == null || str2.length() == 0) {
            str2 = str3;
        }
        if (str3 == null || str3.length() == 0) {
            str3 = str2;
        }
        if (Debug.debug) {
            PrintStream printStream = System.out;
            StringBuilder sbB = r.b("\n-- endElement(", str3, ")");
            sbB.append(this.locator.getLineNumber());
            sbB.append(":");
            sbB.append(this.locator.getColumnNumber());
            printStream.println(sbB.toString());
        }
        verifyText();
        if (!this.current.isAcceptState(null) && this.panicLevel == 0) {
            StringRef stringRef = new StringRef();
            this.current.isAcceptState(stringRef);
            onError(stringRef, localizeMessage(ERR_UNCOMPLETED_CONTENT, new Object[]{str3}), new ErrorInfo.IncompleteContentModel(str3, str, str2));
        }
        Acceptor acceptor = this.current;
        Context context = this.stack;
        this.current = context.acceptor;
        this.stringCareLevel = context.stringCareLevel;
        this.panicLevel = Math.max(this.panicLevel, context.panicLevel);
        this.stack = this.stack.previous;
        if (this.current.stepForward(acceptor, null)) {
            this.panicLevel = Math.max(this.panicLevel - 1, 0);
        } else {
            StringRef stringRef2 = new StringRef();
            this.current.stepForward(acceptor, stringRef2);
            onError(stringRef2, localizeMessage(ERR_UNEXPECTED_ELEMENT, new Object[]{str3}), null);
        }
        super.endElement(str, str2, str3);
    }

    public Datatype[] feedAttribute(Acceptor acceptor, String str, String str2, String str3, String str4) throws SAXException {
        Verifier verifier;
        if (str == null) {
            str = "";
        }
        String str5 = str;
        String str6 = (str2 == null || str2.length() == 0) ? str3 : str2;
        String str7 = (str3 == null || str3.length() == 0) ? str6 : str3;
        if (str7.startsWith("xmlns:") || str7.equals("xmlns")) {
            return new Datatype[0];
        }
        if (Debug.debug) {
            System.out.println("-- processing attribute: @".concat(str7));
        }
        DatatypeRef datatypeRef = this.attributeType;
        datatypeRef.types = null;
        if (acceptor.onAttribute2(str5, str6, str7, str4, this, null, datatypeRef)) {
            verifier = this;
        } else {
            if (Debug.debug) {
                System.out.println("-- bad attribute: error recovery");
            }
            StringRef stringRef = new StringRef();
            acceptor.onAttribute2(str5, str6, str7, str4, this, stringRef, null);
            verifier = this;
            onError(stringRef, localizeMessage(ERR_UNEXPECTED_ATTRIBUTE, new Object[]{str7}), new ErrorInfo.BadAttribute(verifier.sti, str7, str5, str6, str4));
        }
        return verifier.attributeType.types;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.IVerifier
    public Object getCurrentElementType() {
        return this.current.getOwnerType();
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.IVerifier
    public final ErrorHandler getErrorHandler() {
        return this.errorHandler;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.IVerifier
    public Datatype[] getLastCharacterType() {
        return this.characterType.types;
    }

    @Override // org.xml.sax.ContentHandler
    public void ignorableWhitespace(char[] cArr, int i10, int i11) throws SAXException {
        int i12 = this.stringCareLevel;
        if (i12 == 1 || i12 == 0) {
            return;
        }
        this.text.append(cArr, i10, i11);
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier
    public void init() {
        super.init();
        this.hadError = false;
        this.isFinished = false;
        this.text = new StringBuffer();
        this.stack = null;
        Set<String> set = this.duplicateIds;
        if (set != null) {
            set.clear();
        }
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.IVerifier, com.ctc.wstx.shaded.msv.org_isorelax.verifier.VerifierHandler
    public final boolean isValid() {
        return !this.hadError && this.isFinished;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier
    public void onDuplicateId(String str) {
        if (this.duplicateIds == null) {
            this.duplicateIds = new HashSet();
        }
        this.duplicateIds.add(str);
    }

    public ValidityViolation onError(StringRef stringRef, String str, ErrorInfo errorInfo) throws SAXException {
        String str2;
        if (stringRef != null && (str2 = stringRef.str) != null) {
            return onError(str2, errorInfo);
        }
        return onError(str, errorInfo);
    }

    public ValidityViolation onError(String str, ErrorInfo errorInfo) throws SAXException {
        ValidityViolation validityViolation = new ValidityViolation(this.locator, str, errorInfo);
        this.hadError = true;
        ErrorHandler errorHandler = this.errorHandler;
        if (errorHandler != null && this.panicLevel == 0) {
            errorHandler.error(validityViolation);
        }
        this.panicLevel = this.initialPanicLevel;
        return validityViolation;
    }

    public void onNextAcceptorReady(StartTagInfo startTagInfo, Acceptor acceptor) throws SAXException {
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.IVerifier
    public final void setErrorHandler(ErrorHandler errorHandler) {
        this.errorHandler = errorHandler;
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.IVerifier
    public final void setPanicMode(boolean z10) {
        this.initialPanicLevel = z10 ? 3 : 0;
    }

    @Override // org.xml.sax.ContentHandler
    public void startDocument() throws SAXException {
        init();
        this.current = this.docDecl.createAcceptor();
    }

    @Override // com.ctc.wstx.shaded.msv_core.verifier.AbstractVerifier, org.xml.sax.ContentHandler
    public void startElement(String str, String str2, String str3, Attributes attributes) throws SAXException {
        Acceptor acceptor;
        if (str == null) {
            str = "";
        }
        String str4 = str;
        String str5 = (str2 == null || str2.length() == 0) ? str3 : str2;
        String str6 = (str3 == null || str3.length() == 0) ? str5 : str3;
        super.startElement(str4, str5, str6, attributes);
        if (Debug.debug) {
            PrintStream printStream = System.out;
            StringBuilder sbB = r.b("\n-- startElement(", str6, ")");
            sbB.append(this.locator.getLineNumber());
            sbB.append(":");
            sbB.append(this.locator.getColumnNumber());
            printStream.println(sbB.toString());
        }
        verifyText();
        this.stack = new Context(this.stack, this.current, this.stringCareLevel, this.panicLevel);
        this.sti.reinit(str4, str5, str6, attributes, this);
        Acceptor acceptorCreateChildAcceptor = this.current.createChildAcceptor(this.sti, null);
        this.panicLevel = Math.max(this.panicLevel - 1, 0);
        if (acceptorCreateChildAcceptor == null) {
            if (Debug.debug) {
                System.out.println("-- no children accepted: error recovery");
            }
            StringRef stringRef = new StringRef();
            Acceptor acceptorCreateChildAcceptor2 = this.current.createChildAcceptor(this.sti, stringRef);
            ValidityViolation validityViolationOnError = onError(stringRef, localizeMessage(ERR_UNEXPECTED_STARTTAG, new Object[]{str6}), new ErrorInfo.BadTagName(this.sti));
            if (acceptorCreateChildAcceptor2 == null) {
                if (Debug.debug) {
                    System.out.println("-- unable to recover");
                }
                throw new ValidationUnrecoverableException(validityViolationOnError);
            }
            acceptor = acceptorCreateChildAcceptor2;
        } else {
            acceptor = acceptorCreateChildAcceptor;
        }
        onNextAcceptorReady(this.sti, acceptor);
        int length = attributes.getLength();
        for (int i10 = 0; i10 < length; i10++) {
            feedAttribute(acceptor, attributes.getURI(i10), attributes.getLocalName(i10), attributes.getQName(i10), attributes.getValue(i10));
        }
        if (!acceptor.onEndAttributes(this.sti, null)) {
            if (Debug.debug) {
                System.out.println("-- required attributes missing: error recovery");
            }
            StringRef stringRef2 = new StringRef();
            acceptor.onEndAttributes(this.sti, stringRef2);
            onError(stringRef2, localizeMessage(ERR_MISSING_ATTRIBUTE, new Object[]{str6}), new ErrorInfo.MissingAttribute(this.sti));
        }
        this.stack.panicLevel = this.panicLevel;
        int stringCareLevel = acceptor.getStringCareLevel();
        this.stringCareLevel = stringCareLevel;
        if (stringCareLevel == 1) {
            this.characterType.types = new Datatype[]{StringType.theInstance};
        }
        this.current = acceptor;
    }

    public void verifyText() throws SAXException {
        this.characterType.types = null;
        int i10 = this.stringCareLevel;
        if (i10 == 0) {
            int length = this.text.length();
            for (int i11 = 0; i11 < length; i11++) {
                char cCharAt = this.text.charAt(i11);
                if (cCharAt != ' ' && cCharAt != '\t' && cCharAt != '\r' && cCharAt != '\n') {
                    onError(null, localizeMessage(ERR_UNEXPECTED_TEXT, null), new ErrorInfo.BadText(this.text));
                    break;
                }
            }
        } else if (i10 == 1) {
            if (this.text.length() != 0) {
                throw new Error();
            }
            return;
        } else {
            if (i10 != 2) {
                throw new Error();
            }
            String str = new String(this.text);
            if (!this.current.onText2(str, this, null, this.characterType)) {
                StringRef stringRef = new StringRef();
                DatatypeRef datatypeRef = this.characterType;
                datatypeRef.types = null;
                this.current.onText2(str, this, stringRef, datatypeRef);
                onError(stringRef, localizeMessage(ERR_UNEXPECTED_TEXT, null), new ErrorInfo.BadText(this.text));
            }
        }
        if (this.text.length() != 0) {
            this.text = new StringBuffer();
        }
    }
}
