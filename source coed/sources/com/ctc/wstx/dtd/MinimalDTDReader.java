package com.ctc.wstx.dtd;

import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.ParsingErrorMsgs;
import com.ctc.wstx.ent.EntityDecl;
import com.ctc.wstx.io.WstxInputData;
import com.ctc.wstx.io.WstxInputSource;
import com.ctc.wstx.sr.StreamScanner;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;

/* JADX INFO: loaded from: classes.dex */
public class MinimalDTDReader extends StreamScanner {
    final boolean mIsExternal;

    private MinimalDTDReader(WstxInputSource wstxInputSource, ReaderConfig readerConfig) {
        this(wstxInputSource, readerConfig, false);
    }

    public MinimalDTDReader(WstxInputSource wstxInputSource, ReaderConfig readerConfig, boolean z10) {
        super(wstxInputSource, readerConfig, readerConfig.getDtdResolver());
        this.mIsExternal = z10;
        this.mCfgReplaceEntities = true;
    }

    private void skipDTDName() throws XMLStreamException {
        skipFullName(getNextChar(getErrorMsg()));
    }

    private void skipDeclaration(char c10) throws XMLStreamException {
        while (c10 != '>') {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                c10 = cArr[i10];
            } else {
                c10 = dtdNextFromCurr();
            }
            if (c10 == '\n' || c10 == '\r') {
                skipCRLF(c10);
            } else if (c10 == '\'' || c10 == '\"') {
                skipLiteral(c10);
            }
        }
    }

    public static void skipInternalSubset(WstxInputData wstxInputData, WstxInputSource wstxInputSource, ReaderConfig readerConfig) throws XMLStreamException {
        MinimalDTDReader minimalDTDReader = new MinimalDTDReader(wstxInputSource, readerConfig);
        minimalDTDReader.copyBufferStateFrom(wstxInputData);
        try {
            minimalDTDReader.skipInternalSubset();
        } finally {
            wstxInputData.copyBufferStateFrom(minimalDTDReader);
        }
    }

    private void skipLiteral(char c10) throws XMLStreamException {
        char cDtdNextFromCurr;
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                cDtdNextFromCurr = cArr[i10];
            } else {
                cDtdNextFromCurr = dtdNextFromCurr();
            }
            if (cDtdNextFromCurr == '\n' || cDtdNextFromCurr == '\r') {
                skipCRLF(cDtdNextFromCurr);
            } else if (cDtdNextFromCurr == c10) {
                return;
            }
        }
    }

    private void skipPE() throws XMLStreamException {
        char cDtdNextFromCurr;
        skipDTDName();
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            cDtdNextFromCurr = cArr[i10];
        } else {
            cDtdNextFromCurr = dtdNextFromCurr();
        }
        if (cDtdNextFromCurr != ';') {
            this.mInputPtr--;
        }
    }

    public char dtdNextChar() throws XMLStreamException {
        int i10 = this.mInputPtr;
        if (i10 >= this.mInputEnd) {
            return getNextChar(getErrorMsg());
        }
        char[] cArr = this.mInputBuffer;
        this.mInputPtr = i10 + 1;
        return cArr[i10];
    }

    public char dtdNextFromCurr() throws XMLStreamException {
        int i10 = this.mInputPtr;
        if (i10 >= this.mInputEnd) {
            return getNextCharFromCurrent(getErrorMsg());
        }
        char[] cArr = this.mInputBuffer;
        this.mInputPtr = i10 + 1;
        return cArr[i10];
    }

    public EntityDecl findEntity(String str) {
        return null;
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public EntityDecl findEntity(String str, Object obj) {
        throwIllegalCall();
        return null;
    }

    public String getErrorMsg() {
        return this.mIsExternal ? ParsingErrorMsgs.SUFFIX_IN_DTD_EXTERNAL : ParsingErrorMsgs.SUFFIX_IN_DTD_INTERNAL;
    }

    @Override // com.ctc.wstx.sr.StreamScanner, com.ctc.wstx.sr.InputProblemReporter
    public final Location getLocation() {
        return getStartLocation();
    }

    public char getNextSkippingPEs() throws XMLStreamException {
        char nextChar;
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                nextChar = cArr[i10];
            } else {
                nextChar = getNextChar(getErrorMsg());
            }
            if (nextChar != '%') {
                return nextChar;
            }
            skipPE();
        }
    }

    public char handleExpandedSurrogate(char c10, char c11) {
        return c10;
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public void handleIncompleteEntityProblem(WstxInputSource wstxInputSource) throws XMLStreamException {
    }

    @Override // com.ctc.wstx.sr.StreamScanner
    public void handleUndeclaredEntity(String str) throws XMLStreamException {
    }

    public void skipComment() throws XMLStreamException {
        char cDtdNextFromCurr;
        skipCommentContent();
        int i10 = this.mInputPtr;
        if (i10 < this.mInputEnd) {
            char[] cArr = this.mInputBuffer;
            this.mInputPtr = i10 + 1;
            cDtdNextFromCurr = cArr[i10];
        } else {
            cDtdNextFromCurr = dtdNextFromCurr();
        }
        if (cDtdNextFromCurr != '>') {
            throwParseError("String '--' not allowed in comment (missing '>'?)");
        }
    }

    public void skipCommentContent() throws XMLStreamException {
        char cDtdNextFromCurr;
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                cDtdNextFromCurr = cArr[i10];
            } else {
                cDtdNextFromCurr = dtdNextFromCurr();
            }
            if (cDtdNextFromCurr == '-') {
                int i11 = this.mInputPtr;
                if (i11 < this.mInputEnd) {
                    char[] cArr2 = this.mInputBuffer;
                    this.mInputPtr = i11 + 1;
                    cDtdNextFromCurr = cArr2[i11];
                } else {
                    cDtdNextFromCurr = dtdNextFromCurr();
                }
                if (cDtdNextFromCurr == '-') {
                    return;
                }
            }
            if (cDtdNextFromCurr == '\n' || cDtdNextFromCurr == '\r') {
                skipCRLF(cDtdNextFromCurr);
            }
        }
    }

    public void skipInternalSubset() throws XMLStreamException {
        while (true) {
            int nextAfterWS = getNextAfterWS();
            if (nextAfterWS < 0) {
                throwUnexpectedEOF(ParsingErrorMsgs.SUFFIX_IN_DTD_INTERNAL);
            }
            if (nextAfterWS == 37) {
                skipPE();
            } else if (nextAfterWS == 60) {
                char nextSkippingPEs = getNextSkippingPEs();
                if (nextSkippingPEs == '?') {
                    skipPI();
                } else if (nextSkippingPEs == '!') {
                    char nextSkippingPEs2 = getNextSkippingPEs();
                    if (nextSkippingPEs2 != '[') {
                        if (nextSkippingPEs2 == '-') {
                            skipComment();
                        } else if (nextSkippingPEs2 < 'A' || nextSkippingPEs2 > 'Z') {
                            skipDeclaration(nextSkippingPEs2);
                        } else {
                            skipDeclaration(nextSkippingPEs2);
                        }
                    }
                } else {
                    this.mInputPtr--;
                }
            } else if (nextAfterWS == 93) {
                break;
            } else {
                throwUnexpectedChar(nextAfterWS, " in internal DTD subset; expected a '<' to start a directive, or \"]>\" to end internal subset.");
            }
        }
        if (this.mInput != this.mRootInput) {
            throwParseError("Encountered int. subset end marker ']]>' in an expanded entity; has to be at main level.");
        }
    }

    public void skipPI() throws XMLStreamException {
        char cDtdNextFromCurr;
        while (true) {
            int i10 = this.mInputPtr;
            if (i10 < this.mInputEnd) {
                char[] cArr = this.mInputBuffer;
                this.mInputPtr = i10 + 1;
                cDtdNextFromCurr = cArr[i10];
            } else {
                cDtdNextFromCurr = dtdNextFromCurr();
            }
            if (cDtdNextFromCurr == '?') {
                do {
                    int i11 = this.mInputPtr;
                    if (i11 < this.mInputEnd) {
                        char[] cArr2 = this.mInputBuffer;
                        this.mInputPtr = i11 + 1;
                        cDtdNextFromCurr = cArr2[i11];
                    } else {
                        cDtdNextFromCurr = dtdNextFromCurr();
                    }
                } while (cDtdNextFromCurr == '?');
                if (cDtdNextFromCurr == '>') {
                    return;
                }
            }
            if (cDtdNextFromCurr == '\n' || cDtdNextFromCurr == '\r') {
                skipCRLF(cDtdNextFromCurr);
            }
        }
    }

    public void throwIllegalCall() throws Error {
        throw new IllegalStateException("Internal error: this method should never be called");
    }
}
