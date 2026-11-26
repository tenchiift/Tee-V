package com.ctc.wstx.dtd;

import androidx.appcompat.app.r;
import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.shaded.msv_core.scanner.dtd.DTDParser;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.PrefixedName;
import com.ctc.wstx.util.StringUtil;
import com.ctc.wstx.util.WordResolver;
import java.util.Map;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.ValidationContext;
import org.codehaus.stax2.validation.XMLValidator;

/* JADX INFO: loaded from: classes.dex */
public abstract class DTDAttribute {
    static final char CHAR_SPACE = ' ';
    public static final int TYPE_CDATA = 0;
    public static final int TYPE_ENTITIES = 6;
    public static final int TYPE_ENTITY = 5;
    public static final int TYPE_ENUMERATED = 1;
    public static final int TYPE_ID = 2;
    public static final int TYPE_IDREF = 3;
    public static final int TYPE_IDREFS = 4;
    public static final int TYPE_NMTOKEN = 8;
    public static final int TYPE_NMTOKENS = 9;
    public static final int TYPE_NOTATION = 7;
    static final String[] sTypes = {"CDATA", "ENUMERATED", DTDParser.TYPE_ID, DTDParser.TYPE_IDREF, DTDParser.TYPE_IDREFS, DTDParser.TYPE_ENTITY, DTDParser.TYPE_ENTITIES, DTDParser.TYPE_NOTATION, DTDParser.TYPE_NMTOKEN, DTDParser.TYPE_NMTOKENS};
    protected final boolean mCfgNsAware;
    protected final boolean mCfgXml11;
    protected final DefaultAttrValue mDefValue;
    protected final PrefixedName mName;
    protected final int mSpecialIndex;

    public DTDAttribute(PrefixedName prefixedName, DefaultAttrValue defaultAttrValue, int i10, boolean z10, boolean z11) {
        this.mName = prefixedName;
        this.mDefValue = defaultAttrValue;
        this.mSpecialIndex = i10;
        this.mCfgNsAware = z10;
        this.mCfgXml11 = z11;
    }

    public void checkEntity(InputProblemReporter inputProblemReporter, String str, EntityDecl entityDecl) throws XMLStreamException {
        if (entityDecl == null) {
            inputProblemReporter.reportValidationProblem("Referenced entity '" + str + "' not defined");
            return;
        }
        if (entityDecl.isParsed()) {
            inputProblemReporter.reportValidationProblem("Referenced entity '" + str + "' is not an unparsed entity");
        }
    }

    public abstract DTDAttribute cloneWith(int i10);

    public EntityDecl findEntityDecl(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11) throws XMLStreamException {
        Map<String, EntityDecl> entityMap = dTDValidatorBase.getEntityMap();
        String str = new String(cArr, i10, i11);
        EntityDecl entityDecl = entityMap.get(str);
        if (entityDecl == null) {
            reportValidationProblem(dTDValidatorBase, "Referenced entity '" + str + "' not defined");
            return entityDecl;
        }
        if (entityDecl.isParsed()) {
            reportValidationProblem(dTDValidatorBase, "Referenced entity '" + str + "' is not an unparsed entity");
        }
        return entityDecl;
    }

    public final String getDefaultValue(ValidationContext validationContext, XMLValidator xMLValidator) throws XMLStreamException {
        String valueIfOk = this.mDefValue.getValueIfOk();
        if (valueIfOk != null) {
            return valueIfOk;
        }
        this.mDefValue.reportUndeclared(validationContext, xMLValidator);
        return this.mDefValue.getValue();
    }

    public final PrefixedName getName() {
        return this.mName;
    }

    public final int getSpecialIndex() {
        return this.mSpecialIndex;
    }

    public int getValueType() {
        return 0;
    }

    public String getValueTypeString() {
        return sTypes[getValueType()];
    }

    public final boolean hasDefaultValue() {
        return this.mDefValue.hasDefaultValue();
    }

    public final boolean isFixed() {
        return this.mDefValue.isFixed();
    }

    public final boolean isRequired() {
        return this.mDefValue.isRequired();
    }

    public final boolean isSpecial() {
        return this.mDefValue.isSpecial();
    }

    public final boolean needsValidation() {
        return getValueType() != 0;
    }

    public String normalize(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11) {
        return StringUtil.normalizeSpaces(cArr, i10, i11);
    }

    public void normalizeDefault() {
        String value = this.mDefValue.getValue();
        if (value.length() > 0) {
            char[] charArray = value.toCharArray();
            String strNormalizeSpaces = StringUtil.normalizeSpaces(charArray, 0, charArray.length);
            if (strNormalizeSpaces != null) {
                this.mDefValue.setValue(strNormalizeSpaces);
            }
        }
    }

    public String reportInvalidChar(DTDValidatorBase dTDValidatorBase, char c10, String str) throws XMLStreamException {
        reportValidationProblem(dTDValidatorBase, "Invalid character " + WstxInputData.getCharDesc(c10) + ": " + str);
        return null;
    }

    public String reportValidationProblem(DTDValidatorBase dTDValidatorBase, String str) throws XMLStreamException {
        dTDValidatorBase.reportValidationProblem("Attribute '" + this.mName + "': " + str);
        return null;
    }

    public String reportValidationProblem(InputProblemReporter inputProblemReporter, String str) throws XMLStreamException {
        inputProblemReporter.reportValidationProblem("Attribute definition '" + this.mName + "': " + str);
        return null;
    }

