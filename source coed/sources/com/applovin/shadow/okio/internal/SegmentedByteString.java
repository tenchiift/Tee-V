package com.applovin.shadow.okio.internal;

import a8.d;
import androidx.appcompat.widget.p;
import androidx.appcompat.widget.q;
import cc.r;
import com.applovin.shadow.okio.Buffer;
import com.applovin.shadow.okio.ByteString;
import com.applovin.shadow.okio.C0410SegmentedByteString;
import com.applovin.shadow.okio.Segment;

/* JADX INFO: renamed from: com.applovin.shadow.okio.internal.-SegmentedByteString, reason: invalid class name */
/* JADX INFO: loaded from: classes.dex */
public final class SegmentedByteString {
    public static final int binarySearch(int[] iArr, int i10, int i11, int i12) {
        int i13 = i12 - 1;
        while (i11 <= i13) {
            int i14 = (i11 + i13) >>> 1;
            int i15 = iArr[i14];
            if (i15 < i10) {
                i11 = i14 + 1;
            } else {
                if (i15 <= i10) {
                    return i14;
                }
                i13 = i14 - 1;
            }
        }
        return (-i11) - 1;
    }

    public static final void commonCopyInto(C0410SegmentedByteString c0410SegmentedByteString, int i10, byte[] bArr, int i11, int i12) {
        long j = i12;
        com.applovin.shadow.okio.SegmentedByteString.checkOffsetAndCount(c0410SegmentedByteString.size(), i10, j);
        com.applovin.shadow.okio.SegmentedByteString.checkOffsetAndCount(bArr.length, i11, j);
        int i13 = i12 + i10;
        int iSegment = segment(c0410SegmentedByteString, i10);
        while (i10 < i13) {
            int i14 = iSegment == 0 ? 0 : c0410SegmentedByteString.getDirectory$okio()[iSegment - 1];
            int i15 = c0410SegmentedByteString.getDirectory$okio()[iSegment] - i14;
            int i16 = c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length + iSegment];
            int iMin = Math.min(i13, i15 + i14) - i10;
            int i17 = (i10 - i14) + i16;
            d.c(c0410SegmentedByteString.getSegments$okio()[iSegment], i11, i17, bArr, i17 + iMin);
            i11 += iMin;
            i10 += iMin;
            iSegment++;
        }
    }

    public static final boolean commonEquals(C0410SegmentedByteString c0410SegmentedByteString, Object obj) {
        if (obj == c0410SegmentedByteString) {
            return true;
        }
        if (obj instanceof ByteString) {
            ByteString byteString = (ByteString) obj;
            if (byteString.size() == c0410SegmentedByteString.size() && c0410SegmentedByteString.rangeEquals(0, byteString, 0, c0410SegmentedByteString.size())) {
                return true;
            }
        }
        return false;
    }

    public static final int commonGetSize(C0410SegmentedByteString c0410SegmentedByteString) {
        return c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length - 1];
    }

    public static final int commonHashCode(C0410SegmentedByteString c0410SegmentedByteString) {
        int hashCode$okio = c0410SegmentedByteString.getHashCode$okio();
        if (hashCode$okio != 0) {
            return hashCode$okio;
        }
        int length = c0410SegmentedByteString.getSegments$okio().length;
        int i10 = 0;
        int i11 = 0;
        int i12 = 1;
        while (i10 < length) {
            int i13 = c0410SegmentedByteString.getDirectory$okio()[length + i10];
            int i14 = c0410SegmentedByteString.getDirectory$okio()[i10];
            byte[] bArr = c0410SegmentedByteString.getSegments$okio()[i10];
            int i15 = (i14 - i11) + i13;
            while (i13 < i15) {
                i12 = (i12 * 31) + bArr[i13];
                i13++;
            }
            i10++;
            i11 = i14;
        }
        c0410SegmentedByteString.setHashCode$okio(i12);
        return i12;
    }

    public static final byte commonInternalGet(C0410SegmentedByteString c0410SegmentedByteString, int i10) {
        com.applovin.shadow.okio.SegmentedByteString.checkOffsetAndCount(c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length - 1], i10, 1L);
        int iSegment = segment(c0410SegmentedByteString, i10);
        return c0410SegmentedByteString.getSegments$okio()[iSegment][(i10 - (iSegment == 0 ? 0 : c0410SegmentedByteString.getDirectory$okio()[iSegment - 1])) + c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length + iSegment]];
    }

    public static final boolean commonRangeEquals(C0410SegmentedByteString c0410SegmentedByteString, int i10, ByteString byteString, int i11, int i12) {
        if (i10 < 0 || i10 > c0410SegmentedByteString.size() - i12) {
            return false;
        }
        int i13 = i12 + i10;
        int iSegment = segment(c0410SegmentedByteString, i10);
        while (i10 < i13) {
            int i14 = iSegment == 0 ? 0 : c0410SegmentedByteString.getDirectory$okio()[iSegment - 1];
            int i15 = c0410SegmentedByteString.getDirectory$okio()[iSegment] - i14;
            int i16 = c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length + iSegment];
            int iMin = Math.min(i13, i15 + i14) - i10;
            if (!byteString.rangeEquals(i11, c0410SegmentedByteString.getSegments$okio()[iSegment], (i10 - i14) + i16, iMin)) {
                return false;
            }
            i11 += iMin;
            i10 += iMin;
            iSegment++;
        }
        return true;
    }

    public static final boolean commonRangeEquals(C0410SegmentedByteString c0410SegmentedByteString, int i10, byte[] bArr, int i11, int i12) {
        if (i10 < 0 || i10 > c0410SegmentedByteString.size() - i12 || i11 < 0 || i11 > bArr.length - i12) {
            return false;
        }
        int i13 = i12 + i10;
        int iSegment = segment(c0410SegmentedByteString, i10);
        while (i10 < i13) {
            int i14 = iSegment == 0 ? 0 : c0410SegmentedByteString.getDirectory$okio()[iSegment - 1];
            int i15 = c0410SegmentedByteString.getDirectory$okio()[iSegment] - i14;
            int i16 = c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length + iSegment];
            int iMin = Math.min(i13, i15 + i14) - i10;
            if (!com.applovin.shadow.okio.SegmentedByteString.arrayRangeEquals(c0410SegmentedByteString.getSegments$okio()[iSegment], (i10 - i14) + i16, bArr, i11, iMin)) {
                return false;
            }
            i11 += iMin;
            i10 += iMin;
            iSegment++;
        }
        return true;
    }

    public static final ByteString commonSubstring(C0410SegmentedByteString c0410SegmentedByteString, int i10, int i11) {
        int iResolveDefaultParameter = com.applovin.shadow.okio.SegmentedByteString.resolveDefaultParameter(c0410SegmentedByteString, i11);
        if (i10 < 0) {
            throw new IllegalArgumentException(q.d(i10, "beginIndex=", " < 0").toString());
        }
        if (iResolveDefaultParameter > c0410SegmentedByteString.size()) {
            StringBuilder sbB = p.b(iResolveDefaultParameter, "endIndex=", " > length(");
            sbB.append(c0410SegmentedByteString.size());
            sbB.append(')');
            throw new IllegalArgumentException(sbB.toString().toString());
        }
        int i12 = iResolveDefaultParameter - i10;
        if (i12 < 0) {
            throw new IllegalArgumentException(p.a(iResolveDefaultParameter, "endIndex=", i10, " < beginIndex=").toString());
        }
        if (i10 == 0 && iResolveDefaultParameter == c0410SegmentedByteString.size()) {
            return c0410SegmentedByteString;
        }
        if (i10 == iResolveDefaultParameter) {
            return ByteString.EMPTY;
        }
        int iSegment = segment(c0410SegmentedByteString, i10);
        int iSegment2 = segment(c0410SegmentedByteString, iResolveDefaultParameter - 1);
        byte[][] bArr = (byte[][]) d.g(c0410SegmentedByteString.getSegments$okio(), iSegment, iSegment2 + 1);
        int[] iArr = new int[bArr.length * 2];
        if (iSegment <= iSegment2) {
            int i13 = iSegment;
            int i14 = 0;
            while (true) {
                iArr[i14] = Math.min(c0410SegmentedByteString.getDirectory$okio()[i13] - i10, i12);
                int i15 = i14 + 1;
                iArr[i14 + bArr.length] = c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length + i13];
                if (i13 == iSegment2) {
                    break;
                }
                i13++;
                i14 = i15;
            }
        }
        int i16 = iSegment != 0 ? c0410SegmentedByteString.getDirectory$okio()[iSegment - 1] : 0;
        int length = bArr.length;
        iArr[length] = (i10 - i16) + iArr[length];
        return new C0410SegmentedByteString(bArr, iArr);
    }

    public static final byte[] commonToByteArray(C0410SegmentedByteString c0410SegmentedByteString) {
        byte[] bArr = new byte[c0410SegmentedByteString.size()];
        int length = c0410SegmentedByteString.getSegments$okio().length;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        while (i10 < length) {
            int i13 = c0410SegmentedByteString.getDirectory$okio()[length + i10];
            int i14 = c0410SegmentedByteString.getDirectory$okio()[i10];
            int i15 = i14 - i11;
            d.c(c0410SegmentedByteString.getSegments$okio()[i10], i12, i13, bArr, i13 + i15);
            i12 += i15;
            i10++;
            i11 = i14;
        }
        return bArr;
    }

    public static final void commonWrite(C0410SegmentedByteString c0410SegmentedByteString, Buffer buffer, int i10, int i11) {
        int i12 = i10 + i11;
        int iSegment = segment(c0410SegmentedByteString, i10);
        while (i10 < i12) {
            int i13 = iSegment == 0 ? 0 : c0410SegmentedByteString.getDirectory$okio()[iSegment - 1];
            int i14 = c0410SegmentedByteString.getDirectory$okio()[iSegment] - i13;
            int i15 = c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length + iSegment];
            int iMin = Math.min(i12, i14 + i13) - i10;
            int i16 = (i10 - i13) + i15;
            Segment segment = new Segment(c0410SegmentedByteString.getSegments$okio()[iSegment], i16, i16 + iMin, true, false);
            Segment segment2 = buffer.head;
            if (segment2 == null) {
                segment.prev = segment;
                segment.next = segment;
                buffer.head = segment;
            } else {
                segment2.prev.push(segment);
            }
            i10 += iMin;
            iSegment++;
        }
        buffer.setSize$okio(buffer.size() + ((long) i11));
    }

    private static final void forEachSegment(C0410SegmentedByteString c0410SegmentedByteString, int i10, int i11, pc.q<? super byte[], ? super Integer, ? super Integer, r> qVar) {
        int iSegment = segment(c0410SegmentedByteString, i10);
        while (i10 < i11) {
            int i12 = iSegment == 0 ? 0 : c0410SegmentedByteString.getDirectory$okio()[iSegment - 1];
            int i13 = c0410SegmentedByteString.getDirectory$okio()[iSegment] - i12;
            int i14 = c0410SegmentedByteString.getDirectory$okio()[c0410SegmentedByteString.getSegments$okio().length + iSegment];
            int iMin = Math.min(i11, i13 + i12) - i10;
            qVar.invoke(c0410SegmentedByteString.getSegments$okio()[iSegment], Integer.valueOf((i10 - i12) + i14), Integer.valueOf(iMin));
            i10 += iMin;
            iSegment++;
        }
    }

    public static final void forEachSegment(C0410SegmentedByteString c0410SegmentedByteString, pc.q<? super byte[], ? super Integer, ? super Integer, r> qVar) {
        int length = c0410SegmentedByteString.getSegments$okio().length;
        int i10 = 0;
        int i11 = 0;
        while (i10 < length) {
            int i12 = c0410SegmentedByteString.getDirectory$okio()[length + i10];
            int i13 = c0410SegmentedByteString.getDirectory$okio()[i10];
            qVar.invoke(c0410SegmentedByteString.getSegments$okio()[i10], Integer.valueOf(i12), Integer.valueOf(i13 - i11));
            i10++;
            i11 = i13;
        }
    }

    public static final int segment(C0410SegmentedByteString c0410SegmentedByteString, int i10) {
        int iBinarySearch = binarySearch(c0410SegmentedByteString.getDirectory$okio(), i10 + 1, 0, c0410SegmentedByteString.getSegments$okio().length);
        return iBinarySearch >= 0 ? iBinarySearch : ~iBinarySearch;
    }
}
