package com.ctc.wstx.dtd;

import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.sr.InputProblemReporter;
import com.ctc.wstx.util.PrefixedName;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public final class DTDNmTokensAttr extends DTDAttribute {
    public DTDNmTokensAttr(PrefixedName prefixedName, DefaultAttrValue defaultAttrValue, int i10, boolean z10, boolean z11) {
        super(prefixedName, defaultAttrValue, i10, z10, z11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public DTDAttribute cloneWith(int i10) {
        return new DTDNmTokensAttr(this.mName, this.mDefValue, i10, this.mCfgNsAware, this.mCfgXml11);
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public int getValueType() {
        return 9;
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public String validate(DTDValidatorBase dTDValidatorBase, char[] cArr, int i10, int i11, boolean z10) throws XMLStreamException {
        while (i10 < i11 && WstxInputData.isSpaceChar(cArr[i10])) {
            i10++;
        }
        if (i10 >= i11) {
            return reportValidationProblem(dTDValidatorBase, "Empty NMTOKENS value");
        }
        if (!z10) {
            while (i10 < i11) {
                char c10 = cArr[i10];
                if (!WstxInputData.isSpaceChar(c10) && !WstxInputData.isNameChar(c10, this.mCfgNsAware, this.mCfgXml11)) {
                    return reportInvalidChar(dTDValidatorBase, c10, "not valid as NMTOKENS character");
                }
                i10++;
            }
            return null;
        }
        do {
            i11--;
            if (i11 <= i10) {
                break;
            }
        } while (WstxInputData.isSpaceChar(cArr[i11]));
        StringBuilder sb2 = null;
        while (i10 <= i11) {
            int i12 = i10;
            while (i12 <= i11) {
                char c11 = cArr[i12];
                if (WstxInputData.isSpaceChar(c11)) {
                    break;
                }
                if (!WstxInputData.isNameChar(c11, this.mCfgNsAware, this.mCfgXml11)) {
                    return reportInvalidChar(dTDValidatorBase, c11, "not valid as an NMTOKENS character");
                }
                i12++;
            }
            if (sb2 == null) {
                sb2 = new StringBuilder((i11 - i10) + 1);
            } else {
                sb2.append(' ');
            }
            sb2.append(cArr, i10, i12 - i10);
            i10 = i12 + 1;
            while (i10 <= i11 && WstxInputData.isSpaceChar(cArr[i10])) {
                i10++;
            }
        }
        if (sb2 == null) {
            return null;
        }
        return sb2.toString();
    }

    @Override // com.ctc.wstx.dtd.DTDAttribute
    public void validateDefault(InputProblemReporter inputProblemReporter, boolean z10) throws XMLStreamException {
        int i10;
        String value = this.mDefValue.getValue();
        int length = value.length();
        StringBuilder sb2 = null;
        int i11 = 0;
        int i12 = 0;
        loop0: while (i11 < length) {
            char cCharAt = value.charAt(i11);
            while (WstxInputData.isSpaceChar(cCharAt)) {
                i11++;
                if (i11 >= length) {
                    break loop0;
                } else {
                    cCharAt = value.charAt(i11);
                }
            }
            int i13 = i11 + 1;
            while (true) {
                i10 = i13 + 1;
                if (i10 >= length || WstxInputData.isSpaceChar(value.charAt(i10))) {
                    break;
                } else {
                    i13 = i10;
                }
            }
            i12++;
            String strSubstring = value.substring(i11, i10);
            int iFindIllegalNmtokenChar = WstxInputData.findIllegalNmtokenChar(strSubstring, this.mCfgNsAware, this.mCfgXml11);
            if (iFindIllegalNmtokenChar >= 0) {
                reportValidationProblem(inputProblemReporter, "Invalid default value '" + value + "'; character #" + iFindIllegalNmtokenChar + " (" + WstxInputData.getCharDesc(value.charAt(iFindIllegalNmtokenChar)) + ") not a valid NMTOKENS character");
            }
            if (z10) {
                if (sb2 == null) {
                    sb2 = new StringBuilder((i10 - i11) + 32);
                } else {
                    sb2.append(' ');
                }
                sb2.append(strSubstring);
            }
            i11 = i13 + 2;
        }
        if (i12 != 0) {
            if (sb2 != null) {
                this.mDefValue.setValue(sb2.toString());
            }
        } else {
            reportValidationProblem(inputProblemReporter, "Invalid default value '" + value + "'; empty String is not a valid NMTOKENS value");
        }
    }
}
