package org.codehaus.stax2.ri.typed;

import a0.a;
import androidx.appcompat.app.q;
import androidx.appcompat.app.r;
import java.math.BigDecimal;
import java.math.BigInteger;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import org.codehaus.stax2.typed.TypedArrayDecoder;
import org.codehaus.stax2.typed.TypedValueDecoder;

/* JADX INFO: loaded from: classes.dex */
public final class ValueDecoderFactory {
    protected BooleanDecoder mBooleanDecoder = null;
    protected IntDecoder mIntDecoder = null;
    protected LongDecoder mLongDecoder = null;
    protected FloatDecoder mFloatDecoder = null;
    protected DoubleDecoder mDoubleDecoder = null;

    public static abstract class BaseArrayDecoder extends TypedArrayDecoder {
        protected static final int INITIAL_RESULT_BUFFER_SIZE = 40;
        protected static final int SMALL_RESULT_BUFFER_SIZE = 4000;
        protected int mCount = 0;
        protected int mEnd;
        protected int mStart;

        public BaseArrayDecoder(int i10, int i11) {
            this.mStart = i10;
            if (i11 < 1) {
                throw new IllegalArgumentException("Number of elements to read can not be less than 1");
            }
            this.mEnd = i11;
        }

        public int calcNewSize(int i10) {
            return i10 < SMALL_RESULT_BUFFER_SIZE ? i10 << 2 : i10 + i10;
        }

        public abstract void expand();

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public final int getCount() {
            return this.mCount;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public final boolean hasRoom() {
            return this.mCount < this.mEnd;
        }
    }

    public static final class BooleanDecoder extends DecoderBase {
        protected boolean mValue;

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(String str) throws IllegalArgumentException {
            int length = str.length();
            char cCharAt = str.charAt(0);
            if (cCharAt == 't') {
                if (length == 4 && str.charAt(1) == 'r' && str.charAt(2) == 'u' && str.charAt(3) == 'e') {
                    this.mValue = true;
                    return;
                }
            } else if (cCharAt == 'f') {
                if (length == 5 && str.charAt(1) == 'a' && str.charAt(2) == 'l' && str.charAt(3) == 's' && str.charAt(4) == 'e') {
                    this.mValue = false;
                    return;
                }
            } else if (cCharAt == '0') {
                if (length == 1) {
                    this.mValue = false;
                    return;
                }
            } else if (cCharAt == '1' && length == 1) {
                this.mValue = true;
                return;
            }
            throw constructInvalidValue(str);
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            int i12 = i11 - i10;
            char c10 = cArr[i10];
            if (c10 == 't') {
                if (i12 == 4 && cArr[i10 + 1] == 'r' && cArr[i10 + 2] == 'u' && cArr[i10 + 3] == 'e') {
                    this.mValue = true;
                    return;
                }
            } else if (c10 == 'f') {
                if (i12 == 5 && cArr[i10 + 1] == 'a' && cArr[i10 + 2] == 'l' && cArr[i10 + 3] == 's' && cArr[i10 + 4] == 'e') {
                    this.mValue = false;
                    return;
                }
            } else if (c10 == '0') {
                if (i12 == 1) {
                    this.mValue = false;
                    return;
                }
            } else if (c10 == '1' && i12 == 1) {
                this.mValue = true;
                return;
            }
            throw constructInvalidValue(cArr, i10, i11);
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase
        public String getType() {
            return "boolean";
        }

        public boolean getValue() {
            return this.mValue;
        }
    }

    public static final class DecimalDecoder extends DecoderBase {
        protected BigDecimal mValue;

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(String str) throws IllegalArgumentException {
            try {
                this.mValue = new BigDecimal(str);
            } catch (NumberFormatException unused) {
                throw constructInvalidValue(str);
            }
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            int i12 = i11 - i10;
            try {
                this.mValue = new BigDecimal(new String(cArr, i10, i12));
            } catch (NumberFormatException unused) {
                throw constructInvalidValue(new String(cArr, i10, i12));
            }
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase
        public String getType() {
            return "decimal";
        }

        public BigDecimal getValue() {
            return this.mValue;
        }
    }

    public static abstract class DecoderBase extends TypedValueDecoder {
        static final long L_BILLION = 1000000000;
        static final long L_MAX_INT = 2147483647L;
        static final long L_MIN_INT = -2147483648L;
        protected int mNextPtr;
        static final BigInteger BD_MIN_LONG = BigInteger.valueOf(Long.MIN_VALUE);
        static final BigInteger BD_MAX_LONG = BigInteger.valueOf(Long.MAX_VALUE);

