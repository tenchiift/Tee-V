package com.ctc.wstx.io;

import androidx.mediarouter.media.x;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ErrorConsts;
import com.ctc.wstx.cfg.XmlConsts;
import com.ctc.wstx.exc.WstxException;
import com.ctc.wstx.exc.WstxParsingException;
import com.ctc.wstx.exc.WstxUnexpectedCharException;
import java.io.IOException;
import java.io.Reader;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public abstract class InputBootstrapper {
    public static final byte BYTE_CR = 13;
    public static final byte BYTE_LF = 10;
    public static final byte BYTE_NULL = 0;
    public static final byte CHAR_CR = 13;
    public static final byte CHAR_LF = 10;
    public static final char CHAR_NEL = 133;
    public static final char CHAR_NULL = 0;
    public static final char CHAR_SPACE = ' ';
    protected static final String ERR_XMLDECL_END_MARKER = "; expected \"?>\" end marker";
    protected static final String ERR_XMLDECL_EXP_ATTRVAL = "; expected a quote character enclosing value for ";
    protected static final String ERR_XMLDECL_EXP_EQ = "; expected '=' after ";
    protected static final String ERR_XMLDECL_EXP_SPACE = "; expected a white space";
    protected static final String ERR_XMLDECL_KW_ENCODING = "; expected keyword 'encoding'";
    protected static final String ERR_XMLDECL_KW_STANDALONE = "; expected keyword 'standalone'";
    protected static final String ERR_XMLDECL_KW_VERSION = "; expected keyword 'version'";
    protected String mFoundEncoding;
    protected final String mPublicId;
    protected String mStandalone;
    protected final SystemId mSystemId;
    protected int mInputProcessed = 0;
    protected int mInputRow = 1;
    protected int mInputRowStart = 0;
    protected int mDeclaredXmlVersion = 0;
    protected boolean mXml11Handling = false;
    protected final char[] mKeywordBuffer = new char[60];

    public InputBootstrapper(String str, SystemId systemId) {
        this.mPublicId = str;
        this.mSystemId = systemId;
    }

    private final int getWsOrChar(int i10) throws WstxException, IOException {
        int next = getNext();
        if (next == i10) {
            return next;
        }
        if (next > 32) {
            reportUnexpectedChar(next, "; expected either '" + ((char) i10) + "' or white space");
        }
        if (next == 10 || next == 13) {
            pushback();
        }
        return getNextAfterWs(false);
    }

    private final int handleEq(String str) throws WstxException, IOException {
        int nextAfterWs = getNextAfterWs(false);
        if (nextAfterWs != 61) {
            reportUnexpectedChar(nextAfterWs, "; expected '=' after '" + str + "'");
        }
        int nextAfterWs2 = getNextAfterWs(false);
        if (nextAfterWs2 != 34 && nextAfterWs2 != 39) {
            reportUnexpectedChar(nextAfterWs2, "; expected a quote character enclosing value for '" + str + "'");
        }
        return nextAfterWs2;
    }

    private final String readXmlEncoding() throws WstxException, IOException {
        int iCheckKeyword = checkKeyword(XmlConsts.XML_DECL_KW_ENCODING);
        if (iCheckKeyword != 0) {
            reportUnexpectedChar(iCheckKeyword, XmlConsts.XML_DECL_KW_ENCODING);
        }
        int quotedValue = readQuotedValue(this.mKeywordBuffer, handleEq(XmlConsts.XML_DECL_KW_ENCODING));
        if (quotedValue == 0) {
            reportPseudoAttrProblem(XmlConsts.XML_DECL_KW_ENCODING, null, null, null);
        }
        return quotedValue < 0 ? new String(this.mKeywordBuffer) : new String(this.mKeywordBuffer, 0, quotedValue);
    }

    private final String readXmlStandalone() throws WstxException, IOException {
        String strC;
        int iCheckKeyword = checkKeyword("standalone");
        if (iCheckKeyword != 0) {
            reportUnexpectedChar(iCheckKeyword, "standalone");
        }
        int quotedValue = readQuotedValue(this.mKeywordBuffer, handleEq("standalone"));
        if (quotedValue == 2) {
            char[] cArr = this.mKeywordBuffer;
            if (cArr[0] == 'n' && cArr[1] == 'o') {
                return XmlConsts.XML_SA_NO;
            }
        } else if (quotedValue == 3) {
            char[] cArr2 = this.mKeywordBuffer;
            if (cArr2[0] == 'y' && cArr2[1] == 'e' && cArr2[2] == 's') {
                return XmlConsts.XML_SA_YES;
            }
        }
        if (quotedValue < 0) {
            strC = a0.a.c(new StringBuilder("'"), new String(this.mKeywordBuffer), "[..]'");
        } else {
            strC = quotedValue == 0 ? "<empty>" : a0.a.c(new StringBuilder("'"), new String(this.mKeywordBuffer, 0, quotedValue), "'");
        }
        reportPseudoAttrProblem("standalone", strC, XmlConsts.XML_SA_YES, XmlConsts.XML_SA_NO);
        return strC;
    }

    private final int readXmlVersion() throws WstxException, IOException {
        String strC;
        int iCheckKeyword = checkKeyword("version");
        if (iCheckKeyword != 0) {
            reportUnexpectedChar(iCheckKeyword, "version");
        }
        int quotedValue = readQuotedValue(this.mKeywordBuffer, handleEq("version"));
        if (quotedValue == 3) {
            char[] cArr = this.mKeywordBuffer;
            if (cArr[0] == '1' && cArr[1] == '.') {
                char c10 = cArr[2];
                if (c10 == '0') {
                    return 256;
                }
                if (c10 == '1') {
                    return XmlConsts.XML_V_11;
                }
            }
        }
        if (quotedValue < 0) {
            strC = a0.a.c(new StringBuilder("'"), new String(this.mKeywordBuffer), "[..]'");
        } else {
            strC = quotedValue == 0 ? "<empty>" : a0.a.c(new StringBuilder("'"), new String(this.mKeywordBuffer, 0, quotedValue), "'");
        }
        reportPseudoAttrProblem("version", strC, "1.0", XmlConsts.XML_V_11_STR);
        return 0;
    }

    private final void reportPseudoAttrProblem(String str, String str2, String str3, String str4) throws WstxException {
        String strD = str3 == null ? "" : x.d("; expected \"", str3, "\" or \"", str4, "\"");
        if (str2 != null && str2.length() != 0) {
            throw new WstxParsingException(x.d("Invalid XML pseudo-attribute '", str, "' value ", str2, strD), getLocation());
        }
        throw new WstxParsingException(a9.a.e("Missing XML pseudo-attribute '", str, "' value", strD), getLocation());
    }

    public abstract Reader bootstrapInput(ReaderConfig readerConfig, boolean z10, int i10) throws XMLStreamException, IOException;

    public abstract int checkKeyword(String str) throws WstxException, IOException;

    public boolean declaredXml11() {
        return this.mDeclaredXmlVersion == 272;
    }

    public String getDeclaredEncoding() {
        return this.mFoundEncoding;
    }

    public int getDeclaredVersion() {
        return this.mDeclaredXmlVersion;
    }

    public abstract int getInputColumn();

    public abstract String getInputEncoding();

    public int getInputRow() {
        return this.mInputRow;
    }

    public abstract int getInputTotal();

    public abstract Location getLocation();

    public abstract int getNext() throws WstxException, IOException;

    public abstract int getNextAfterWs(boolean z10) throws WstxException, IOException;

    public String getPublicId() {
        return this.mPublicId;
    }

    public String getStandalone() {
        return this.mStandalone;
    }

    public SystemId getSystemId() {
        return this.mSystemId;
    }

    public void initFrom(InputBootstrapper inputBootstrapper) {
        this.mInputProcessed = inputBootstrapper.mInputProcessed;
        this.mInputRow = inputBootstrapper.mInputRow;
        this.mInputRowStart = inputBootstrapper.mInputRowStart;
        this.mDeclaredXmlVersion = inputBootstrapper.mDeclaredXmlVersion;
        this.mFoundEncoding = inputBootstrapper.mFoundEncoding;
        this.mStandalone = inputBootstrapper.mStandalone;
        this.mXml11Handling = inputBootstrapper.mXml11Handling;
    }

    public abstract void pushback();

    public abstract int readQuotedValue(char[] cArr, int i10) throws WstxException, IOException;

    public void readXmlDecl(boolean z10, int i10) throws WstxException, IOException {
        int nextAfterWs = getNextAfterWs(false);
        if (nextAfterWs == 118) {
            this.mDeclaredXmlVersion = readXmlVersion();
            nextAfterWs = getWsOrChar(63);
        } else if (z10) {
            reportUnexpectedChar(nextAfterWs, ERR_XMLDECL_KW_VERSION);
        }
        boolean z11 = this.mDeclaredXmlVersion == 272;
        if (i10 != 0) {
            boolean z12 = 272 == i10;
            this.mXml11Handling = z12;
            if (z11 && !z12) {
                reportXmlProblem(ErrorConsts.ERR_XML_10_VS_11);
            }
        } else {
            this.mXml11Handling = z11;
        }
        if (nextAfterWs == 101) {
            this.mFoundEncoding = readXmlEncoding();
            nextAfterWs = getWsOrChar(63);
        } else if (!z10) {
            reportUnexpectedChar(nextAfterWs, ERR_XMLDECL_KW_ENCODING);
        }
        if (z10 && nextAfterWs == 115) {
            this.mStandalone = readXmlStandalone();
            nextAfterWs = getWsOrChar(63);
        }
        if (nextAfterWs != 63) {
            reportUnexpectedChar(nextAfterWs, ERR_XMLDECL_END_MARKER);
        }
        int next = getNext();
        if (next != 62) {
            reportUnexpectedChar(next, ERR_XMLDECL_END_MARKER);
        }
    }

    public void reportNull() throws WstxException {
        throw new WstxException("Illegal null byte in input stream", getLocation());
    }

    public void reportUnexpectedChar(int i10, String str) throws WstxException {
        String str2;
        char c10 = (char) i10;
        if (Character.isISOControl(c10)) {
            str2 = "Unexpected character (CTRL-CHAR, code " + i10 + ")" + str;
        } else {
            str2 = "Unexpected character '" + c10 + "' (code " + i10 + ")" + str;
        }
        throw new WstxUnexpectedCharException(str2, getLocation(), c10);
    }

    public void reportXmlProblem(String str) throws WstxException {
        throw new WstxParsingException(str, getLocation());
    }
}
