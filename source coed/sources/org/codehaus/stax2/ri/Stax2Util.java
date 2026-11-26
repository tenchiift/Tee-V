package org.codehaus.stax2.ri;

import androidx.appcompat.widget.q;
import androidx.mediarouter.media.x;
import javax.xml.stream.XMLStreamConstants;

/* JADX INFO: loaded from: classes.dex */
public final class Stax2Util implements XMLStreamConstants {

    public static final class ByteAggregator {
        static final int DEFAULT_BLOCK_ARRAY_SIZE = 100;
        private static final int INITIAL_BLOCK_SIZE = 500;
        private static final byte[] NO_BYTES = new byte[0];
        private int mBlockCount;
        private byte[][] mBlocks;
        private byte[] mSpareBlock;
        private int mTotalLen;

        public byte[] addFullBlock(byte[] bArr) {
            int length = bArr.length;
            byte[][] bArr2 = this.mBlocks;
            if (bArr2 == null) {
                this.mBlocks = new byte[100][];
            } else {
                int length2 = bArr2.length;
                if (this.mBlockCount >= length2) {
                    byte[][] bArr3 = new byte[length2 + length2][];
                    this.mBlocks = bArr3;
                    System.arraycopy(bArr2, 0, bArr3, 0, length2);
                }
            }
            byte[][] bArr4 = this.mBlocks;
            int i10 = this.mBlockCount;
            bArr4[i10] = bArr;
            this.mBlockCount = i10 + 1;
            int i11 = this.mTotalLen + length;
            this.mTotalLen = i11;
            return new byte[Math.max(i11 >> 1, 1000)];
        }

        public byte[] aggregateAll(byte[] bArr, int i10) {
            int i11;
            int i12 = this.mTotalLen + i10;
            if (i12 == 0) {
                return NO_BYTES;
            }
            byte[] bArr2 = new byte[i12];
            if (this.mBlocks != null) {
                i11 = 0;
                for (int i13 = 0; i13 < this.mBlockCount; i13++) {
                    byte[] bArr3 = this.mBlocks[i13];
                    int length = bArr3.length;
                    System.arraycopy(bArr3, 0, bArr2, i11, length);
                    i11 += length;
                }
            } else {
                i11 = 0;
            }
            System.arraycopy(bArr, 0, bArr2, i11, i10);
            this.mSpareBlock = bArr;
            int i14 = i11 + i10;
            if (i14 == i12) {
                return bArr2;
            }
            throw new RuntimeException(x.c("Internal error: total len assumed to be ", i12, ", copied ", i14, " bytes"));
        }

        public byte[] startAggregation() {
            this.mTotalLen = 0;
            this.mBlockCount = 0;
            byte[] bArr = this.mSpareBlock;
            if (bArr == null) {
                return new byte[500];
            }
            this.mSpareBlock = null;
            return bArr;
        }
    }

    public static final class TextBuffer {
        private String mText = null;
        private StringBuffer mBuilder = null;

        public void append(String str) {
            int length = str.length();
            if (length > 0) {
                String str2 = this.mText;
                if (str2 != null) {
                    StringBuffer stringBuffer = new StringBuffer(str2.length() + length);
                    this.mBuilder = stringBuffer;
                    stringBuffer.append(this.mText);
                    this.mText = null;
                }
                StringBuffer stringBuffer2 = this.mBuilder;
                if (stringBuffer2 != null) {
                    stringBuffer2.append(str);
                } else {
                    this.mText = str;
                }
            }
        }

        public String get() {
            String str = this.mText;
            if (str != null) {
                return str;
            }
            StringBuffer stringBuffer = this.mBuilder;
            return stringBuffer != null ? stringBuffer.toString() : "";
        }

        public boolean isEmpty() {
            return this.mText == null && this.mBuilder == null;
        }

        public void reset() {
            this.mText = null;
            this.mBuilder = null;
        }
    }

    private Stax2Util() {
    }

    private static final boolean _isSpace(char c10) {
        return c10 <= ' ';
    }

    public static String eventTypeDesc(int i10) {
        switch (i10) {
            case 1:
                return "START_ELEMENT";
            case 2:
                return "END_ELEMENT";
            case 3:
                return "PROCESSING_INSTRUCTION";
            case 4:
                return "CHARACTERS";
            case 5:
                return "COMMENT";
            case 6:
                return "SPACE";
            case 7:
                return "START_DOCUMENT";
            case 8:
                return "END_DOCUMENT";
            case 9:
                return "ENTITY_REFERENCE";
            case 10:
            default:
                return q.d(i10, "[", "]");
            case 11:
                return "DTD";
            case 12:
                return "CDATA";
        }
    }

    public static String trimSpaces(String str) {
        int length = str.length();
        int i10 = 0;
        while (i10 < length) {
            if (!_isSpace(str.charAt(i10))) {
                int i11 = length - 1;
                if (!_isSpace(str.charAt(i11))) {
                    return i10 == 0 ? str : str.substring(i10);
                }
                while (true) {
                    int i12 = i11 - 1;
                    if (i12 <= i10 || !_isSpace(str.charAt(i12))) {
                        break;
                    }
                    i11 = i12;
                }
                return str.substring(i10, i11);
            }
            i10++;
        }
        return null;
    }
}