        public static final int parseInt(int i10, String str, int i11, int i12) {
            int iCharAt = (str.charAt(i11) - '0') + (i10 * 10);
            int i13 = i11 + 1;
            if (i13 >= i12) {
                return iCharAt;
            }
            int iCharAt2 = (str.charAt(i13) - '0') + (iCharAt * 10);
            int i14 = i11 + 2;
            if (i14 >= i12) {
                return iCharAt2;
            }
            int iCharAt3 = (str.charAt(i14) - '0') + (iCharAt2 * 10);
            int i15 = i11 + 3;
            if (i15 >= i12) {
                return iCharAt3;
            }
            int iCharAt4 = (str.charAt(i15) - '0') + (iCharAt3 * 10);
            int i16 = i11 + 4;
            if (i16 >= i12) {
                return iCharAt4;
            }
            int iCharAt5 = (str.charAt(i16) - '0') + (iCharAt4 * 10);
            int i17 = i11 + 5;
            if (i17 >= i12) {
                return iCharAt5;
            }
            int iCharAt6 = (str.charAt(i17) - '0') + (iCharAt5 * 10);
            int i18 = i11 + 6;
            if (i18 >= i12) {
                return iCharAt6;
            }
            int iCharAt7 = (str.charAt(i18) - '0') + (iCharAt6 * 10);
            int i19 = i11 + 7;
            if (i19 >= i12) {
                return iCharAt7;
            }
            return (str.charAt(i19) - '0') + (iCharAt7 * 10);
        }

        public static final int parseInt(int i10, char[] cArr, int i11, int i12) {
            int i13 = (cArr[i11] - '0') + (i10 * 10);
            int i14 = i11 + 1;
            if (i14 >= i12) {
                return i13;
            }
            int i15 = (cArr[i14] - '0') + (i13 * 10);
            int i16 = i11 + 2;
            if (i16 >= i12) {
                return i15;
            }
            int i17 = (cArr[i16] - '0') + (i15 * 10);
            int i18 = i11 + 3;
            if (i18 >= i12) {
                return i17;
            }
            int i19 = (cArr[i18] - '0') + (i17 * 10);
            int i20 = i11 + 4;
            if (i20 >= i12) {
                return i19;
            }
            int i21 = (cArr[i20] - '0') + (i19 * 10);
            int i22 = i11 + 5;
            if (i22 >= i12) {
                return i21;
            }
            int i23 = (cArr[i22] - '0') + (i21 * 10);
            int i24 = i11 + 6;
            if (i24 >= i12) {
                return i23;
            }
            int i25 = (cArr[i24] - '0') + (i23 * 10);
            int i26 = i11 + 7;
            if (i26 >= i12) {
                return i25;
            }
            return (cArr[i26] - '0') + (i25 * 10);
        }

        public static final int parseInt(String str, int i10, int i11) {
            int iCharAt = str.charAt(i10) - '0';
            int i12 = i10 + 1;
            if (i12 >= i11) {
                return iCharAt;
            }
            int iCharAt2 = (str.charAt(i12) - '0') + (iCharAt * 10);
            int i13 = i10 + 2;
            if (i13 >= i11) {
                return iCharAt2;
            }
            int iCharAt3 = (str.charAt(i13) - '0') + (iCharAt2 * 10);
            int i14 = i10 + 3;
            if (i14 >= i11) {
                return iCharAt3;
            }
            int iCharAt4 = (str.charAt(i14) - '0') + (iCharAt3 * 10);
            int i15 = i10 + 4;
            if (i15 >= i11) {
                return iCharAt4;
            }
            int iCharAt5 = (str.charAt(i15) - '0') + (iCharAt4 * 10);
            int i16 = i10 + 5;
            if (i16 >= i11) {
                return iCharAt5;
            }
            int iCharAt6 = (str.charAt(i16) - '0') + (iCharAt5 * 10);
            int i17 = i10 + 6;
            if (i17 >= i11) {
                return iCharAt6;
            }
            int iCharAt7 = (str.charAt(i17) - '0') + (iCharAt6 * 10);
            int i18 = i10 + 7;
            if (i18 >= i11) {
                return iCharAt7;
            }
            int iCharAt8 = (str.charAt(i18) - '0') + (iCharAt7 * 10);
            int i19 = i10 + 8;
            if (i19 >= i11) {
                return iCharAt8;
            }
            return (str.charAt(i19) - '0') + (iCharAt8 * 10);
        }

