package org.codehaus.stax2.ri.typed;

import org.codehaus.stax2.ri.Stax2Util;
import org.codehaus.stax2.typed.Base64Variant;

/* JADX INFO: loaded from: classes.dex */
public final class StringBase64Decoder extends Base64DecoderBase {
    String _currSegment;
    int _currSegmentEnd;
    int _currSegmentPtr;

    /* JADX WARN: Code duplicated, block: B:26:0x0078  */
    /* JADX WARN: Code duplicated, block: B:28:0x008a  */
    /* JADX WARN: Code duplicated, block: B:32:0x009a  */
    /* JADX WARN: Code duplicated, block: B:35:0x00ae  */
    /* JADX WARN: Code duplicated, block: B:42:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:45:0x00db  */
    /* JADX WARN: Code duplicated, block: B:51:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:54:0x0103  */
    /* JADX WARN: Code duplicated, block: B:59:0x0113  */
    /* JADX WARN: Code duplicated, block: B:74:0x00b8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:75:0x00b3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x0074 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:80:0x011f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:81:0x0096 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:82:0x00ac A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:83:0x00c4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:84:0x00e9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:85:0x00e4 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:86:0x00d9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:87:0x00f1 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:0x0100 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:89:0x010f A[SYNTHETIC] */
    @Override // org.codehaus.stax2.ri.typed.Base64DecoderBase
    public int decode(byte[] bArr, int i10, int i11) throws IllegalArgumentException {
        int i12;
        char cCharAt;
        int iDecodeBase64Char;
        int i13;
        char cCharAt2;
        int iDecodeBase64Char2;
        int i14;
        char cCharAt3;
        int iDecodeBase64Char3;
        int i15 = i11 + i10;
        int i16 = i10;
        while (true) {
            switch (this._state) {
                case 0:
                    while (true) {
                        int i17 = this._currSegmentPtr;
                        if (i17 < this._currSegmentEnd) {
                            String str = this._currSegment;
                            this._currSegmentPtr = i17 + 1;
                            char cCharAt4 = str.charAt(i17);
                            if (cCharAt4 > ' ') {
                                int iDecodeBase64Char4 = this._variant.decodeBase64Char(cCharAt4);
                                if (iDecodeBase64Char4 < 0) {
                                    throw reportInvalidChar(cCharAt4, 0);
                                }
                                this._decodedData = iDecodeBase64Char4;
                                break;
                            }
                        }
                        return i16 - i10;
                    }
                    i14 = this._currSegmentPtr;
                    if (i14 >= this._currSegmentEnd) {
                        String str2 = this._currSegment;
                        this._currSegmentPtr = i14 + 1;
                        cCharAt3 = str2.charAt(i14);
                        iDecodeBase64Char3 = this._variant.decodeBase64Char(cCharAt3);
                        if (iDecodeBase64Char3 >= 0) {
                            throw reportInvalidChar(cCharAt3, 1);
                        }
                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char3;
                        i13 = this._currSegmentPtr;
                        if (i13 < this._currSegmentEnd) {
                            String str3 = this._currSegment;
                            this._currSegmentPtr = i13 + 1;
                            cCharAt2 = str3.charAt(i13);
                            iDecodeBase64Char2 = this._variant.decodeBase64Char(cCharAt2);
                            if (iDecodeBase64Char2 >= 0) {
                                this._decodedData = (this._decodedData << 6) | iDecodeBase64Char2;
                                i12 = this._currSegmentPtr;
                                if (i12 < this._currSegmentEnd) {
                                    this._state = 3;
                                } else {
                                    String str4 = this._currSegment;
                                    this._currSegmentPtr = i12 + 1;
                                    cCharAt = str4.charAt(i12);
                                    iDecodeBase64Char = this._variant.decodeBase64Char(cCharAt);
                                    if (iDecodeBase64Char < 0) {
                                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char;
                                        if (i16 < i15) {
                                            this._state = 4;
                                        } else {
                                            bArr[i16] = (byte) (this._decodedData >> 16);
                                            i16++;
                                            if (i16 >= i15) {
                                                this._state = 5;
                                            } else {
                                                bArr[i16] = (byte) (this._decodedData >> 8);
                                                i16++;
                                                if (i16 >= i15) {
                                                    this._state = 6;
                                                } else {
                                                    bArr[i16] = (byte) this._decodedData;
                                                    this._state = 0;
                                                    i16++;
                                                }
                                            }
                                        }
                                    } else {
                                        if (iDecodeBase64Char == -2) {
                                            throw reportInvalidChar(cCharAt, 3);
                                        }
                                        this._decodedData >>= 2;
                                        this._state = 5;
                                    }
                                }
                            } else {
                                if (iDecodeBase64Char2 != -2) {
                                    throw reportInvalidChar(cCharAt2, 2);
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
                    return i16 - i10;
                case 1:
                    i14 = this._currSegmentPtr;
                    if (i14 >= this._currSegmentEnd) {
                        String str5 = this._currSegment;
                        this._currSegmentPtr = i14 + 1;
                        cCharAt3 = str5.charAt(i14);
                        iDecodeBase64Char3 = this._variant.decodeBase64Char(cCharAt3);
                        if (iDecodeBase64Char3 >= 0) {
                            throw reportInvalidChar(cCharAt3, 1);
                        }
                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char3;
                        i13 = this._currSegmentPtr;
                        if (i13 < this._currSegmentEnd) {
                            String str6 = this._currSegment;
                            this._currSegmentPtr = i13 + 1;
                            cCharAt2 = str6.charAt(i13);
                            iDecodeBase64Char2 = this._variant.decodeBase64Char(cCharAt2);
                            if (iDecodeBase64Char2 >= 0) {
                                this._decodedData = (this._decodedData << 6) | iDecodeBase64Char2;
                                i12 = this._currSegmentPtr;
                                if (i12 < this._currSegmentEnd) {
                                    this._state = 3;
                                } else {
                                    String str7 = this._currSegment;
                                    this._currSegmentPtr = i12 + 1;
                                    cCharAt = str7.charAt(i12);
                                    iDecodeBase64Char = this._variant.decodeBase64Char(cCharAt);
                                    if (iDecodeBase64Char < 0) {
                                        this._decodedData = (this._decodedData << 6) | iDecodeBase64Char;
                                        if (i16 < i15) {
                                            this._state = 4;
                                        } else {
                                            bArr[i16] = (byte) (this._decodedData >> 16);
                                            i16++;
                                            if (i16 >= i15) {
                                                this._state = 5;
                                            } else {
                                                bArr[i16] = (byte) (this._decodedData >> 8);
                                                i16++;
                                                if (i16 >= i15) {
                                                    this._state = 6;
                                                } else {
                                                    bArr[i16] = (byte) this._decodedData;
                                                    this._state = 0;
                                                    i16++;
                                                }
                                            }
                                        }
                                    } else {
                                        if (iDecodeBase64Char == -2) {
                                            throw reportInvalidChar(cCharAt, 3);
                                        }
                                        this._decodedData >>= 2;
                                        this._state = 5;
                                    }
                                }
                            } else {
                                if (iDecodeBase64Char2 != -2) {
                                    throw reportInvalidChar(cCharAt2, 2);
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
                    return i16 - i10;
                case 2:
                    i13 = this._currSegmentPtr;
                    if (i13 < this._currSegmentEnd) {
                        String str8 = this._currSegment;
                        this._currSegmentPtr = i13 + 1;
                        cCharAt2 = str8.charAt(i13);
                        iDecodeBase64Char2 = this._variant.decodeBase64Char(cCharAt2);
                        if (iDecodeBase64Char2 >= 0) {
                            this._decodedData = (this._decodedData << 6) | iDecodeBase64Char2;
                            i12 = this._currSegmentPtr;
                            if (i12 < this._currSegmentEnd) {
                                this._state = 3;
                            } else {
                                String str9 = this._currSegment;
                                this._currSegmentPtr = i12 + 1;
                                cCharAt = str9.charAt(i12);
                                iDecodeBase64Char = this._variant.decodeBase64Char(cCharAt);
                                if (iDecodeBase64Char < 0) {
                                    this._decodedData = (this._decodedData << 6) | iDecodeBase64Char;
                                    if (i16 < i15) {
                                        this._state = 4;
                                    } else {
                                        bArr[i16] = (byte) (this._decodedData >> 16);
                                        i16++;
                                        if (i16 >= i15) {
                                            this._state = 5;
                                        } else {
                                            bArr[i16] = (byte) (this._decodedData >> 8);
                                            i16++;
                                            if (i16 >= i15) {
                                                this._state = 6;
                                            } else {
                                                bArr[i16] = (byte) this._decodedData;
                                                this._state = 0;
                                                i16++;
                                            }
                                        }
                                    }
                                } else {
                                    if (iDecodeBase64Char == -2) {
                                        throw reportInvalidChar(cCharAt, 3);
                                    }
                                    this._decodedData >>= 2;
                                    this._state = 5;
                                }
                            }
                        } else {
                            if (iDecodeBase64Char2 != -2) {
                                throw reportInvalidChar(cCharAt2, 2);
                            }
                            this._state = 7;
                        }
                        break;
                    } else {
                        this._state = 2;
                    }
                    return i16 - i10;
                case 3:
                    i12 = this._currSegmentPtr;
                    if (i12 < this._currSegmentEnd) {
                        String str10 = this._currSegment;
                        this._currSegmentPtr = i12 + 1;
                        cCharAt = str10.charAt(i12);
                        iDecodeBase64Char = this._variant.decodeBase64Char(cCharAt);
                        if (iDecodeBase64Char < 0) {
                            this._decodedData = (this._decodedData << 6) | iDecodeBase64Char;
                            if (i16 < i15) {
                                this._state = 4;
                            } else {
                                bArr[i16] = (byte) (this._decodedData >> 16);
                                i16++;
                                if (i16 >= i15) {
                                    this._state = 5;
                                } else {
                                    bArr[i16] = (byte) (this._decodedData >> 8);
                                    i16++;
                                    if (i16 >= i15) {
                                        this._state = 6;
                                    } else {
                                        bArr[i16] = (byte) this._decodedData;
                                        this._state = 0;
                                        i16++;
                                    }
                                }
                            }
                        } else {
                            if (iDecodeBase64Char == -2) {
                                throw reportInvalidChar(cCharAt, 3);
                            }
                            this._decodedData >>= 2;
                            this._state = 5;
                        }
                        break;
                    } else {
                        this._state = 3;
                    }
                    return i16 - i10;
                case 4:
                    if (i16 < i15) {
                        bArr[i16] = (byte) (this._decodedData >> 16);
                        i16++;
                        if (i16 >= i15) {
                            bArr[i16] = (byte) (this._decodedData >> 8);
                            i16++;
                            if (i16 >= i15) {
                                bArr[i16] = (byte) this._decodedData;
                                this._state = 0;
                                i16++;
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
                    return i16 - i10;
                case 5:
                    if (i16 >= i15) {
                        bArr[i16] = (byte) (this._decodedData >> 8);
                        i16++;
                        if (i16 >= i15) {
                            bArr[i16] = (byte) this._decodedData;
                            this._state = 0;
                            i16++;
                        } else {
                            this._state = 6;
                        }
                        break;
                    } else {
                        this._state = 5;
                    }
                    return i16 - i10;
                case 6:
                    if (i16 >= i15) {
                        this._state = 6;
                        return i16 - i10;
                    }
                    bArr[i16] = (byte) this._decodedData;
                    this._state = 0;
                    i16++;
                    break;
                case 7:
                    int i18 = this._currSegmentPtr;
                    if (i18 >= this._currSegmentEnd) {
                        return i16 - i10;
                    }
                    String str11 = this._currSegment;
                    this._currSegmentPtr = i18 + 1;
                    char cCharAt5 = str11.charAt(i18);
                    if (!this._variant.usesPaddingChar(cCharAt5)) {
                        throw reportInvalidChar(cCharAt5, 3, "expected padding character '='");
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

    public void init(Base64Variant base64Variant, boolean z10, String str) {
        this._variant = base64Variant;
        if (z10) {
            this._state = 0;
        }
        this._currSegment = str;
        this._currSegmentPtr = 0;
        this._currSegmentEnd = str.length();
    }
}
