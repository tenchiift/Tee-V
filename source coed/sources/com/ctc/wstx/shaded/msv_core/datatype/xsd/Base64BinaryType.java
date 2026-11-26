package com.ctc.wstx.shaded.msv_core.datatype.xsd;

import com.applovin.shadow.okio.Utf8;
import com.ctc.wstx.shaded.msv.relaxng_datatype.ValidationContext;
import com.ctc.wstx.shaded.msv_core.datatype.SerializationContext;
import com.huawei.hms.framework.common.ContainerUtils;

/* JADX INFO: loaded from: classes.dex */
public class Base64BinaryType extends BinaryBaseType {
    private static final byte PADDING = 127;
    private static final long serialVersionUID = 1;
    public static final Base64BinaryType theInstance = new Base64BinaryType();
    private static final byte[] decodeMap = initDecodeMap();
    private static final char[] encodeMap = initEncodeMap();

    private Base64BinaryType() {
        super("base64Binary");
    }

    private static int calcLength(char[] cArr) {
        char c10;
        int length = cArr.length;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        while (i11 < length && (c10 = cArr[i11]) != '=') {
            if (c10 >= 256) {
                return -1;
            }
            if (decodeMap[c10] != -1) {
                i12++;
            }
            i11++;
        }
        while (i11 < length) {
            char c11 = cArr[i11];
            if (c11 == '=') {
                i10++;
            } else if (c11 >= 256 || decodeMap[c11] != -1) {
                return -1;
            }
            i11++;
        }
        if (i10 > 2) {
            return -1;
        }
        int i13 = i12 + i10;
        if (i13 % 4 != 0) {
            return -1;
        }
        return ((i13 / 4) * 3) - i10;
    }

    public static char encode(int i10) {
        return encodeMap[i10 & 63];
    }

    private static byte[] initDecodeMap() {
        byte[] bArr = new byte[256];
        for (int i10 = 0; i10 < 256; i10++) {
            bArr[i10] = -1;
        }
        for (int i11 = 65; i11 <= 90; i11++) {
            bArr[i11] = (byte) (i11 - 65);
        }
        for (int i12 = 97; i12 <= 122; i12++) {
            bArr[i12] = (byte) (i12 - 71);
        }
        for (int i13 = 48; i13 <= 57; i13++) {
            bArr[i13] = (byte) (i13 + 4);
        }
        bArr[43] = 62;
        bArr[47] = Utf8.REPLACEMENT_BYTE;
        bArr[61] = PADDING;
        return bArr;
    }

    private static char[] initEncodeMap() {
        int i10;
        int i11;
        char[] cArr = new char[64];
        int i12 = 0;
        while (true) {
            i10 = 26;
            if (i12 >= 26) {
                break;
            }
            cArr[i12] = (char) (i12 + 65);
            i12++;
        }
        while (true) {
            if (i10 >= 52) {
                break;
            }
            cArr[i10] = (char) (i10 + 71);
            i10++;
        }
        for (i11 = 52; i11 < 62; i11++) {
            cArr[i11] = (char) (i11 - 4);
        }
        cArr[62] = '+';
        cArr[63] = '/';
        return cArr;
    }

    public static byte[] load(String str) {
        char[] charArray = str.toCharArray();
        int iCalcLength = calcLength(charArray);
        if (iCalcLength == -1) {
            return null;
        }
        byte[] bArr = new byte[iCalcLength];
        byte[] bArr2 = new byte[4];
        int i10 = 0;
        int i11 = 0;
        for (char c10 : charArray) {
            byte b10 = decodeMap[c10];
            if (b10 != -1) {
                bArr2[i10] = b10;
                i10++;
            }
            if (i10 == 4) {
                int i12 = i11 + 1;
                bArr[i11] = (byte) ((bArr2[0] << 2) | (bArr2[1] >> 4));
                byte b11 = bArr2[2];
                if (b11 != 127) {
                    bArr[i12] = (byte) ((b11 >> 2) | (bArr2[1] << 4));
                    i12 = i11 + 2;
                }
                byte b12 = bArr2[3];
                if (b12 != 127) {
                    bArr[i12] = (byte) (b12 | (bArr2[2] << 6));
                    i11 = i12 + 1;
                } else {
                    i11 = i12;
                }
                i10 = 0;
            }
        }
        if (i10 == 0) {
            return bArr;
        }
        throw new IllegalStateException();
    }

    public static String save(byte[] bArr) {
        StringBuffer stringBuffer = new StringBuffer((bArr.length * 4) / 3);
        for (int i10 = 0; i10 < bArr.length; i10 += 3) {
            int length = bArr.length - i10;
            if (length == 1) {
                stringBuffer.append(encode(bArr[i10] >> 2));
                stringBuffer.append(encode((bArr[i10] & 3) << 4));
                stringBuffer.append("==");
            } else if (length != 2) {
                stringBuffer.append(encode(bArr[i10] >> 2));
                int i11 = i10 + 1;
                stringBuffer.append(encode(((bArr[i10] & 3) << 4) | ((bArr[i11] >> 4) & 15)));
                int i12 = (bArr[i11] & 15) << 2;
                int i13 = i10 + 2;
                stringBuffer.append(encode(i12 | ((bArr[i13] >> 6) & 3)));
                stringBuffer.append(encode(bArr[i13] & Utf8.REPLACEMENT_BYTE));
            } else {
                stringBuffer.append(encode(bArr[i10] >> 2));
                int i14 = i10 + 1;
                stringBuffer.append(encode(((bArr[i10] & 3) << 4) | ((bArr[i14] >> 4) & 15)));
                stringBuffer.append(encode((bArr[i14] & 15) << 2));
                stringBuffer.append(ContainerUtils.KEY_VALUE_DELIMITER);
            }
        }
        return stringBuffer.toString();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.BinaryBaseType, com.ctc.wstx.shaded.msv_core.datatype.xsd.ConcreteType, com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public /* bridge */ /* synthetic */ Object _createJavaObject(String str, ValidationContext validationContext) {
        return super._createJavaObject(str, validationContext);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public Object _createValue(String str, ValidationContext validationContext) {
        byte[] bArrLoad = load(str);
        if (bArrLoad == null) {
            return null;
        }
        return new BinaryValueType(bArrLoad);
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatypeImpl
    public boolean checkFormat(String str, ValidationContext validationContext) {
        return calcLength(str.toCharArray()) != -1;
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.XSDatatype
    public String convertToLexicalValue(Object obj, SerializationContext serializationContext) {
        if (obj instanceof BinaryValueType) {
            return serializeJavaObject(((BinaryValueType) obj).rawData, serializationContext);
        }
        throw new IllegalArgumentException();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.BinaryBaseType, com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public /* bridge */ /* synthetic */ Class getJavaObjectType() {
        return super.getJavaObjectType();
    }

    @Override // com.ctc.wstx.shaded.msv_core.datatype.xsd.BinaryBaseType, com.ctc.wstx.shaded.msv_core.datatype.xsd.ConcreteType, com.ctc.wstx.shaded.msv_core.datatype.DatabindableDatatype
    public String serializeJavaObject(Object obj, SerializationContext serializationContext) {
        if (obj instanceof byte[]) {
            return save((byte[]) obj);
        }
        throw new IllegalArgumentException();
    }
}
