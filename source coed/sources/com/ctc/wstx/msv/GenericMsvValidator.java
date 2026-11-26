package com.ctc.wstx.msv;

import a0.a;
import a9.b;
import androidx.appcompat.app.r;
import com.ctc.wstx.shaded.msv.relaxng_datatype.Datatype;
import com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2;
import com.ctc.wstx.shaded.msv_core.util.StartTagInfo;
import com.ctc.wstx.shaded.msv_core.util.StringRef;
import com.ctc.wstx.shaded.msv_core.verifier.Acceptor;
import com.ctc.wstx.shaded.msv_core.verifier.DocumentDeclaration;
import com.ctc.wstx.shaded.msv_core.verifier.regexp.StringToken;
import com.ctc.wstx.util.ElementId;
import com.ctc.wstx.util.ElementIdMap;
import com.ctc.wstx.util.PrefixedName;
import com.ctc.wstx.util.TextAccumulator;
import java.util.ArrayList;
import java.util.StringTokenizer;
import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamConstants;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.XMLValidationProblem;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;
import org.xml.sax.Attributes;

/* JADX INFO: loaded from: classes.dex */
public final class GenericMsvValidator extends XMLValidator implements IDContextProvider2, XMLStreamConstants {
    final AttributeProxy mAttributeProxy;
    final ValidationContext mContext;
    Acceptor mCurrAcceptor;
    String mCurrAttrLocalName;
    String mCurrAttrPrefix;
    ElementIdMap mIdDefs;
    final XMLValidationSchema mParentSchema;
    XMLValidationProblem mProblem;
    final DocumentDeclaration mVGM;
    final ArrayList<Object> mAcceptors = new ArrayList<>();
    final TextAccumulator mTextAccumulator = new TextAccumulator();
    final StringRef mErrorRef = new StringRef();
    final StartTagInfo mStartTag = new StartTagInfo("", "", "", (Attributes) null, (IDContextProvider2) null);
    protected String mStartTagPrefix = "";

    public GenericMsvValidator(XMLValidationSchema xMLValidationSchema, ValidationContext validationContext, DocumentDeclaration documentDeclaration) {
        this.mCurrAcceptor = null;
        this.mParentSchema = xMLValidationSchema;
        this.mContext = validationContext;
        this.mVGM = documentDeclaration;
        this.mCurrAcceptor = documentDeclaration.createAcceptor();
        this.mAttributeProxy = new AttributeProxy(validationContext);
    }

    private String _name(QName qName, String str, String str2) {
        if (qName == null) {
            return "UNKNOWN";
        }
        String localPart = qName.getLocalPart();
        String prefix = qName.getPrefix();
        if (prefix != null && !prefix.isEmpty()) {
            localPart = b.c(prefix, ":", localPart);
        }
        return b.c(str, localPart, str2);
    }

    private QName _qname(String str, String str2, String str3) {
        if (str3 == null) {
            str3 = "";
        }
        if (str == null) {
            str = "";
        }
        if (str2 == null) {
            str2 = "";
        }
        return new QName(str, str2, str3);
    }

    private QName _startTagAsQName() {
        StartTagInfo startTagInfo = this.mStartTag;
        return _qname(startTagInfo.namespaceURI, startTagInfo.localName, this.mStartTagPrefix);
    }

    private void reportError(StringRef stringRef, int i10, QName qName) throws XMLStreamException {
        String strC = stringRef.str;
        stringRef.str = null;
        if (strC == null || strC.isEmpty()) {
            if (i10 == 1) {
                strC = a.c(new StringBuilder("Unknown reason (at start element "), _name(qName, "<", ">"), ")");
            } else if (i10 != 2) {
                strC = i10 != 10 ? a.c(new StringBuilder("Unknown reason (at CDATA section, inside element "), _name(qName, "<", ">"), ")") : a.c(new StringBuilder("Unknown reason (at attribute "), _name(qName, "'", "'"), ")");
            } else {
                strC = a.c(new StringBuilder("Unknown reason (at end element "), _name(qName, "</", ">"), ")");
            }
        }
        reportError(strC);
    }

    private void reportError(String str) throws XMLStreamException {
        reportError(str, this.mContext.getValidationLocation());
    }