        public static final int parseInt(char[] cArr, int i10, int i11) {
            int i12 = cArr[i10] - '0';
            int i13 = i10 + 1;
            if (i13 >= i11) {
                return i12;
            }
            int i14 = (cArr[i13] - '0') + (i12 * 10);
            int i15 = i10 + 2;
            if (i15 >= i11) {
                return i14;
            }
            int i16 = (cArr[i15] - '0') + (i14 * 10);
            int i17 = i10 + 3;
            if (i17 >= i11) {
                return i16;
            }
            int i18 = (cArr[i17] - '0') + (i16 * 10);
            int i19 = i10 + 4;
            if (i19 >= i11) {
                return i18;
            }
            int i20 = (cArr[i19] - '0') + (i18 * 10);
            int i21 = i10 + 5;
            if (i21 >= i11) {
                return i20;
            }
            int i22 = (cArr[i21] - '0') + (i20 * 10);
            int i23 = i10 + 6;
            if (i23 >= i11) {
                return i22;
            }
            int i24 = (cArr[i23] - '0') + (i22 * 10);
            int i25 = i10 + 7;
            if (i25 >= i11) {
                return i24;
            }
            int i26 = (cArr[i25] - '0') + (i24 * 10);
            int i27 = i10 + 8;
            if (i27 >= i11) {
                return i26;
            }
            return (cArr[i27] - '0') + (i26 * 10);
        }

        public static final long parseLong(String str, int i10, int i11) {
            int i12 = i11 - 9;
            return (((long) parseInt(str, i10, i12)) * L_BILLION) + ((long) parseInt(str, i12, i11));
        }

        public static final long parseLong(char[] cArr, int i10, int i11) {
            int i12 = i11 - 9;
            return (((long) parseInt(cArr, i10, i12)) * L_BILLION) + ((long) parseInt(cArr, i12, i11));
        }

        public String _clean(String str) {
            return str.trim();
        }

        public IllegalArgumentException constructInvalidValue(String str) {
            StringBuilder sbB = r.b("Value \"", str, "\" not a valid lexical representation of ");
            sbB.append(getType());
            return new IllegalArgumentException(sbB.toString());
        }

        public IllegalArgumentException constructInvalidValue(char[] cArr, int i10, int i11) {
            return new IllegalArgumentException("Value \"" + lexicalDesc(cArr, i10, i11) + "\" not a valid lexical representation of " + getType());
        }

        public abstract String getType();

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void handleEmptyValue() {
            throw new IllegalArgumentException("Empty value (all white space) not a valid lexical representation of " + getType());
        }

        public String lexicalDesc(String str) {
            return _clean(str);
        }

        public String lexicalDesc(char[] cArr, int i10, int i11) {
            return _clean(new String(cArr, i10, i11 - i10));
        }

        public int skipSignAndZeroes(String str, char c10, boolean z10, int i10) {
            int i11 = 1;
            if (z10) {
                if (1 >= i10) {
                    throw constructInvalidValue(str);
                }
                c10 = str.charAt(1);
                i11 = 2;
            }
            int i12 = c10 - '0';
            if (i12 < 0 || i12 > 9) {
                throw constructInvalidValue(str);
            }
            while (i12 == 0 && i11 < i10) {
                int iCharAt = str.charAt(i11) - '0';
                if (iCharAt < 0 || iCharAt > 9) {
                    break;
                }
                i11++;
                i12 = iCharAt;
            }
            this.mNextPtr = i11;
            return i12;
        }

        public int skipSignAndZeroes(char[] cArr, char c10, boolean z10, int i10, int i11) {
            int i12 = i10 + 1;
            if (z10) {
                if (i12 >= i11) {
                    throw constructInvalidValue(cArr, i10, i11);
                }
                char c11 = cArr[i12];
                i12 = i10 + 2;
                c10 = c11;
            }
            int i13 = c10 - '0';
            if (i13 < 0 || i13 > 9) {
                throw constructInvalidValue(cArr, i10, i11);
            }
            while (i13 == 0 && i12 < i11) {
                int i14 = cArr[i12] - '0';
                if (i14 < 0 || i14 > 9) {
                    break;
                }
                i12++;
                i13 = i14;
            }
            this.mNextPtr = i12;
            return i13;
        }

        public void verifyDigits(String str, int i10, int i11) {
            while (i10 < i11) {
                char cCharAt = str.charAt(i10);
                if (cCharAt > '9' || cCharAt < '0') {
                    throw constructInvalidValue(str);
                }
                i10++;
            }
        }

        public void verifyDigits(char[] cArr, int i10, int i11, int i12) {
            while (i12 < i11) {
                char c10 = cArr[i12];
                if (c10 > '9' || c10 < '0') {
                    throw constructInvalidValue(cArr, i10, i11);
                }
                i12++;
            }
        }
    }

    public static final class DoubleArrayDecoder extends BaseArrayDecoder {
        final DoubleDecoder mDecoder;
        double[] mResult;

        public DoubleArrayDecoder(DoubleDecoder doubleDecoder) {
            super(0, 40);
            this.mResult = new double[40];
            this.mDecoder = doubleDecoder;
        }

