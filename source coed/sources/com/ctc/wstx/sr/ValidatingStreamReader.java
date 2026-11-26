package com.ctc.wstx.sr;

import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.ctc.wstx.cfg.ParsingErrorMsgs;
import com.ctc.wstx.dtd.DTDId;
import com.ctc.wstx.dtd.DTDSubset;
import com.ctc.wstx.dtd.DTDValidatorBase;
import com.ctc.wstx.dtd.FullDTDReader;
import com.ctc.wstx.io.BranchingReaderSource;
import com.ctc.wstx.io.DefaultInputResolver;
import com.ctc.wstx.io.InputBootstrapper;
import com.ctc.wstx.io.WstxInputSource;
import com.ctc.wstx.util.URLUtil;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.util.ArrayList;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.DTDValidationSchema;
import org.codehaus.stax2.validation.ValidationProblemHandler;
import org.codehaus.stax2.validation.XMLValidationProblem;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public class ValidatingStreamReader extends TypedStreamReader {
    static final String STAX_PROP_ENTITIES = "javax.xml.stream.entities";
    static final String STAX_PROP_NOTATIONS = "javax.xml.stream.notations";
    XMLValidator mAutoDtdValidator;
    DTDValidationSchema mDTD;
    boolean mDtdValidatorSet;
    protected ValidationProblemHandler mVldProbHandler;

    private ValidatingStreamReader(InputBootstrapper inputBootstrapper, BranchingReaderSource branchingReaderSource, ReaderCreator readerCreator, ReaderConfig readerConfig, InputElementStack inputElementStack, boolean z10) throws XMLStreamException {
        super(inputBootstrapper, branchingReaderSource, readerCreator, readerConfig, inputElementStack, z10);
        this.mDTD = null;
        this.mAutoDtdValidator = null;
        this.mDtdValidatorSet = false;
        this.mVldProbHandler = null;
    }

    public static ValidatingStreamReader createValidatingStreamReader(BranchingReaderSource branchingReaderSource, ReaderCreator readerCreator, ReaderConfig readerConfig, InputBootstrapper inputBootstrapper, boolean z10) throws XMLStreamException {
        return new ValidatingStreamReader(inputBootstrapper, branchingReaderSource, readerCreator, readerConfig, BasicStreamReader.createElementStack(readerConfig), z10);
    }

    private DTDSubset findCachedSubset(DTDId dTDId, DTDSubset dTDSubset) throws XMLStreamException {
        DTDSubset dTDSubsetFindCachedDTD = this.mOwner.findCachedDTD(dTDId);
        if (dTDSubsetFindCachedDTD == null) {
            return null;
        }
        if (dTDSubset == null || dTDSubsetFindCachedDTD.isReusableWith(dTDSubset)) {
            return dTDSubsetFindCachedDTD;
        }
        return null;
    }

    private DTDSubset findDtdExtSubset(String str, String str2, DTDSubset dTDSubset) throws XMLStreamException {
        DTDSubset dTDSubsetFindCachedSubset;
        boolean zHasConfigFlags = hasConfigFlags(65536);
        try {
            DTDId dTDIdConstructDtdId = constructDtdId(str, str2);
            if (zHasConfigFlags && (dTDSubsetFindCachedSubset = findCachedSubset(dTDIdConstructDtdId, dTDSubset)) != null) {
                return dTDSubsetFindCachedSubset;
            }
            WstxInputSource wstxInputSourceResolveEntity = null;
            if (str2 == null) {
                throwParseError("Can not resolve DTD with public id \"{0}\"; missing system identifier", this.mDtdPublicId, null);
            }
            try {
                int i10 = this.mDocXmlVersion;
                wstxInputSourceResolveEntity = DefaultInputResolver.resolveEntity(this.mInput, null, null, str, str2, this.mConfig.getDtdResolver(), this.mConfig, i10 == 0 ? 256 : i10);
            } catch (FileNotFoundException e10) {
                throwParseError("(was {0}) {1}", e10.getClass().getName(), e10.getMessage());
            } catch (IOException e11) {
                throwFromIOE(e11);
            }
            DTDSubset externalSubset = FullDTDReader.readExternalSubset(wstxInputSourceResolveEntity, this.mConfig, dTDSubset, hasConfigFlags(32), this.mDocXmlVersion);
            if (zHasConfigFlags && externalSubset.isCachable()) {
                this.mOwner.addCachedDTD(dTDIdConstructDtdId, externalSubset);
            }
            return externalSubset;
        } catch (IOException e12) {
            throw constructFromIOE(e12);
        }
    }

    private URI resolveExtSubsetPath(String str) throws IOException {
        WstxInputSource wstxInputSource = this.mInput;
        URL source = wstxInputSource == null ? null : wstxInputSource.getSource();
        if (source == null) {
            return URLUtil.uriFromSystemId(str);
        }
        URL urlUrlFromSystemId = URLUtil.urlFromSystemId(str, source);
        try {
            return new URI(urlUrlFromSystemId.toExternalForm());
        } catch (URISyntaxException e10) {
            throw new IOException("Failed to construct URI for external subset, URL = " + urlUrlFromSystemId.toExternalForm() + ": " + e10.getMessage());
        }
    }

    public DTDId constructDtdId(String str, String str2) throws IOException {
        int i10 = this.mConfigFlags & 2621473;
        URI uriResolveExtSubsetPath = (str2 == null || str2.length() == 0) ? null : resolveExtSubsetPath(str2);
        if ((this.mConfigFlags & InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID) != 0 && str != null && str.length() > 0) {
            return DTDId.construct(str, uriResolveExtSubsetPath, i10, this.mXml11);
        }
        if (uriResolveExtSubsetPath == null) {
            return null;
        }
        return DTDId.constructFromSystemId(uriResolveExtSubsetPath, i10, this.mXml11);
    }

    public DTDId constructDtdId(URI uri) throws IOException {
        return DTDId.constructFromSystemId(uri, this.mConfigFlags & 524321, this.mXml11);
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader
    public void finishDTD(boolean z10) throws XMLStreamException {
        DTDSubset dTDSubset;
        if (!hasConfigFlags(16)) {
            super.finishDTD(z10);
            return;
        }
        char nextChar = getNextChar(ParsingErrorMsgs.SUFFIX_IN_DTD);
        DTDValidatorBase dTDValidatorBase = null;
        if (nextChar == '[') {
            if (z10) {
                ((BranchingReaderSource) this.mInput).startBranch(this.mTextBuffer, this.mInputPtr, this.mNormalizeLFs);
            }
            try {
                DTDSubset internalSubset = FullDTDReader.readInternalSubset(this, this.mInput, this.mConfig, hasConfigFlags(32), this.mDocXmlVersion);
                if (z10) {
                    ((BranchingReaderSource) this.mInput).endBranch(this.mInputPtr - 1);
                }
                nextChar = getNextCharAfterWS(ParsingErrorMsgs.SUFFIX_IN_DTD_INTERNAL);
                dTDSubset = internalSubset;
            } catch (Throwable th2) {
                if (z10) {
                    ((BranchingReaderSource) this.mInput).endBranch(this.mInputPtr - 1);
                }
                throw th2;
            }
        } else {
            dTDSubset = null;
        }
        if (nextChar != '>') {
            throwUnexpectedChar(nextChar, "; expected '>' to finish DOCTYPE declaration.");
        }
        DTDValidationSchema dTDOverride = this.mConfig.getDTDOverride();
        this.mDTD = dTDOverride;
        if (dTDOverride == null) {
            String str = this.mDtdPublicId;
            DTDSubset dTDSubsetFindDtdExtSubset = (str == null && this.mDtdSystemId == null) ? null : findDtdExtSubset(str, this.mDtdSystemId, dTDSubset);
            if (dTDSubset == null) {
                this.mDTD = dTDSubsetFindDtdExtSubset;
            } else if (dTDSubsetFindDtdExtSubset == null) {
                this.mDTD = dTDSubset;
            } else {
                this.mDTD = dTDSubset.combineWithExternalSubset(this, dTDSubsetFindDtdExtSubset);
            }
        }
        DTDValidationSchema dTDValidationSchema = this.mDTD;
        if (dTDValidationSchema == null) {
            this.mGeneralEntities = null;
            return;
        }
        if (dTDValidationSchema instanceof DTDSubset) {
            this.mGeneralEntities = ((DTDSubset) dTDValidationSchema).getGeneralEntityMap();
        } else {
            _reportProblem(this.mConfig.getXMLReporter(), ErrorConsts.WT_DT_DECL, "Value to set for property 'org.codehaus.stax2.propDtdOverride' not a native Woodstox DTD implementation (but " + this.mDTD.getClass() + "): can not access full entity or notation information", null);
        }
        XMLValidator xMLValidatorCreateValidator = this.mDTD.createValidator(this.mElementStack);
        this.mAutoDtdValidator = xMLValidatorCreateValidator;
        this.mDtdValidatorSet = true;
        if (xMLValidatorCreateValidator instanceof DTDValidatorBase) {
            DTDValidatorBase dTDValidatorBase2 = (DTDValidatorBase) xMLValidatorCreateValidator;
            dTDValidatorBase2.setAttrValueNormalization(true);
            if (dTDValidatorBase2.hasNsDefaults()) {
                dTDValidatorBase = dTDValidatorBase2;
            }
        }
        this.mElementStack.setAutomaticDTDValidator(this.mAutoDtdValidator, dTDValidatorBase);
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader, org.codehaus.stax2.DTDInfo
    public Object getProcessedDTD() {
        return getProcessedDTDSchema();
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader, org.codehaus.stax2.DTDInfo
    public DTDValidationSchema getProcessedDTDSchema() {
        this.mConfig.getDTDOverride();
        return this.mDTD;
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader, javax.xml.stream.XMLStreamReader
    public Object getProperty(String str) {
        if (str.equals(STAX_PROP_ENTITIES)) {
            safeEnsureFinishToken();
            DTDValidationSchema dTDValidationSchema = this.mDTD;
            if (dTDValidationSchema == null || !(dTDValidationSchema instanceof DTDSubset)) {
                return null;
            }
            return new ArrayList(((DTDSubset) dTDValidationSchema).getGeneralEntityList());
        }
        if (!str.equals(STAX_PROP_NOTATIONS)) {
            return super.getProperty(str);
        }
        safeEnsureFinishToken();
        DTDValidationSchema dTDValidationSchema2 = this.mDTD;
        if (dTDValidationSchema2 == null || !(dTDValidationSchema2 instanceof DTDSubset)) {
            return null;
        }
        return new ArrayList(((DTDSubset) dTDValidationSchema2).getNotationList());
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader
    public void initValidation() throws XMLStreamException {
        if (!hasConfigFlags(32) || this.mDtdValidatorSet) {
            return;
        }
        reportProblem(null, ErrorConsts.WT_DT_DECL, ErrorConsts.W_MISSING_DTD, null, null);
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader
    public void reportInvalidContent(int i10) throws XMLStreamException {
        int i11 = this.mVldContent;
        if (i11 == 0) {
            reportValidationProblem(ErrorConsts.ERR_VLD_EMPTY, this.mElementStack.getTopElementDesc(), ErrorConsts.tokenTypeDesc(i10));
            return;
        }
        if (i11 == 1 || i11 == 2) {
            reportValidationProblem(ErrorConsts.ERR_VLD_NON_MIXED, this.mElementStack.getTopElementDesc(), null);
            return;
        }
        if (i11 == 3 || i11 == 4) {
            reportValidationProblem(ErrorConsts.ERR_VLD_ANY, this.mElementStack.getTopElementDesc(), ErrorConsts.tokenTypeDesc(i10));
            return;
        }
        throwParseError("Internal error: trying to report invalid content for " + i10);
    }

    @Override // com.ctc.wstx.sr.StreamScanner, com.ctc.wstx.sr.InputProblemReporter
    public void reportValidationProblem(XMLValidationProblem xMLValidationProblem) throws XMLStreamException {
        ValidationProblemHandler validationProblemHandler = this.mVldProbHandler;
        if (validationProblemHandler != null) {
            validationProblemHandler.reportProblem(xMLValidationProblem);
        } else {
            super.reportValidationProblem(xMLValidationProblem);
        }
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader, org.codehaus.stax2.validation.Validatable
    public ValidationProblemHandler setValidationProblemHandler(ValidationProblemHandler validationProblemHandler) {
        ValidationProblemHandler validationProblemHandler2 = this.mVldProbHandler;
        this.mVldProbHandler = validationProblemHandler;
        return validationProblemHandler2;
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader, org.codehaus.stax2.validation.Validatable
    public XMLValidator stopValidatingAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        return this.mElementStack.stopValidatingAgainst(xMLValidationSchema);
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader, org.codehaus.stax2.validation.Validatable
    public XMLValidator stopValidatingAgainst(XMLValidator xMLValidator) throws XMLStreamException {
        return this.mElementStack.stopValidatingAgainst(xMLValidator);
    }

    @Override // com.ctc.wstx.sr.BasicStreamReader, org.codehaus.stax2.validation.Validatable
    public XMLValidator validateAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        return this.mElementStack.validateAgainst(xMLValidationSchema);
    }
}