    private void reportError(String str, Location location) throws XMLStreamException {
        XMLValidationProblem xMLValidationProblem = new XMLValidationProblem(location, str, 2);
        xMLValidationProblem.setReporter(this);
        this.mContext.reportProblem(xMLValidationProblem);
    }

    public void doValidateText(TextAccumulator textAccumulator) throws XMLStreamException {
        if (this.mCurrAcceptor != null) {
            if (this.mCurrAcceptor.onText2(textAccumulator.getAndClear(), this, this.mErrorRef, null) && this.mErrorRef.str == null) {
                return;
            }
            reportError(this.mErrorRef, 12, _startTagAsQName());
        }
    }

    public PrefixedName getAttrPName() {
        return new PrefixedName(this.mCurrAttrPrefix, this.mCurrAttrLocalName);
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public String getAttributeType(int i10) {
        return null;
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public String getBaseUri() {
        return this.mContext.getBaseUri();
    }

    public PrefixedName getElementPName() {
        return PrefixedName.valueOf(this.mContext.getCurrentElementName());
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public int getIdAttrIndex() {
        return -1;
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public int getNotationAttrIndex() {
        return -1;
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public XMLValidationSchema getSchema() {
        return this.mParentSchema;
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public boolean isNotation(String str) {
        return this.mContext.isNotationDeclared(str);
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public boolean isUnparsedEntity(String str) {
        return this.mContext.isUnparsedEntityDeclared(str);
    }

    @Override // com.ctc.wstx.shaded.msv_core.grammar.IDContextProvider2
    public void onID(Datatype datatype, StringToken stringToken) throws IllegalArgumentException {
        if (this.mIdDefs == null) {
            this.mIdDefs = new ElementIdMap();
        }
        int idType = datatype.getIdType();
        Location validationLocation = this.mContext.getValidationLocation();
        PrefixedName elementPName = getElementPName();
        PrefixedName attrPName = getAttrPName();
        if (idType == 1) {
            String strTrim = stringToken.literal.trim();
            ElementId elementIdAddDefined = this.mIdDefs.addDefined(strTrim, validationLocation, elementPName, attrPName);
            if (elementIdAddDefined.getLocation() != validationLocation) {
                StringBuilder sbB = r.b("Duplicate id '", strTrim, "', first declared at ");
                sbB.append(elementIdAddDefined.getLocation());
                XMLValidationProblem xMLValidationProblem = new XMLValidationProblem(validationLocation, sbB.toString());
                this.mProblem = xMLValidationProblem;
                xMLValidationProblem.setReporter(this);
                return;
            }
            return;
        }
        if (idType == 2) {
            this.mIdDefs.addReferenced(stringToken.literal.trim(), validationLocation, elementPName, attrPName);
        } else {
            if (idType != 3) {
                throw new IllegalStateException("Internal error: unexpected ID datatype: " + datatype);
            }
            StringTokenizer stringTokenizer = new StringTokenizer(stringToken.literal);
            while (stringTokenizer.hasMoreTokens()) {
                this.mIdDefs.addReferenced(stringTokenizer.nextToken(), validationLocation, elementPName, attrPName);
            }
        }
    }

    @Override // com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext
    public String resolveNamespacePrefix(String str) {
        return this.mContext.getNamespaceURI(str);
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public String validateAttribute(String str, String str2, String str3, String str4) throws XMLStreamException {
        this.mCurrAttrLocalName = str;
        this.mCurrAttrPrefix = str3;
        Acceptor acceptor = this.mCurrAcceptor;
        if (acceptor != null) {
            if (str2 == null) {
                str2 = "";
            }
            String str5 = str2;
            if (!acceptor.onAttribute2(str5, str, str, str4, this, this.mErrorRef, null) || this.mErrorRef.str != null) {
                reportError(this.mErrorRef, 10, _qname(str5, str, str3));
            }
            XMLValidationProblem xMLValidationProblem = this.mProblem;
            if (xMLValidationProblem != null) {
                this.mProblem = null;
                this.mContext.reportProblem(xMLValidationProblem);
            }
        }
        return null;
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public String validateAttribute(String str, String str2, String str3, char[] cArr, int i10, int i11) throws XMLStreamException {
        return validateAttribute(str, str2, str3, new String(cArr, i10, i11 - i10));
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public int validateElementAndAttributes() throws XMLStreamException {
        this.mCurrAttrPrefix = "";
        this.mCurrAttrLocalName = "";
        Acceptor acceptor = this.mCurrAcceptor;
        if (acceptor == null) {
            return 4;
        }
        if (!acceptor.onEndAttributes(this.mStartTag, this.mErrorRef) || this.mErrorRef.str != null) {
            reportError(this.mErrorRef, 2, _startTagAsQName());
        }
        int stringCareLevel = this.mCurrAcceptor.getStringCareLevel();
        if (stringCareLevel == 0) {
            return 1;
        }
        if (stringCareLevel == 1) {
            return 4;
        }
        if (stringCareLevel == 2) {
            return 3;
        }
        throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(stringCareLevel, "Internal error: unexpected string care level value return by MSV: "));
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public int validateElementEnd(String str, String str2, String str3) throws XMLStreamException {
        doValidateText(this.mTextAccumulator);
        int size = this.mAcceptors.size();
        int i10 = size - 1;
        if (i10 < 0) {
            return 1;
        }
        Acceptor acceptor = (Acceptor) this.mAcceptors.remove(i10);
        if (acceptor != null && (!acceptor.isAcceptState(this.mErrorRef) || this.mErrorRef.str != null)) {
            reportError(this.mErrorRef, 2, _qname(str2, str, str3));
        }
        if (i10 == 0) {
            this.mCurrAcceptor = null;
        } else {
            this.mCurrAcceptor = (Acceptor) this.mAcceptors.get(size - 2);
        }
        Acceptor acceptor2 = this.mCurrAcceptor;
        if (acceptor2 == null || acceptor == null) {
            return 4;
        }
        if (!acceptor2.stepForward(acceptor, this.mErrorRef) || this.mErrorRef.str != null) {
            reportError(this.mErrorRef, 2, _qname(str2, str, str3));
        }
        int stringCareLevel = this.mCurrAcceptor.getStringCareLevel();
        if (stringCareLevel == 0) {
            return 1;
        }
        if (stringCareLevel == 1) {
            return 4;
        }
        if (stringCareLevel == 2) {
            return 3;
        }
        throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(stringCareLevel, "Internal error: unexpected string care level value return by MSV: "));
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public void validateElementStart(String str, String str2, String str3) throws XMLStreamException {
        if (this.mCurrAcceptor == null) {
            return;
        }
        if (this.mTextAccumulator.hasText()) {
            doValidateText(this.mTextAccumulator);
        }
        if (str2 == null) {
            str2 = "";
        }
        String str4 = str2;
        this.mStartTag.reinit(str4, str, str, this.mAttributeProxy, this);
        this.mStartTagPrefix = str3;
        this.mCurrAcceptor = this.mCurrAcceptor.createChildAcceptor(this.mStartTag, this.mErrorRef);
        StringRef stringRef = this.mErrorRef;
        if (stringRef.str != null) {
            reportError(stringRef, 1, _qname(str4, str, str3));
        }
        XMLValidationProblem xMLValidationProblem = this.mProblem;
        if (xMLValidationProblem != null) {
            this.mProblem = null;
            this.mContext.reportProblem(xMLValidationProblem);
        }
        this.mAcceptors.add(this.mCurrAcceptor);
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public void validateText(String str, boolean z10) throws XMLStreamException {
        this.mTextAccumulator.addText(str);
        if (z10) {
            doValidateText(this.mTextAccumulator);
        }
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public void validateText(char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException {
        this.mTextAccumulator.addText(cArr, i10, i11);
        if (z10) {
            doValidateText(this.mTextAccumulator);
        }
    }

    @Override // org.codehaus.stax2.validation.XMLValidator
    public void validationCompleted(boolean z10) throws XMLStreamException {
        ElementIdMap elementIdMap;
        ElementId firstUndefined;
        if (!z10 || (elementIdMap = this.mIdDefs) == null || (firstUndefined = elementIdMap.getFirstUndefined()) == null) {
            return;
        }
        reportError("Undefined ID '" + firstUndefined.getId() + "': referenced from element <" + firstUndefined.getElemName() + ">, attribute '" + firstUndefined.getAttrName() + "'", firstUndefined.getLocation());
    }
}
