package com.ctc.wstx.api;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface InvalidCharHandler {

    public static class FailingHandler implements InvalidCharHandler {
        public static final int SURR1_FIRST = 55296;
        public static final int SURR1_LAST = 56319;
        public static final int SURR2_FIRST = 56320;
        public static final int SURR2_LAST = 57343;
        private static final FailingHandler sInstance = new FailingHandler();

        public static FailingHandler getInstance() {
            return sInstance;
        }

        @Override // com.ctc.wstx.api.InvalidCharHandler
        public char convertInvalidChar(int i10) throws IOException {
            if (i10 == 0) {
                throw new IOException("Invalid null character in text to output");
            }
            if (i10 < 32 || (i10 >= 127 && i10 <= 159)) {
                throw new IOException("Invalid white space character (0x" + Integer.toHexString(i10) + ") in text to output (in xml 1.1, could output as a character entity)");
            }
            if (i10 > 1114111) {
                throw new IOException("Illegal unicode character point (0x" + Integer.toHexString(i10) + ") to output; max is 0x10FFFF as per RFC 3629");
            }
            if (i10 >= 55296 && i10 <= 57343) {
                throw new IOException("Illegal surrogate pair -- can only be output via character entities, which are not allowed in this content");
            }
            throw new IOException("Invalid XML character (0x" + Integer.toHexString(i10) + ") in text to output");
        }
    }

    public static class ReplacingHandler implements InvalidCharHandler {
        final char mReplacementChar;

        public ReplacingHandler(char c10) {
            this.mReplacementChar = c10;
        }

        @Override // com.ctc.wstx.api.InvalidCharHandler
        public char convertInvalidChar(int i10) throws IOException {
            return this.mReplacementChar;
        }
    }

    char convertInvalidChar(int i10) throws IOException;
}
