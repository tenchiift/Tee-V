package com.ctc.wstx.sw;

import a0.g;
import a9.b;
import androidx.appcompat.widget.q;
import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.api.WstxOutputProperties;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.cfg.OutputConfigFlags;
import com.ctc.wstx.cfg.XmlConsts;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.exc.WstxValidationException;
import com.ctc.wstx.io.WstxInputLocation;
import com.ctc.wstx.sr.AttributeCollector;
import com.ctc.wstx.sr.InputElementStack;
import com.ctc.wstx.sr.StreamReaderImpl;
import com.ctc.wstx.util.DataUtil;
import com.ctc.wstx.util.StringUtil;
import java.io.IOException;
import java.io.Writer;
import java.text.MessageFormat;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLReporter;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.events.Characters;
import javax.xml.stream.events.StartElement;
import org.codehaus.stax2.DTDInfo;
import org.codehaus.stax2.XMLStreamLocation2;
import org.codehaus.stax2.XMLStreamReader2;
import org.codehaus.stax2.ri.Stax2WriterImpl;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.ValidationProblemHandler;
import org.codehaus.stax2.validation.ValidatorPair;
import org.codehaus.stax2.validation.XMLValidationProblem;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseStreamWriter extends Stax2WriterImpl implements ValidationContext, OutputConfigFlags {
    protected static final int ATTR_MIN_ARRAYCOPY = 12;
    protected static final char CHAR_SPACE = ' ';
    protected static final int DEFAULT_COPYBUFFER_LEN = 512;
    protected static final int MIN_ARRAYCOPY = 12;
    protected static final int STATE_EPILOG = 3;
    protected static final int STATE_PROLOG = 1;
    protected static final int STATE_TREE = 2;
    protected final boolean mCfgAutomaticEmptyElems;
    protected final boolean mCfgCDataAsText;
    protected final boolean mCfgCopyDefaultAttrs;
    protected boolean mCheckAttrs;
    protected boolean mCheckStructure;
    protected final WriterConfig mConfig;
    protected String mEncoding;
    protected boolean mReturnNullForDefaultNamespace;
    protected final XmlWriter mWriter;
    protected char[] mCopyBuffer = null;
    protected XMLValidator mValidator = null;
    protected boolean mXml11 = false;
    protected ValidationProblemHandler mVldProbHandler = null;
    protected int mState = 1;
    protected boolean mAnyOutput = false;
    protected boolean mStartElementOpen = false;
    protected boolean mEmptyElement = false;
    protected int mVldContent = 4;
    protected String mDtdRootElem = null;

    public BaseStreamWriter(XmlWriter xmlWriter, String str, WriterConfig writerConfig) {
        this.mWriter = xmlWriter;
        this.mEncoding = str;
        this.mConfig = writerConfig;
        int configFlags = writerConfig.getConfigFlags();
        this.mCheckStructure = (configFlags & 256) != 0;
        this.mCheckAttrs = (configFlags & 2048) != 0;
        this.mCfgAutomaticEmptyElems = (configFlags & 4) != 0;
        this.mCfgCDataAsText = (configFlags & 8) != 0;
        this.mCfgCopyDefaultAttrs = (configFlags & 16) != 0;
        this.mReturnNullForDefaultNamespace = writerConfig.returnNullForDefaultNamespace();
    }

    private final void _finishDocument(boolean z10) throws XMLStreamException {
        int i10 = this.mState;
        if (i10 != 3) {
            if (this.mCheckStructure && i10 == 1) {
                reportNwfStructure("Trying to write END_DOCUMENT when document has no root (ie. trying to output empty document).");
            }
            if (this.mStartElementOpen) {
                closeStartElement(this.mEmptyElement);
            }
            if (this.mState != 3 && this.mConfig.automaticEndElementsEnabled()) {
                do {
                    writeEndElement();
                } while (this.mState != 3);
            }
        }
        char[] cArr = this.mCopyBuffer;
        if (cArr != null) {
            this.mCopyBuffer = null;
            this.mConfig.freeMediumCBuffer(cArr);
        }
        try {
            this.mWriter.close(z10);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public static void reportIllegalArg(String str) throws IllegalArgumentException {
        throw new IllegalArgumentException(str);
    }

    public static void reportIllegalMethod(String str) throws XMLStreamException {
        throwOutputError(str);
    }

    public static void reportNwfAttr(String str) throws XMLStreamException {
        throwOutputError(str);
    }

    public static void reportNwfAttr(String str, Object obj) throws XMLStreamException {
        throwOutputError(str, obj);
    }

    public static void reportNwfContent(String str) throws XMLStreamException {
        throwOutputError(str);
    }

    public static void reportNwfContent(String str, Object obj) throws XMLStreamException {
        throwOutputError(str, obj);
    }

    public static void reportNwfStructure(String str) throws XMLStreamException {
        throwOutputError(str);
    }

    public static void reportNwfStructure(String str, Object obj) throws XMLStreamException {
        throwOutputError(str, obj);
    }

    private void resetValidationFlags() {
        int configFlags = this.mConfig.getConfigFlags();
        this.mCheckStructure = (configFlags & 256) != 0;
        this.mCheckAttrs = (configFlags & 2048) != 0;
    }

    public static void throwFromIOE(IOException iOException) throws XMLStreamException {
        throw new WstxIOException(iOException);
    }

    public static void throwOutputError(String str) throws XMLStreamException {
        throw new XMLStreamException(str);
    }

    public static void throwOutputError(String str, Object obj) throws XMLStreamException {
        throwOutputError(MessageFormat.format(str, obj));
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public int addDefaultAttribute(String str, String str2, String str3, String str4) {
        return -1;
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void close() throws XMLStreamException {
        _finishDocument(false);
    }

    @Override // org.codehaus.stax2.XMLStreamWriter2
    public void closeCompletely() throws XMLStreamException {
        _finishDocument(true);
    }

    public abstract void closeStartElement(boolean z10) throws XMLStreamException;

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void copyEventFromReader(XMLStreamReader2 xMLStreamReader2, boolean z10) throws XMLStreamException {
        try {
            switch (xMLStreamReader2.getEventType()) {
                case 1:
                    if (!(xMLStreamReader2 instanceof StreamReaderImpl)) {
                        super.copyStartElement(xMLStreamReader2);
                        return;
                    } else {
                        StreamReaderImpl streamReaderImpl = (StreamReaderImpl) xMLStreamReader2;
                        copyStartElement(streamReaderImpl.getInputElementStack(), streamReaderImpl.getAttributeCollector());
                        return;
                    }
                case 2:
                    writeEndElement();
                    return;
                case 3:
                    this.mAnyOutput = true;
                    if (this.mStartElementOpen) {
                        closeStartElement(this.mEmptyElement);
                    }
                    this.mWriter.writePIStart(xMLStreamReader2.getPITarget(), true);
                    xMLStreamReader2.getText(wrapAsRawWriter(), z10);
                    this.mWriter.writePIEnd();
                    return;
                case 4:
                    break;
                case 5:
                    this.mAnyOutput = true;
                    if (this.mStartElementOpen) {
                        closeStartElement(this.mEmptyElement);
                    }
                    this.mWriter.writeCommentStart();
                    xMLStreamReader2.getText(wrapAsRawWriter(), z10);
                    this.mWriter.writeCommentEnd();
                    return;
                case 6:
                    this.mAnyOutput = true;
                    if (this.mStartElementOpen) {
                        closeStartElement(this.mEmptyElement);
                    }
                    if (this.mValidator != null) {
                        writeSpace(xMLStreamReader2.getText());
                        return;
                    } else {
                        xMLStreamReader2.getText(wrapAsRawWriter(), z10);
                        return;
                    }
                case 7:
                    String version = xMLStreamReader2.getVersion();
                    if (version != null && version.length() != 0) {
                        if (xMLStreamReader2.standaloneSet()) {
                            writeStartDocument(xMLStreamReader2.getVersion(), xMLStreamReader2.getCharacterEncodingScheme(), xMLStreamReader2.isStandalone());
                            return;
                        } else {
                            writeStartDocument(xMLStreamReader2.getCharacterEncodingScheme(), xMLStreamReader2.getVersion());
                            return;
                        }
                    }
                    return;
                case 8:
                    writeEndDocument();
                    return;
                case 9:
                    writeEntityRef(xMLStreamReader2.getLocalName());
                    return;
                case 10:
                default:
                    throw new XMLStreamException("Unrecognized event type (" + xMLStreamReader2.getEventType() + "); not sure how to copy");
                case 11:
                    DTDInfo dTDInfo = xMLStreamReader2.getDTDInfo();
                    if (dTDInfo == null) {
                        throwOutputError("Current state DOCTYPE, but not DTDInfo Object returned -- reader doesn't support DTDs?");
                    }
                    writeDTD(dTDInfo);
                    return;
                case 12:
                    if (this.mValidator != null) {
                        writeCData(xMLStreamReader2.getText());
                        return;
                    }
                    if (!this.mCfgCDataAsText) {
                        this.mAnyOutput = true;
                        if (this.mStartElementOpen) {
                            closeStartElement(this.mEmptyElement);
                        }
                        if (this.mCheckStructure && inPrologOrEpilog()) {
                            reportNwfStructure(ErrorConsts.WERR_PROLOG_CDATA);
                        }
                        this.mWriter.writeCDataStart();
                        xMLStreamReader2.getText(wrapAsRawWriter(), z10);
                        this.mWriter.writeCDataEnd();
                        return;
                    }
                    break;
            }
            if (this.mValidator != null) {
                writeCharacters(xMLStreamReader2.getText());
                return;
            }
            this.mAnyOutput = true;
            if (this.mStartElementOpen) {
                closeStartElement(this.mEmptyElement);
            }
            xMLStreamReader2.getText(wrapAsTextWriter(), z10);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public abstract void copyStartElement(InputElementStack inputElementStack, AttributeCollector attributeCollector) throws XMLStreamException, IOException;

    public void doReportProblem(XMLReporter xMLReporter, String str, String str2, Location location) throws XMLStreamException {
        if (location == null) {
            location = getLocation();
        }
        doReportProblem(xMLReporter, new XMLValidationProblem(location, str2, 2, str));
    }

    public void doReportProblem(XMLReporter xMLReporter, XMLValidationProblem xMLValidationProblem) throws XMLStreamException {
        if (xMLReporter != null) {
            Location location = xMLValidationProblem.getLocation();
            if (location == null) {
                location = getLocation();
                xMLValidationProblem.setLocation(location);
            }
            if (xMLValidationProblem.getType() == null) {
                xMLValidationProblem.setType(ErrorConsts.WT_VALIDATION);
            }
            xMLReporter.report(xMLValidationProblem.getMessage(), xMLValidationProblem.getType(), xMLValidationProblem, location);
        }
    }

    public void doWriteStartDocument(String str, String str2, String str3) throws XMLStreamException {
        String str4;
        if (this.mCheckStructure && this.mAnyOutput) {
            reportNwfStructure("Can not output XML declaration, after other output has already been done.");
        }
        this.mAnyOutput = true;
        if (this.mConfig.willValidateContent() && str != null && str.length() > 0 && !str.equals("1.0") && !str.equals(XmlConsts.XML_V_11_STR)) {
            reportNwfContent("Illegal version argument ('" + str + "'); should only use '1.0' or '1.1'");
        }
        if (str == null || str.length() == 0) {
            str = "1.0";
        }
        boolean zEquals = XmlConsts.XML_V_11_STR.equals(str);
        this.mXml11 = zEquals;
        if (zEquals) {
            this.mWriter.enableXml11();
        }
        if (str2 != null && str2.length() > 0 && ((str4 = this.mEncoding) == null || str4.length() == 0)) {
            this.mEncoding = str2;
        }
        try {
            this.mWriter.writeXmlDeclaration(str, str2, str3);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public int findAttributeIndex(String str, String str2) {
        return -1;
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void flush() throws XMLStreamException {
        try {
            this.mWriter.flush();
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public int getAttributeCount() {
        return 0;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeLocalName(int i10) {
        return null;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeNamespace(int i10) {
        return null;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributePrefix(int i10) {
        return null;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeType(int i10) {
        return "";
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeValue(int i10) {
        return null;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getAttributeValue(String str, String str2) {
        return null;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getBaseUri() {
        return null;
    }

    public final char[] getCopyBuffer() {
        char[] cArr = this.mCopyBuffer;
        if (cArr != null) {
            return cArr;
        }
        char[] cArrAllocMediumCBuffer = this.mConfig.allocMediumCBuffer(512);
        this.mCopyBuffer = cArrAllocMediumCBuffer;
        return cArrAllocMediumCBuffer;
    }

    public final char[] getCopyBuffer(int i10) {
        char[] cArr = this.mCopyBuffer;
        if (cArr != null && i10 <= cArr.length) {
            return cArr;
        }
        char[] cArrAllocMediumCBuffer = this.mConfig.allocMediumCBuffer(Math.max(512, i10));
        this.mCopyBuffer = cArrAllocMediumCBuffer;
        return cArrAllocMediumCBuffer;
    }

    public abstract QName getCurrentElementName();

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public String getEncoding() {
        return this.mEncoding;
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public XMLStreamLocation2 getLocation() {
        return new WstxInputLocation((WstxInputLocation) null, (String) null, (String) null, this.mWriter.getAbsOffset(), this.mWriter.getRow(), this.mWriter.getColumn());
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract NamespaceContext getNamespaceContext();

    public abstract String getNamespaceURI(String str);

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract String getPrefix(String str);

    @Override // javax.xml.stream.XMLStreamWriter
    public Object getProperty(String str) {
        if (str.equals(WstxOutputProperties.P_OUTPUT_UNDERLYING_STREAM)) {
            return this.mWriter.getOutputStream();
        }
        return str.equals(WstxOutputProperties.P_OUTPUT_UNDERLYING_WRITER) ? this.mWriter.getWriter() : this.mConfig.getProperty(str);
    }

    public abstract String getTopElementDesc();

    @Override // org.codehaus.stax2.validation.ValidationContext
    public Location getValidationLocation() {
        return getLocation();
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public String getXmlVersion() {
        return this.mXml11 ? XmlConsts.XML_V_11_STR : "1.0";
    }

    public final boolean inPrologOrEpilog() {
        return this.mState != 2;
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public boolean isNotationDeclared(String str) {
        return false;
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public boolean isPropertySupported(String str) {
        return this.mConfig.isPropertySupported(str);
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public boolean isUnparsedEntityDeclared(String str) {
        return false;
    }

    public boolean isValidating() {
        return this.mValidator != null;
    }

    public void reportInvalidContent(int i10) throws XMLStreamException {
        int i11 = this.mVldContent;
        if (i11 == 0) {
            reportValidationProblem(ErrorConsts.ERR_VLD_EMPTY, getTopElementDesc(), ErrorConsts.tokenTypeDesc(i10));
            return;
        }
        if (i11 == 1) {
            reportValidationProblem(ErrorConsts.ERR_VLD_NON_MIXED, getTopElementDesc());
            return;
        }
        if (i11 == 3 || i11 == 4) {
            reportValidationProblem(ErrorConsts.ERR_VLD_ANY, getTopElementDesc(), ErrorConsts.tokenTypeDesc(i10));
            return;
        }
        reportValidationProblem("Internal error: trying to report invalid content for " + i10);
    }

    @Override // org.codehaus.stax2.validation.ValidationContext
    public void reportProblem(XMLValidationProblem xMLValidationProblem) throws XMLStreamException {
        ValidationProblemHandler validationProblemHandler = this.mVldProbHandler;
        if (validationProblemHandler != null) {
            validationProblemHandler.reportProblem(xMLValidationProblem);
            return;
        }
        if (xMLValidationProblem.getSeverity() > 2) {
            throw WstxValidationException.create(xMLValidationProblem);
        }
        XMLReporter problemReporter = this.mConfig.getProblemReporter();
        if (problemReporter != null) {
            doReportProblem(problemReporter, xMLValidationProblem);
        } else if (xMLValidationProblem.getSeverity() >= 2) {
            throw WstxValidationException.create(xMLValidationProblem);
        }
    }

    public void reportValidationProblem(String str) throws XMLStreamException {
        reportProblem(new XMLValidationProblem(getValidationLocation(), str, 2));
    }

    public void reportValidationProblem(String str, int i10) throws XMLStreamException {
        reportProblem(new XMLValidationProblem(getValidationLocation(), str, i10));
    }

    public void reportValidationProblem(String str, Object obj) throws XMLStreamException {
        reportProblem(new XMLValidationProblem(getValidationLocation(), MessageFormat.format(str, obj)));
    }

    public void reportValidationProblem(String str, Object obj, Object obj2) throws XMLStreamException {
        reportProblem(new XMLValidationProblem(getValidationLocation(), MessageFormat.format(str, obj, obj2)));
    }

    public void reportValidationProblem(String str, Location location, int i10) throws XMLStreamException {
        reportProblem(new XMLValidationProblem(location, str, i10));
    }

    public void reportValidationProblem(Location location, String str) throws XMLStreamException {
        reportProblem(new XMLValidationProblem(location, str));
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void setDefaultNamespace(String str) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void setNamespaceContext(NamespaceContext namespaceContext) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void setPrefix(String str, String str2) throws XMLStreamException;

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public boolean setProperty(String str, Object obj) {
        return this.mConfig.setProperty(str, obj);
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.validation.Validatable
    public ValidationProblemHandler setValidationProblemHandler(ValidationProblemHandler validationProblemHandler) {
        ValidationProblemHandler validationProblemHandler2 = this.mVldProbHandler;
        this.mVldProbHandler = validationProblemHandler;
        return validationProblemHandler2;
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.validation.Validatable
    public XMLValidator stopValidatingAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        XMLValidator[] xMLValidatorArr = new XMLValidator[2];
        if (!ValidatorPair.removeValidator(this.mValidator, xMLValidationSchema, xMLValidatorArr)) {
            return null;
        }
        XMLValidator xMLValidator = xMLValidatorArr[0];
        this.mValidator = xMLValidatorArr[1];
        xMLValidator.validationCompleted(false);
        if (this.mValidator == null) {
            resetValidationFlags();
        }
        return xMLValidator;
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.validation.Validatable
    public XMLValidator stopValidatingAgainst(XMLValidator xMLValidator) throws XMLStreamException {
        XMLValidator[] xMLValidatorArr = new XMLValidator[2];
        if (!ValidatorPair.removeValidator(this.mValidator, xMLValidator, xMLValidatorArr)) {
            return null;
        }
        XMLValidator xMLValidator2 = xMLValidatorArr[0];
        this.mValidator = xMLValidatorArr[1];
        xMLValidator2.validationCompleted(false);
        if (this.mValidator == null) {
            resetValidationFlags();
        }
        return xMLValidator2;
    }

    public String toString() {
        String str;
        StringBuilder sb2 = new StringBuilder("[StreamWriter: ");
        sb2.append(getClass());
        sb2.append(", underlying outputter: ");
        if (this.mWriter == null) {
            str = "NULL";
        } else {
            str = this.mWriter.toString() + "]";
        }
        sb2.append(str);
        return sb2.toString();
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.validation.Validatable
    public XMLValidator validateAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        XMLValidator xMLValidatorCreateValidator = xMLValidationSchema.createValidator(this);
        XMLValidator xMLValidator = this.mValidator;
        if (xMLValidator != null) {
            this.mValidator = new ValidatorPair(xMLValidator, xMLValidatorCreateValidator);
            return xMLValidatorCreateValidator;
        }
        this.mCheckStructure = true;
        this.mCheckAttrs = true;
        this.mValidator = xMLValidatorCreateValidator;
        return xMLValidatorCreateValidator;
    }

    public abstract String validateQNamePrefix(QName qName) throws XMLStreamException;

    public void verifyRootElement(String str, String str2) throws XMLStreamException {
        String str3;
        int length;
        int length2;
        if (isValidating() && (str3 = this.mDtdRootElem) != null && str3.length() > 0) {
            if (str.equals(this.mDtdRootElem) || ((length2 = this.mDtdRootElem.length()) > (length = str.length()) && this.mDtdRootElem.endsWith(str) && this.mDtdRootElem.charAt((length2 - length) - 1) == ':')) {
                str = null;
            } else if (str2 != null) {
                str = str2.length() == 0 ? "[unknown]:".concat(str) : b.c(str2, ":", str);
            }
            if (str != null) {
                reportValidationProblem(ErrorConsts.ERR_VLD_WRONG_ROOT, str, this.mDtdRootElem);
            }
        }
        this.mState = 2;
    }

    public final void verifyWriteCData() throws XMLStreamException {
        if (this.mCheckStructure && inPrologOrEpilog()) {
            reportNwfStructure(ErrorConsts.WERR_PROLOG_CDATA);
        }
        if (this.mVldContent <= 1) {
            reportInvalidContent(12);
        }
    }

    public final void verifyWriteDTD() throws XMLStreamException {
        if (this.mCheckStructure) {
            if (this.mState != 1) {
                throw new XMLStreamException(g.c(new StringBuilder("Can not write DOCTYPE declaration (DTD) when not in prolog any more (state "), this.mState, "; start element(s) written)"));
            }
            if (this.mDtdRootElem != null) {
                throw new XMLStreamException("Trying to write multiple DOCTYPE declarations");
            }
        }
    }

    public final Writer wrapAsRawWriter() {
        return this.mWriter.wrapAsRawWriter();
    }

    public final Writer wrapAsTextWriter() {
        return this.mWriter.wrapAsTextWriter();
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeAttribute(String str, String str2) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeAttribute(String str, String str2, String str3) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeAttribute(String str, String str2, String str3, String str4) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeCData(String str) throws XMLStreamException {
        XMLValidator xMLValidator;
        if (this.mCfgCDataAsText) {
            writeCharacters(str);
            return;
        }
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        verifyWriteCData();
        if (this.mVldContent == 3 && (xMLValidator = this.mValidator) != null) {
            xMLValidator.validateText(str, false);
        }
        try {
            int iWriteCData = this.mWriter.writeCData(str);
            if (iWriteCData >= 0) {
                reportNwfContent(ErrorConsts.WERR_CDATA_CONTENT, DataUtil.Integer(iWriteCData));
            }
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeCData(char[] cArr, int i10, int i11) throws XMLStreamException {
        XMLValidator xMLValidator;
        if (this.mCfgCDataAsText) {
            writeCharacters(cArr, i10, i11);
            return;
        }
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        verifyWriteCData();
        if (this.mVldContent == 3 && (xMLValidator = this.mValidator) != null) {
            xMLValidator.validateText(cArr, i10, i10 + i11, false);
        }
        try {
            int iWriteCData = this.mWriter.writeCData(cArr, i10, i11);
            if (iWriteCData >= 0) {
                throwOutputError(ErrorConsts.WERR_CDATA_CONTENT, DataUtil.Integer(iWriteCData));
            }
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeCharacters(String str) throws XMLStreamException {
        XMLValidator xMLValidator;
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        if (this.mCheckStructure && inPrologOrEpilog() && !StringUtil.isAllWhitespace(str)) {
            reportNwfStructure(ErrorConsts.WERR_PROLOG_NONWS_TEXT);
        }
        int i10 = this.mVldContent;
        if (i10 <= 1) {
            if (i10 == 0 || !StringUtil.isAllWhitespace(str)) {
                reportInvalidContent(4);
            }
        } else if (i10 == 3 && (xMLValidator = this.mValidator) != null) {
            xMLValidator.validateText(str, false);
        }
        if (inPrologOrEpilog()) {
            try {
                this.mWriter.writeRaw(str);
                return;
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        }
        int length = str.length();
        if (length < 12) {
            try {
                this.mWriter.writeCharacters(str);
                return;
            } catch (IOException e11) {
                throw new WstxIOException(e11);
            }
        }
        char[] copyBuffer = getCopyBuffer();
        int i11 = 0;
        while (length > 0) {
            int length2 = length > copyBuffer.length ? copyBuffer.length : length;
            int i12 = i11 + length2;
            str.getChars(i11, i12, copyBuffer, 0);
            try {
                this.mWriter.writeCharacters(copyBuffer, 0, length2);
                length -= length2;
                i11 = i12;
            } catch (IOException e12) {
                throw new WstxIOException(e12);
            }
        }
    }

    public void writeCharacters(Characters characters) throws XMLStreamException {
        XMLValidator xMLValidator;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        if (this.mCheckStructure && inPrologOrEpilog() && !characters.isIgnorableWhiteSpace() && !characters.isWhiteSpace()) {
            reportNwfStructure(ErrorConsts.WERR_PROLOG_NONWS_TEXT);
        }
        int i10 = this.mVldContent;
        if (i10 <= 1) {
            if (i10 == 0) {
                reportInvalidContent(4);
            } else if (!characters.isIgnorableWhiteSpace() && !characters.isWhiteSpace()) {
                reportInvalidContent(4);
            }
        } else if (i10 == 3 && (xMLValidator = this.mValidator) != null) {
            xMLValidator.validateText(characters.getData(), false);
        }
        try {
            this.mWriter.writeCharacters(characters.getData());
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeCharacters(char[] cArr, int i10, int i11) throws XMLStreamException {
        XMLValidator xMLValidator;
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        if (this.mCheckStructure && inPrologOrEpilog() && !StringUtil.isAllWhitespace(cArr, i10, i11)) {
            reportNwfStructure(ErrorConsts.WERR_PROLOG_NONWS_TEXT);
        }
        int i12 = this.mVldContent;
        if (i12 <= 1) {
            if (i12 == 0 || !StringUtil.isAllWhitespace(cArr, i10, i11)) {
                reportInvalidContent(4);
            }
        } else if (i12 == 3 && (xMLValidator = this.mValidator) != null) {
            xMLValidator.validateText(cArr, i10, i10 + i11, false);
        }
        if (i11 > 0) {
            try {
                if (inPrologOrEpilog()) {
                    this.mWriter.writeRaw(cArr, i10, i11);
                } else {
                    this.mWriter.writeCharacters(cArr, i10, i11);
                }
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        }
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeComment(String str) throws XMLStreamException {
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        if (this.mVldContent == 0) {
            reportInvalidContent(5);
        }
        try {
            int iWriteComment = this.mWriter.writeComment(str);
            if (iWriteComment >= 0) {
                reportNwfContent(ErrorConsts.WERR_COMMENT_CONTENT, DataUtil.Integer(iWriteComment));
            }
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeDTD(String str) throws XMLStreamException {
        verifyWriteDTD();
        this.mDtdRootElem = "";
        try {
            this.mWriter.writeDTD(str);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeDTD(String str, String str2, String str3, String str4) throws XMLStreamException {
        verifyWriteDTD();
        this.mDtdRootElem = str;
        try {
            this.mWriter.writeDTD(str, str2, str3, str4);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public void writeDTD(DTDInfo dTDInfo) throws XMLStreamException {
        writeDTD(dTDInfo.getDTDRootName(), dTDInfo.getDTDSystemId(), dTDInfo.getDTDPublicId(), dTDInfo.getDTDInternalSubset());
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeDefaultNamespace(String str) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeEmptyElement(String str) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeEmptyElement(String str, String str2) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeEmptyElement(String str, String str2, String str3) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeEndDocument() throws XMLStreamException {
        _finishDocument(false);
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeEndElement() throws XMLStreamException;

    public abstract void writeEndElement(QName qName) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeEntityRef(String str) throws XMLStreamException {
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        if (this.mCheckStructure && inPrologOrEpilog()) {
            reportNwfStructure("Trying to output an entity reference outside main element tree (in prolog or epilog)");
        }
        if (this.mVldContent == 0) {
            reportInvalidContent(9);
        }
        try {
            this.mWriter.writeEntityReference(str);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public abstract void writeFullEndElement() throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeNamespace(String str, String str2) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeProcessingInstruction(String str) throws XMLStreamException {
        writeProcessingInstruction(str, null);
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeProcessingInstruction(String str, String str2) throws XMLStreamException {
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        if (this.mVldContent == 0) {
            reportInvalidContent(3);
        }
        try {
            int iWritePI = this.mWriter.writePI(str, str2);
            if (iWritePI >= 0) {
                throw new XMLStreamException(q.d(iWritePI, "Illegal input: processing instruction content has embedded '?>' in it (index ", ")"));
            }
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeRaw(String str) throws XMLStreamException {
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        try {
            this.mWriter.writeRaw(str, 0, str.length());
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeRaw(String str, int i10, int i11) throws XMLStreamException {
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        try {
            this.mWriter.writeRaw(str, i10, i11);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeRaw(char[] cArr, int i10, int i11) throws XMLStreamException {
        this.mAnyOutput = true;
        if (this.mStartElementOpen) {
            closeStartElement(this.mEmptyElement);
        }
        try {
            this.mWriter.writeRaw(cArr, i10, i11);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeSpace(String str) throws XMLStreamException {
        writeRaw(str);
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeSpace(char[] cArr, int i10, int i11) throws XMLStreamException {
        writeRaw(cArr, i10, i11);
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeStartDocument() throws XMLStreamException {
        if (this.mEncoding == null) {
            this.mEncoding = "UTF-8";
        }
        writeStartDocument(this.mEncoding, "1.0");
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeStartDocument(String str) throws XMLStreamException {
        writeStartDocument(this.mEncoding, str);
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public void writeStartDocument(String str, String str2) throws XMLStreamException {
        doWriteStartDocument(str2, str, null);
    }

    @Override // org.codehaus.stax2.ri.Stax2WriterImpl, org.codehaus.stax2.XMLStreamWriter2
    public void writeStartDocument(String str, String str2, boolean z10) throws XMLStreamException {
        doWriteStartDocument(str, str2, z10 ? XmlConsts.XML_SA_YES : XmlConsts.XML_SA_NO);
    }

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeStartElement(String str) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeStartElement(String str, String str2) throws XMLStreamException;

    @Override // javax.xml.stream.XMLStreamWriter
    public abstract void writeStartElement(String str, String str2, String str3) throws XMLStreamException;

    public abstract void writeStartElement(StartElement startElement) throws XMLStreamException;
}