        public DoubleArrayDecoder(double[] dArr, int i10, int i11, DoubleDecoder doubleDecoder) {
            super(i10, i11);
            this.mResult = dArr;
            this.mDecoder = doubleDecoder;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public boolean decodeValue(String str) throws IllegalArgumentException {
            this.mDecoder.decode(str);
            this.mResult[this.mStart + this.mCount] = this.mDecoder.getValue();
            int i10 = this.mCount + 1;
            this.mCount = i10;
            return i10 >= this.mEnd;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public boolean decodeValue(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            this.mDecoder.decode(cArr, i10, i11);
            this.mResult[this.mStart + this.mCount] = this.mDecoder.getValue();
            int i12 = this.mCount + 1;
            this.mCount = i12;
            return i12 >= this.mEnd;
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.BaseArrayDecoder
        public void expand() {
            double[] dArr = this.mResult;
            int length = dArr.length;
            int iCalcNewSize = calcNewSize(length);
            double[] dArr2 = new double[iCalcNewSize];
            this.mResult = dArr2;
            System.arraycopy(dArr, this.mStart, dArr2, 0, length);
            this.mStart = 0;
            this.mEnd = iCalcNewSize;
        }

        public double[] getValues() {
            int i10 = this.mCount;
            double[] dArr = new double[i10];
            System.arraycopy(this.mResult, this.mStart, dArr, 0, i10);
            return dArr;
        }
    }

    public static final class DoubleDecoder extends DecoderBase {
        protected double mValue;

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(String str) throws IllegalArgumentException {
            int length = str.length();
            if (length == 3) {
                char cCharAt = str.charAt(0);
                if (cCharAt == 'I') {
                    if (str.charAt(1) == 'N' && str.charAt(2) == 'F') {
                        this.mValue = Double.POSITIVE_INFINITY;
                        return;
                    }
                } else if (cCharAt == 'N' && str.charAt(1) == 'a' && str.charAt(2) == 'N') {
                    this.mValue = Double.NaN;
                    return;
                }
            } else if (length == 4 && str.charAt(0) == '-' && str.charAt(1) == 'I' && str.charAt(2) == 'N' && str.charAt(3) == 'F') {
                this.mValue = Double.NEGATIVE_INFINITY;
                return;
            }
            try {
                this.mValue = Double.parseDouble(str);
            } catch (NumberFormatException unused) {
                throw constructInvalidValue(str);
            }
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            int i12 = i11 - i10;
            if (i12 == 3) {
                char c10 = cArr[i10];
                if (c10 == 'I') {
                    if (cArr[i10 + 1] == 'N' && cArr[i10 + 2] == 'F') {
                        this.mValue = Double.POSITIVE_INFINITY;
                        return;
                    }
                } else if (c10 == 'N' && cArr[i10 + 1] == 'a' && cArr[i10 + 2] == 'N') {
                    this.mValue = Double.NaN;
                    return;
                }
            } else if (i12 == 4 && cArr[i10] == '-' && cArr[i10 + 1] == 'I' && cArr[i10 + 2] == 'N' && cArr[i10 + 3] == 'F') {
                this.mValue = Double.NEGATIVE_INFINITY;
                return;
            }
            String str = new String(cArr, i10, i12);
            try {
                this.mValue = Double.parseDouble(str);
            } catch (NumberFormatException unused) {
                throw constructInvalidValue(str);
            }
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase
        public String getType() {
            return "double";
        }

        public double getValue() {
            return this.mValue;
        }
    }

    public static final class FloatArrayDecoder extends BaseArrayDecoder {
        final FloatDecoder mDecoder;
        float[] mResult;

        public FloatArrayDecoder(FloatDecoder floatDecoder) {
            super(0, 40);
            this.mResult = new float[40];
            this.mDecoder = floatDecoder;
        }

        public FloatArrayDecoder(float[] fArr, int i10, int i11, FloatDecoder floatDecoder) {
            super(i10, i11);
            this.mResult = fArr;
            this.mDecoder = floatDecoder;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public boolean decodeValue(String str) throws IllegalArgumentException {
            this.mDecoder.decode(str);
            this.mResult[this.mStart + this.mCount] = this.mDecoder.getValue();
            int i10 = this.mCount + 1;
            this.mCount = i10;
            return i10 >= this.mEnd;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public boolean decodeValue(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            this.mDecoder.decode(cArr, i10, i11);
            this.mResult[this.mStart + this.mCount] = this.mDecoder.getValue();
            int i12 = this.mCount + 1;
            this.mCount = i12;
            return i12 >= this.mEnd;
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.BaseArrayDecoder
        public void expand() {
            float[] fArr = this.mResult;
            int length = fArr.length;
            int iCalcNewSize = calcNewSize(length);
            float[] fArr2 = new float[iCalcNewSize];
            this.mResult = fArr2;
            System.arraycopy(fArr, this.mStart, fArr2, 0, length);
            this.mStart = 0;
            this.mEnd = iCalcNewSize;
        }

        public float[] getValues() {
            int i10 = this.mCount;
            float[] fArr = new float[i10];
            System.arraycopy(this.mResult, this.mStart, fArr, 0, i10);
            return fArr;
        }
    }

    public static final class FloatDecoder extends DecoderBase {
        protected float mValue;

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(String str) throws IllegalArgumentException {
            int length = str.length();
            if (length == 3) {
                char cCharAt = str.charAt(0);
                if (cCharAt == 'I') {
                    if (str.charAt(1) == 'N' && str.charAt(2) == 'F') {
                        this.mValue = Float.POSITIVE_INFINITY;
                        return;
                    }
                } else if (cCharAt == 'N' && str.charAt(1) == 'a' && str.charAt(2) == 'N') {
                    this.mValue = Float.NaN;
                    return;
                }
            } else if (length == 4 && str.charAt(0) == '-' && str.charAt(1) == 'I' && str.charAt(2) == 'N' && str.charAt(3) == 'F') {
                this.mValue = Float.NEGATIVE_INFINITY;
                return;
            }
            try {
                this.mValue = Float.parseFloat(str);
            } catch (NumberFormatException unused) {
                throw constructInvalidValue(str);
            }
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            int i12 = i11 - i10;
            if (i12 == 3) {
                char c10 = cArr[i10];
                if (c10 == 'I') {
                    if (cArr[i10 + 1] == 'N' && cArr[i10 + 2] == 'F') {
                        this.mValue = Float.POSITIVE_INFINITY;
                        return;
                    }
                } else if (c10 == 'N' && cArr[i10 + 1] == 'a' && cArr[i10 + 2] == 'N') {
                    this.mValue = Float.NaN;
                    return;
                }
            } else if (i12 == 4 && cArr[i10] == '-' && cArr[i10 + 1] == 'I' && cArr[i10 + 2] == 'N' && cArr[i10 + 3] == 'F') {
                this.mValue = Float.NEGATIVE_INFINITY;
                return;
            }
            String str = new String(cArr, i10, i12);
            try {
                this.mValue = Float.parseFloat(str);
            } catch (NumberFormatException unused) {
                throw constructInvalidValue(str);
            }
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase
        public String getType() {
            return "float";
        }

        public float getValue() {
            return this.mValue;
        }
    }

    public static final class IntArrayDecoder extends BaseArrayDecoder {
        final IntDecoder mDecoder;
        int[] mResult;

        public IntArrayDecoder(IntDecoder intDecoder) {
            super(0, 40);
            this.mResult = new int[40];
            this.mDecoder = intDecoder;
        }

        public IntArrayDecoder(int[] iArr, int i10, int i11, IntDecoder intDecoder) {
            super(i10, i11);
            this.mResult = iArr;
            this.mDecoder = intDecoder;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public boolean decodeValue(String str) throws IllegalArgumentException {
            this.mDecoder.decode(str);
            this.mResult[this.mStart + this.mCount] = this.mDecoder.getValue();
            int i10 = this.mCount + 1;
            this.mCount = i10;
            return i10 >= this.mEnd;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public boolean decodeValue(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            this.mDecoder.decode(cArr, i10, i11);
            this.mResult[this.mStart + this.mCount] = this.mDecoder.getValue();
            int i12 = this.mCount + 1;
            this.mCount = i12;
            return i12 >= this.mEnd;
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.BaseArrayDecoder
        public void expand() {
            int[] iArr = this.mResult;
            int length = iArr.length;
            int iCalcNewSize = calcNewSize(length);
            int[] iArr2 = new int[iCalcNewSize];
            this.mResult = iArr2;
            System.arraycopy(iArr, this.mStart, iArr2, 0, length);
            this.mStart = 0;
            this.mEnd = iCalcNewSize;
        }

        public int[] getValues() {
            int i10 = this.mCount;
            int[] iArr = new int[i10];
            System.arraycopy(this.mResult, this.mStart, iArr, 0, i10);
            return iArr;
        }
    }

    public static final class IntDecoder extends DecoderBase {
        protected int mValue;

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(String str) throws IllegalArgumentException {
            int length = str.length();
            char cCharAt = str.charAt(0);
            boolean z10 = cCharAt == '-';
            int iSkipSignAndZeroes = (z10 || cCharAt == '+') ? skipSignAndZeroes(str, cCharAt, true, length) : skipSignAndZeroes(str, cCharAt, false, length);
            int i10 = this.mNextPtr;
            int i11 = length - i10;
            if (i11 == 0) {
                if (z10) {
                    iSkipSignAndZeroes = -iSkipSignAndZeroes;
                }
                this.mValue = iSkipSignAndZeroes;
                return;
            }
            verifyDigits(str, i10, length);
            if (i11 <= 8) {
                int i12 = DecoderBase.parseInt(iSkipSignAndZeroes, str, i10, i11 + i10);
                if (z10) {
                    i12 = -i12;
                }
                this.mValue = i12;
                return;
            }
            if (i11 == 9 && iSkipSignAndZeroes < 3) {
                long j = (iSkipSignAndZeroes == 2 ? 2000000000L : 1000000000L) + ((long) DecoderBase.parseInt(str, i10, i11 + i10));
                if (z10) {
                    long j10 = -j;
                    if (j10 >= -2147483648L) {
                        this.mValue = (int) j10;
                        return;
                    }
                } else if (j <= 2147483647L) {
                    this.mValue = (int) j;
                    return;
                }
            }
            throw new IllegalArgumentException("value \"" + lexicalDesc(str) + "\" not a valid 32-bit integer: overflow.");
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            char[] cArr2;
            int i12;
            int i13;
            IntDecoder intDecoder;
            int iSkipSignAndZeroes;
            char c10 = cArr[i10];
            boolean z10 = c10 == '-';
            if (z10 || c10 == '+') {
                cArr2 = cArr;
                i12 = i10;
                i13 = i11;
                intDecoder = this;
                iSkipSignAndZeroes = intDecoder.skipSignAndZeroes(cArr2, c10, true, i12, i13);
            } else {
                intDecoder = this;
                cArr2 = cArr;
                i12 = i10;
                i13 = i11;
                iSkipSignAndZeroes = intDecoder.skipSignAndZeroes(cArr2, c10, false, i12, i13);
            }
            int i14 = intDecoder.mNextPtr;
            int i15 = i13 - i14;
            if (i15 == 0) {
                if (z10) {
                    iSkipSignAndZeroes = -iSkipSignAndZeroes;
                }
                intDecoder.mValue = iSkipSignAndZeroes;
                return;
            }
            verifyDigits(cArr2, i12, i13, i14);
            if (i15 <= 8) {
                int i16 = DecoderBase.parseInt(iSkipSignAndZeroes, cArr2, i14, i15 + i14);
                if (z10) {
                    i16 = -i16;
                }
                intDecoder.mValue = i16;
                return;
            }
            if (i15 == 9 && iSkipSignAndZeroes < 3) {
                long j = (iSkipSignAndZeroes == 2 ? 2000000000L : 1000000000L) + ((long) DecoderBase.parseInt(cArr2, i14, i15 + i14));
                if (z10) {
                    long j10 = -j;
                    if (j10 >= -2147483648L) {
                        intDecoder.mValue = (int) j10;
                        return;
                    }
                } else if (j <= 2147483647L) {
                    intDecoder.mValue = (int) j;
                    return;
                }
            }
            throw new IllegalArgumentException(a.c(new StringBuilder("value \""), lexicalDesc(cArr2, i12, i13), "\" not a valid 32-bit integer: overflow."));
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase
        public String getType() {
            return "int";
        }

        public int getValue() {
            return this.mValue;
        }
    }

    public static final class IntegerDecoder extends DecoderBase {
        protected BigInteger mValue;

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(String str) throws IllegalArgumentException {
            try {
                this.mValue = new BigInteger(str);
            } catch (NumberFormatException unused) {
                throw constructInvalidValue(str);
            }
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            String str = new String(cArr, i10, i11 - i10);
            try {
                this.mValue = new BigInteger(str);
            } catch (NumberFormatException unused) {
                throw constructInvalidValue(str);
            }
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase
        public String getType() {
            return "integer";
        }

        public BigInteger getValue() {
            return this.mValue;
        }
    }

    public static final class LongArrayDecoder extends BaseArrayDecoder {
        final LongDecoder mDecoder;
        long[] mResult;

        public LongArrayDecoder(LongDecoder longDecoder) {
            super(0, 40);
            this.mResult = new long[40];
            this.mDecoder = longDecoder;
        }

        public LongArrayDecoder(long[] jArr, int i10, int i11, LongDecoder longDecoder) {
            super(i10, i11);
            this.mResult = jArr;
            this.mDecoder = longDecoder;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public boolean decodeValue(String str) throws IllegalArgumentException {
            this.mDecoder.decode(str);
            this.mResult[this.mStart + this.mCount] = this.mDecoder.getValue();
            int i10 = this.mCount + 1;
            this.mCount = i10;
            return i10 >= this.mEnd;
        }

        @Override // org.codehaus.stax2.typed.TypedArrayDecoder
        public boolean decodeValue(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            this.mDecoder.decode(cArr, i10, i11);
            this.mResult[this.mStart + this.mCount] = this.mDecoder.getValue();
            int i12 = this.mCount + 1;
            this.mCount = i12;
            return i12 >= this.mEnd;
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.BaseArrayDecoder
        public void expand() {
            long[] jArr = this.mResult;
            int length = jArr.length;
            int iCalcNewSize = calcNewSize(length);
            long[] jArr2 = new long[iCalcNewSize];
            this.mResult = jArr2;
            System.arraycopy(jArr, this.mStart, jArr2, 0, length);
            this.mStart = 0;
            this.mEnd = iCalcNewSize;
        }

        public long[] getValues() {
            int i10 = this.mCount;
            long[] jArr = new long[i10];
            System.arraycopy(this.mResult, this.mStart, jArr, 0, i10);
            return jArr;
        }
    }

    public static final class LongDecoder extends DecoderBase {
        protected long mValue;

        private long parseUsingBD(String str, boolean z10) {
            BigInteger bigInteger = new BigInteger(str);
            if (z10) {
                BigInteger bigIntegerNegate = bigInteger.negate();
                if (bigIntegerNegate.compareTo(DecoderBase.BD_MIN_LONG) >= 0) {
                    return bigIntegerNegate.longValue();
                }
            } else if (bigInteger.compareTo(DecoderBase.BD_MAX_LONG) <= 0) {
                return bigInteger.longValue();
            }
            throw new IllegalArgumentException("value \"" + lexicalDesc(str) + "\" not a valid long: overflow.");
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(String str) throws IllegalArgumentException {
            int length = str.length();
            char cCharAt = str.charAt(0);
            boolean z10 = cCharAt == '-';
            int iSkipSignAndZeroes = (z10 || cCharAt == '+') ? skipSignAndZeroes(str, cCharAt, true, length) : skipSignAndZeroes(str, cCharAt, false, length);
            int i10 = this.mNextPtr;
            int i11 = length - i10;
            if (i11 == 0) {
                if (z10) {
                    iSkipSignAndZeroes = -iSkipSignAndZeroes;
                }
                this.mValue = iSkipSignAndZeroes;
                return;
            }
            verifyDigits(str, i10, length);
            if (i11 <= 8) {
                int i12 = DecoderBase.parseInt(iSkipSignAndZeroes, str, i10, i11 + i10);
                if (z10) {
                    i12 = -i12;
                }
                this.mValue = i12;
                return;
            }
            int i13 = i10 - 1;
            int i14 = i11 + 1;
            if (i14 > 18) {
                this.mValue = parseUsingBD(str.substring(i13, i14 + i13), z10);
                return;
            }
            long j = DecoderBase.parseLong(str, i13, i14 + i13);
            if (z10) {
                j = -j;
            }
            this.mValue = j;
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            char[] cArr2;
            int i12;
            int i13;
            LongDecoder longDecoder;
            int iSkipSignAndZeroes;
            char c10 = cArr[i10];
            boolean z10 = c10 == '-';
            if (z10 || c10 == '+') {
                cArr2 = cArr;
                i12 = i10;
                i13 = i11;
                longDecoder = this;
                iSkipSignAndZeroes = longDecoder.skipSignAndZeroes(cArr2, c10, true, i12, i13);
            } else {
                longDecoder = this;
                cArr2 = cArr;
                i12 = i10;
                i13 = i11;
                iSkipSignAndZeroes = longDecoder.skipSignAndZeroes(cArr2, c10, false, i12, i13);
            }
            int i14 = longDecoder.mNextPtr;
            int i15 = i13 - i14;
            if (i15 == 0) {
                if (z10) {
                    iSkipSignAndZeroes = -iSkipSignAndZeroes;
                }
                longDecoder.mValue = iSkipSignAndZeroes;
                return;
            }
            verifyDigits(cArr2, i12, i13, i14);
            if (i15 <= 8) {
                int i16 = DecoderBase.parseInt(iSkipSignAndZeroes, cArr2, i14, i15 + i14);
                if (z10) {
                    i16 = -i16;
                }
                longDecoder.mValue = i16;
                return;
            }
            int i17 = i14 - 1;
            int i18 = i15 + 1;
            if (i18 > 18) {
                longDecoder.mValue = parseUsingBD(new String(cArr2, i17, i18), z10);
                return;
            }
            long j = DecoderBase.parseLong(cArr2, i17, i18 + i17);
            if (z10) {
                j = -j;
            }
            longDecoder.mValue = j;
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase
        public String getType() {
            return "long";
        }

        public long getValue() {
            return this.mValue;
        }
    }

    public static final class QNameDecoder extends DecoderBase {
        final NamespaceContext mNsCtxt;
        protected QName mValue;

        public QNameDecoder(NamespaceContext namespaceContext) {
            this.mNsCtxt = namespaceContext;
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(String str) throws IllegalArgumentException {
            int iIndexOf = str.indexOf(58);
            if (iIndexOf >= 0) {
                this.mValue = resolveQName(str.substring(0, iIndexOf), str.substring(iIndexOf + 1));
            } else {
                this.mValue = resolveQName(str);
            }
        }

        @Override // org.codehaus.stax2.typed.TypedValueDecoder
        public void decode(char[] cArr, int i10, int i11) throws IllegalArgumentException {
            for (int i12 = i10; i12 < i11; i12++) {
                if (cArr[i12] == ':') {
                    this.mValue = resolveQName(new String(cArr, i10, i12 - i10), new String(cArr, i12 + 1, (i11 - i12) - 1));
                    return;
                }
            }
            this.mValue = resolveQName(new String(cArr, i10, i11 - i10));
        }

        @Override // org.codehaus.stax2.ri.typed.ValueDecoderFactory.DecoderBase
        public String getType() {
            return "QName";
        }

        public QName getValue() {
            return this.mValue;
        }

        public QName resolveQName(String str) throws IllegalArgumentException {
            String namespaceURI = this.mNsCtxt.getNamespaceURI("");
            return new QName(namespaceURI != null ? namespaceURI : "", str);
        }

        public QName resolveQName(String str, String str2) throws IllegalArgumentException {
            if (str.length() == 0 || str2.length() == 0) {
                throw constructInvalidValue(str + ":" + str2);
            }
            String namespaceURI = this.mNsCtxt.getNamespaceURI(str);
            if (namespaceURI != null && namespaceURI.length() != 0) {
                return new QName(namespaceURI, str2, str);
            }
            StringBuilder sb2 = new StringBuilder("Value \"");
            sb2.append(lexicalDesc(str + ":" + str2));
            throw new IllegalArgumentException(q.c(sb2, "\" not a valid QName: prefix '", str, "' not bound to a namespace"));
        }
    }

    public BooleanDecoder getBooleanDecoder() {
        if (this.mBooleanDecoder == null) {
            this.mBooleanDecoder = new BooleanDecoder();
        }
        return this.mBooleanDecoder;
    }

    public DecimalDecoder getDecimalDecoder() {
        return new DecimalDecoder();
    }

    public DoubleArrayDecoder getDoubleArrayDecoder() {
        return new DoubleArrayDecoder(getDoubleDecoder());
    }

    public DoubleArrayDecoder getDoubleArrayDecoder(double[] dArr, int i10, int i11) {
        return new DoubleArrayDecoder(dArr, i10, i11, getDoubleDecoder());
    }

    public DoubleDecoder getDoubleDecoder() {
        if (this.mDoubleDecoder == null) {
            this.mDoubleDecoder = new DoubleDecoder();
        }
        return this.mDoubleDecoder;
    }

    public FloatArrayDecoder getFloatArrayDecoder() {
        return new FloatArrayDecoder(getFloatDecoder());
    }

    public FloatArrayDecoder getFloatArrayDecoder(float[] fArr, int i10, int i11) {
        return new FloatArrayDecoder(fArr, i10, i11, getFloatDecoder());
    }

    public FloatDecoder getFloatDecoder() {
        if (this.mFloatDecoder == null) {
            this.mFloatDecoder = new FloatDecoder();
        }
        return this.mFloatDecoder;
    }

    public IntArrayDecoder getIntArrayDecoder() {
        return new IntArrayDecoder(getIntDecoder());
    }

    public IntArrayDecoder getIntArrayDecoder(int[] iArr, int i10, int i11) {
        return new IntArrayDecoder(iArr, i10, i11, getIntDecoder());
    }

    public IntDecoder getIntDecoder() {
        if (this.mIntDecoder == null) {
            this.mIntDecoder = new IntDecoder();
        }
        return this.mIntDecoder;
    }

    public IntegerDecoder getIntegerDecoder() {
        return new IntegerDecoder();
    }

    public LongArrayDecoder getLongArrayDecoder() {
        return new LongArrayDecoder(getLongDecoder());
    }

    public LongArrayDecoder getLongArrayDecoder(long[] jArr, int i10, int i11) {
        return new LongArrayDecoder(jArr, i10, i11, getLongDecoder());
    }

    public LongDecoder getLongDecoder() {
        if (this.mLongDecoder == null) {
            this.mLongDecoder = new LongDecoder();
        }
        return this.mLongDecoder;
    }

    public QNameDecoder getQNameDecoder(NamespaceContext namespaceContext) {
        return new QNameDecoder(namespaceContext);
    }
}
