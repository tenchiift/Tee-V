package org.codehaus.stax2.ri.typed;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.codehaus.stax2.ri.Stax2Util;
import org.codehaus.stax2.typed.Base64Variant;

/* JADX INFO: loaded from: classes.dex */
public class CharArrayBase64Decoder extends Base64DecoderBase {
    protected char[] _currSegment;
    protected int _currSegmentEnd;
    protected int _currSegmentPtr;
    protected int _lastSegmentEnd;
    protected int _lastSegmentOffset;
    protected int _nextSegmentIndex;
    protected final ArrayList<char[]> _nextSegments = new ArrayList<>();

    private boolean nextSegment() {
        if (this._nextSegmentIndex >= this._nextSegments.size()) {
            return false;
        }
        ArrayList<char[]> arrayList = this._nextSegments;
        int i10 = this._nextSegmentIndex;
        this._nextSegmentIndex = i10 + 1;
        this._currSegment = arrayList.get(i10);
        if (this._nextSegmentIndex == this._nextSegments.size()) {
            this._currSegmentPtr = this._lastSegmentOffset;
            this._currSegmentEnd = this._lastSegmentEnd;
            return true;
        }
        this._currSegmentPtr = 0;
        this._currSegmentEnd = this._currSegment.length;
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:37:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:43:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:49:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:55:0x0110  */
    /* JADX WARN: Code duplicated, block: B:61:0x0129  */
    /* JADX WARN: Code duplicated, block: B:64:0x0138  */
    /* JADX WARN: Code duplicated, block: B:69:0x0148  */
    /* JADX WARN: Code duplicated, block: B:88:0x0154 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:90:0x00e7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:91:0x00e2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:92:0x00db A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:94:0x011e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:95:0x0119 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:96:0x0144 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:97:0x010e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:98:0x0126 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:99:0x0135 A[SYNTHETIC] */
    @Override // org.codehaus.stax2.ri.typed.Base64DecoderBase
    public int decode(byte[] bArr, int i10, int i11) throws IllegalArgumentException {
        char c10;
        int iDecodeBase64Char;
        char c11;
        int iDecodeBase64Char2;
        char c12;
        int iDecodeBase64Char3;
        int i12 = i11 + i10;
        int i13 = i10;
        while (true) {
            switch (this._state) {
                case 0:
                    while (true) {
                        if (this._currSegmentPtr < this._currSegmentEnd || nextSegment()) {
                            char[] cArr = this._currSegment;
                            int i14 = this._currSegmentPtr;
                            this._currSegmentPtr = i14 + 1;
                            char c13 = cArr[i14];
                            if (c13 > ' ') {
                                int iDecodeBase64Char4 = this._variant.decodeBase64Char(c13);
                                if (iDecodeBase64Char4 < 0) {
                                    throw reportInvalidChar(c13, 0);
                                }
                                this._decodedData = iDecodeBase64Char4;
                                break;
                            }
                        }
                        return i13 - i10;
                    }
                    if (this._currSegmentPtr >= this._currSegmentEnd || nextSegment()) {
                        char[] cArr2 = this._currSegment;
                        int i15 = this._currSegmentPtr;
                        this._currSegmentPtr = i15 + 1;
                        c12 = cArr2[i15];
                        iDecodeBase64Char3 = this._variant.decodeBase64Char(c12);
                        if (iDecodeBase64Char3 >= 0) {
                            throw reportInvalidChar(c12, 1);
                        }
                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char3;
                        if (this._currSegmentPtr >= this._currSegmentEnd || nextSegment()) {
                            char[] cArr3 = this._currSegment;
                            int i16 = this._currSegmentPtr;
                            this._currSegmentPtr = i16 + 1;
                            c11 = cArr3[i16];
                            iDecodeBase64Char2 = this._variant.decodeBase64Char(c11);
                            if (iDecodeBase64Char2 >= 0) {
                                this._decodedData = (this._decodedData << 6) | iDecodeBase64Char2;
                                if (this._currSegmentPtr >= this._currSegmentEnd || nextSegment()) {
                                    char[] cArr4 = this._currSegment;
                                    int i17 = this._currSegmentPtr;
                                    this._currSegmentPtr = i17 + 1;
                                    c10 = cArr4[i17];
                                    iDecodeBase64Char = this._variant.decodeBase64Char(c10);
                                    if (iDecodeBase64Char < 0) {
                                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char;
                                        if (i13 < i12) {
                                            this._state = 4;
                                        } else {
                                            bArr[i13] = (byte) (this._decodedData >> 16);
                                            i13++;
                                            if (i13 >= i12) {
                                                this._state = 5;
                                            } else {
                                                bArr[i13] = (byte) (this._decodedData >> 8);
                                                i13++;
                                                if (i13 >= i12) {
                                                    this._state = 6;
                                                } else {
                                                    bArr[i13] = (byte) this._decodedData;
                                                    this._state = 0;
                                                    i13++;
                                                }
                                            }
                                        }
                                    } else {
                                        if (iDecodeBase64Char == -2) {
                                            throw reportInvalidChar(c10, 3);
                                        }
                                        this._decodedData >>= 2;
                                        this._state = 5;
                                    }
                                } else {
                                    this._state = 3;
                                }
                            } else {
                                if (iDecodeBase64Char2 != -2) {
                                    throw reportInvalidChar(c11, 2);
                                }
                                this._state = 7;
                            }
                        } else {
                            this._state = 2;
                        }
                        break;
                    } else {
                        this._state = 1;
                    }
                    return i13 - i10;
                case 1:
                    if (this._currSegmentPtr >= this._currSegmentEnd) {
                    }
                    char[] cArr5 = this._currSegment;
                    int i18 = this._currSegmentPtr;
                    this._currSegmentPtr = i18 + 1;
                    c12 = cArr5[i18];
                    iDecodeBase64Char3 = this._variant.decodeBase64Char(c12);
                    if (iDecodeBase64Char3 >= 0) {
                        throw reportInvalidChar(c12, 1);
                    }
                    this._decodedData = (this._decodedData << 6) | iDecodeBase64Char3;
                    if (this._currSegmentPtr >= this._currSegmentEnd) {
                    }
                    char[] cArr6 = this._currSegment;
                    int i19 = this._currSegmentPtr;
                    this._currSegmentPtr = i19 + 1;
                    c11 = cArr6[i19];
                    iDecodeBase64Char2 = this._variant.decodeBase64Char(c11);
                    if (iDecodeBase64Char2 >= 0) {
                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char2;
                        if (this._currSegmentPtr >= this._currSegmentEnd) {
                        }
                        char[] cArr7 = this._currSegment;
                        int i110 = this._currSegmentPtr;
                        this._currSegmentPtr = i110 + 1;
                        c10 = cArr7[i110];
                        iDecodeBase64Char = this._variant.decodeBase64Char(c10);
                        if (iDecodeBase64Char < 0) {
                            this._decodedData = (this._decodedData << 6) | iDecodeBase64Char;
                            if (i13 < i12) {
                                this._state = 4;
                            } else {
                                bArr[i13] = (byte) (this._decodedData >> 16);
                                i13++;
                                if (i13 >= i12) {
                                    this._state = 5;
                                } else {
                                    bArr[i13] = (byte) (this._decodedData >> 8);
                                    i13++;
                                    if (i13 >= i12) {
                                        this._state = 6;
                                    } else {
                                        bArr[i13] = (byte) this._decodedData;
                                        this._state = 0;
                                        i13++;
                                    }
                                }
                            }
                            return i13 - i10;
                        }
                        if (iDecodeBase64Char == -2) {
                            throw reportInvalidChar(c10, 3);
                        }
                        this._decodedData >>= 2;
                        this._state = 5;
                    } else {
                        if (iDecodeBase64Char2 != -2) {
                            throw reportInvalidChar(c11, 2);
                        }
                        this._state = 7;
                    }
                    break;
                    break;
                case 2:
                    if (this._currSegmentPtr >= this._currSegmentEnd) {
                    }
                    char[] cArr8 = this._currSegment;
                    int i111 = this._currSegmentPtr;
                    this._currSegmentPtr = i111 + 1;
                    c11 = cArr8[i111];
                    iDecodeBase64Char2 = this._variant.decodeBase64Char(c11);
                    if (iDecodeBase64Char2 >= 0) {
                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char2;
                        if (this._currSegmentPtr >= this._currSegmentEnd) {
                        }
                        char[] cArr9 = this._currSegment;
                        int i112 = this._currSegmentPtr;
                        this._currSegmentPtr = i112 + 1;
                        c10 = cArr9[i112];
                        iDecodeBase64Char = this._variant.decodeBase64Char(c10);
                        if (iDecodeBase64Char < 0) {
                            this._decodedData = (this._decodedData << 6) | iDecodeBase64Char;
                            if (i13 < i12) {
                                this._state = 4;
                            } else {
                                bArr[i13] = (byte) (this._decodedData >> 16);
                                i13++;
                                if (i13 >= i12) {
                                    this._state = 5;
                                } else {
                                    bArr[i13] = (byte) (this._decodedData >> 8);
                                    i13++;
                                    if (i13 >= i12) {
                                        this._state = 6;
                                    } else {
                                        bArr[i13] = (byte) this._decodedData;
                                        this._state = 0;
                                        i13++;
                                    }
                                }
                            }
                            return i13 - i10;
                        }
                        if (iDecodeBase64Char == -2) {
                            throw reportInvalidChar(c10, 3);
                        }
                        this._decodedData >>= 2;
                        this._state = 5;
                    } else {
                        if (iDecodeBase64Char2 != -2) {
                            throw reportInvalidChar(c11, 2);
                        }
                        this._state = 7;
                    }
                    break;
                case 3:
                    if (this._currSegmentPtr >= this._currSegmentEnd) {
                    }
                    char[] cArr10 = this._currSegment;
                    int i113 = this._currSegmentPtr;
                    this._currSegmentPtr = i113 + 1;
                    c10 = cArr10[i113];
                    iDecodeBase64Char = this._variant.decodeBase64Char(c10);
                    if (iDecodeBase64Char < 0) {
                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char;
                        if (i13 < i12) {
                            this._state = 4;
                        } else {
                            bArr[i13] = (byte) (this._decodedData >> 16);
                            i13++;
                            if (i13 >= i12) {
                                this._state = 5;
                            } else {
                                bArr[i13] = (byte) (this._decodedData >> 8);
                                i13++;
                                if (i13 >= i12) {
                                    this._state = 6;
                                } else {
                                    bArr[i13] = (byte) this._decodedData;
                                    this._state = 0;
                                    i13++;
                                }
                            }
                        }
                        return i13 - i10;
                    }
                    if (iDecodeBase64Char == -2) {
                        throw reportInvalidChar(c10, 3);
                    }
                    this._decodedData >>= 2;
                    this._state = 5;
                    break;
                case 4:
                    if (i13 < i12) {
                        bArr[i13] = (byte) (this._decodedData >> 16);
                        i13++;
                        if (i13 >= i12) {
                            bArr[i13] = (byte) (this._decodedData >> 8);
                            i13++;
                            if (i13 >= i12) {
                                bArr[i13] = (byte) this._decodedData;
                                this._state = 0;
                                i13++;
                            } else {
                                this._state = 6;
                            }
                        } else {
                            this._state = 5;
                        }
                        break;
                    } else {
                        this._state = 4;
                    }
                    return i13 - i10;
                case 5:
                    if (i13 >= i12) {
                        bArr[i13] = (byte) (this._decodedData >> 8);
                        i13++;
                        if (i13 >= i12) {
                            bArr[i13] = (byte) this._decodedData;
                            this._state = 0;
                            i13++;
                        } else {
                            this._state = 6;
                        }
                        break;
                    } else {
                        this._state = 5;
                    }
                    return i13 - i10;
                case 6:
                    if (i13 >= i12) {
                        this._state = 6;
                        return i13 - i10;
                    }
                    bArr[i13] = (byte) this._decodedData;
                    this._state = 0;
                    i13++;
                    break;
                case 7:
                    if (this._currSegmentPtr >= this._currSegmentEnd && !nextSegment()) {
                        return i13 - i10;
                    }
                    char[] cArr11 = this._currSegment;
                    int i20 = this._currSegmentPtr;
                    this._currSegmentPtr = i20 + 1;
                    char c14 = cArr11[i20];
                    if (!this._variant.usesPaddingChar(c14)) {
                        throw reportInvalidChar(c14, 3, "expected padding character '" + this._variant.getPaddingChar() + "'");
                    }
                    this._state = 6;
                    this._decodedData >>= 4;
                    break;
                    break;
                default:
                    throw new IllegalStateException("Illegal internal state " + this._state);
            }
        }
    }

    @Override // org.codehaus.stax2.ri.typed.Base64DecoderBase
    public /* bridge */ /* synthetic */ byte[] decodeCompletely() {
        return super.decodeCompletely();
    }

    @Override // org.codehaus.stax2.ri.typed.Base64DecoderBase
    public /* bridge */ /* synthetic */ Stax2Util.ByteAggregator getByteAggregator() {
        return super.getByteAggregator();
    }

    public void init(Base64Variant base64Variant, boolean z10, char[] cArr, int i10, int i11, List<char[]> list) {
        this._variant = base64Variant;
        if (z10) {
            this._state = 0;
        }
        this._nextSegments.clear();
        if (list == null || list.isEmpty()) {
            this._currSegment = cArr;
            this._currSegmentPtr = i10;
            this._currSegmentEnd = i10 + i11;
        } else {
            if (cArr == null) {
                throw new IllegalArgumentException();
            }
            Iterator<char[]> it = list.iterator();
            char[] next = it.next();
            this._currSegment = next;
            this._currSegmentPtr = 0;
            this._currSegmentEnd = next.length;
            while (it.hasNext()) {
                this._nextSegments.add(it.next());
            }
            this._nextSegmentIndex = 0;
            this._nextSegments.add(cArr);
            this._lastSegmentOffset = i10;
            this._lastSegmentEnd = i10 + i11;
        }
    }
}
