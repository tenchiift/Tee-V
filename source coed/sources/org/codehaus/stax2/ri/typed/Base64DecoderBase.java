package org.codehaus.stax2.ri.typed;

import a9.b;
import org.codehaus.stax2.ri.Stax2Util;
import org.codehaus.stax2.typed.Base64Variant;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: loaded from: classes.dex */
public abstract class Base64DecoderBase {
    static final int INT_SPACE = 32;
    static final int STATE_INITIAL = 0;
    static final int STATE_OUTPUT_1 = 6;
    static final int STATE_OUTPUT_2 = 5;
    static final int STATE_OUTPUT_3 = 4;
    static final int STATE_VALID_1 = 1;
    static final int STATE_VALID_2 = 2;
    static final int STATE_VALID_2_AND_PADDING = 7;
    static final int STATE_VALID_3 = 3;
    int _decodedData;
    Base64Variant _variant;
    int _state = 0;
    Stax2Util.ByteAggregator _byteAggr = null;

    public abstract int decode(byte[] bArr, int i10, int i11) throws IllegalArgumentException;

    public byte[] decodeCompletely() {
        Stax2Util.ByteAggregator byteAggregator = getByteAggregator();
        byte[] bArrStartAggregation = byteAggregator.startAggregation();
        while (true) {
            int length = bArrStartAggregation.length;
            int i10 = 0;
            do {
                int iDecode = decode(bArrStartAggregation, i10, length);
                if (iDecode < 1) {
                    int iEndOfContent = endOfContent();
                    if (iEndOfContent < 0) {
                        throw new IllegalArgumentException("Incomplete base64 triplet at the end of decoded content");
                    }
                    if (iEndOfContent <= 0) {
                        return byteAggregator.aggregateAll(bArrStartAggregation, i10);
                    }
                } else {
                    i10 += iDecode;
                    length -= iDecode;
                }
            } while (length > 0);
            bArrStartAggregation = byteAggregator.addFullBlock(bArrStartAggregation);
        }
    }

    public int endOfContent() {
        int i10 = this._state;
        if (i10 == 0 || i10 == 4 || i10 == 5 || i10 == 6) {
            return 0;
        }
        if (this._variant.usesPadding()) {
            return -1;
        }
        int i11 = this._state;
        if (i11 == 2) {
            this._state = 6;
            this._decodedData >>= 4;
            return 1;
        }
        if (i11 != 3) {
            return -1;
        }
        this._decodedData >>= 2;
        this._state = 5;
        return 2;
    }

    public Stax2Util.ByteAggregator getByteAggregator() {
        if (this._byteAggr == null) {
            this._byteAggr = new Stax2Util.ByteAggregator();
        }
        return this._byteAggr;
    }

    public boolean hasData() {
        int i10 = this._state;
        return i10 >= 4 && i10 <= 6;
    }

    public IllegalArgumentException reportInvalidChar(char c10, int i10) throws IllegalArgumentException {
        return reportInvalidChar(c10, i10, null);
    }

    public IllegalArgumentException reportInvalidChar(char c10, int i10, String str) throws IllegalArgumentException {
        String strC;
        if (c10 <= ' ') {
            strC = "Illegal white space character (code 0x" + Integer.toHexString(c10) + ") as character #" + (i10 + 1) + " of 4-char base64 unit: can only used between units";
        } else if (this._variant.usesPaddingChar(c10)) {
            strC = "Unexpected padding character ('" + this._variant.getPaddingChar() + "') as character #" + (i10 + 1) + " of 4-char base64 unit: padding only legal as 3rd or 4th character";
        } else if (!Character.isDefined(c10) || Character.isISOControl(c10)) {
            strC = "Illegal character (code 0x" + Integer.toHexString(c10) + ") in base64 content";
        } else {
            strC = "Illegal character '" + c10 + "' (code 0x" + Integer.toHexString(c10) + ") in base64 content";
        }
        if (str != null) {
            strC = b.c(strC, ": ", str);
        }
        return new IllegalArgumentException(strC);
    }
}