    public final String toString() {
        return this.mName.toString();
    }

    public boolean typeIsId() {
        return false;
    }

    public boolean typeIsNotation() {
        return false;
    }

    public String validate(DTDValidatorBase dTDValidatorBase, String str, boolean z10) throws XMLStreamException {
        int length = str.length();
        char[] tempAttrValueBuffer = dTDValidatorBase.getTempAttrValueBuffer(str.length());
        if (length > 0) {
            str.getChars(0, length, tempAttrValueBuffer, 0);
        }
        return validate(dTDValidatorBase, tempAttrValueBuffer, 0, length, z10);
    }

    public abstract String validate(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException;

    public abstract void validateDefault(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException;

    public String validateDefaultName(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        String value = this.mDefValue.getValue();
        String strTrim = value.trim();
        if (strTrim.length() == 0) {
            reportValidationProblem(inputProblemReporter, "Invalid default value '" + strTrim + "'; empty String is not a valid name");
        }
        int iFindIllegalNameChar = WstxInputData.findIllegalNameChar(strTrim, this.mCfgNsAware, this.mCfgXml11);
        if (iFindIllegalNameChar >= 0) {
            if (iFindIllegalNameChar == 0) {
                StringBuilder sbB = r.b("Invalid default value '", strTrim, "'; character ");
                sbB.append(WstxInputData.getCharDesc(strTrim.charAt(0)));
                sbB.append(") not valid first character of a name");
                reportValidationProblem(inputProblemReporter, sbB.toString());
            } else {
                reportValidationProblem(inputProblemReporter, "Invalid default value '" + strTrim + "'; character #" + iFindIllegalNameChar + " (" + WstxInputData.getCharDesc(strTrim.charAt(iFindIllegalNameChar)) + ") not valid name character");
            }
        }
        return z10 ? strTrim : value;
    }

    public String validateDefaultNames(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        String strTrim = this.mDefValue.getValue().trim();
        int length = strTrim.length();
        StringBuilder sb2 = null;
        int i10 = 0;
        int i11 = 0;
        loop0: while (i10 < length) {
            char cCharAt = strTrim.charAt(i10);
            while (WstxInputData.isSpaceChar(cCharAt)) {
                i10++;
                if (i10 >= length) {
                    break loop0;
                }
                cCharAt = strTrim.charAt(i10);
            }
            int i12 = i10 + 1;
            while (i12 < length && !WstxInputData.isSpaceChar(strTrim.charAt(i12))) {
                i12++;
            }
            String strSubstring = strTrim.substring(i10, i12);
            int iFindIllegalNameChar = WstxInputData.findIllegalNameChar(strSubstring, this.mCfgNsAware, this.mCfgXml11);
            if (iFindIllegalNameChar >= 0) {
                if (iFindIllegalNameChar == 0) {
                    StringBuilder sbB = r.b("Invalid default value '", strTrim, "'; character ");
                    sbB.append(WstxInputData.getCharDesc(strTrim.charAt(i10)));
                    sbB.append(") not valid first character of a name token");
                    reportValidationProblem(inputProblemReporter, sbB.toString());
                } else {
                    StringBuilder sbB2 = r.b("Invalid default value '", strTrim, "'; character ");
                    sbB2.append(WstxInputData.getCharDesc(cCharAt));
                    sbB2.append(") not a valid name character");
                    reportValidationProblem(inputProblemReporter, sbB2.toString());
                }
            }
            i11++;
            if (z10) {
                if (sb2 == null) {
                    sb2 = new StringBuilder((i12 - i10) + 32);
                } else {
                    sb2.append(' ');
                }
                sb2.append(strSubstring);
            }
            i10 = i12 + 1;
        }
        if (i11 != 0) {
            return sb2 != null ? sb2.toString() : strTrim;
        }
        return reportValidationProblem(inputProblemReporter, "Invalid default value '" + strTrim + "'; empty String is not a valid name value");
    }

    public String validateDefaultNmToken(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        String value = this.mDefValue.getValue();
        String strTrim = value.trim();
        if (strTrim.length() == 0) {
            reportValidationProblem(inputProblemReporter, "Invalid default value '" + strTrim + "'; empty String is not a valid NMTOKEN");
        }
        int iFindIllegalNmtokenChar = WstxInputData.findIllegalNmtokenChar(strTrim, this.mCfgNsAware, this.mCfgXml11);
        if (iFindIllegalNmtokenChar >= 0) {
            reportValidationProblem(inputProblemReporter, "Invalid default value '" + strTrim + "'; character #" + iFindIllegalNmtokenChar + " (" + WstxInputData.getCharDesc(strTrim.charAt(iFindIllegalNmtokenChar)) + ") not valid NMTOKEN character");
        }
        return z10 ? strTrim : value;
    }

    public String validateEnumValue(char[] cArr, int i10, int i11, boolean z10, WordResolver wordResolver) {
        if (z10) {
            while (i10 < i11 && cArr[i10] <= ' ') {
                i10++;
            }
            while (true) {
                int i12 = i11 - 1;
                if (i12 <= i10 || cArr[i12] > ' ') {
                    break;
                }
                i11 = i12;
            }
        }
        if (i10 >= i11) {
            return null;
        }
        return wordResolver.find(cArr, i10, i11);
    }
}
