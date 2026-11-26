package c6;

import androidx.appcompat.widget.z;
import cd.f;
import com.ctc.wstx.io.CharsetNames;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.id3.ApicFrame;
import com.google.android.exoplayer2.metadata.id3.BinaryFrame;
import com.google.android.exoplayer2.metadata.id3.ChapterFrame;
import com.google.android.exoplayer2.metadata.id3.ChapterTocFrame;
import com.google.android.exoplayer2.metadata.id3.CommentFrame;
import com.google.android.exoplayer2.metadata.id3.GeobFrame;
import com.google.android.exoplayer2.metadata.id3.Id3Frame;
import com.google.android.exoplayer2.metadata.id3.MlltFrame;
import com.google.android.exoplayer2.metadata.id3.PrivFrame;
import com.google.android.exoplayer2.metadata.id3.TextInformationFrame;
import com.google.android.exoplayer2.metadata.id3.UrlLinkFrame;
import d7.j0;
import d7.p;
import d7.w;
import d7.x;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Locale;
import k7.c;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class a extends c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final z f5356b = new z();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final InterfaceC0052a f5357a;

    /* JADX INFO: renamed from: c6.a$a, reason: collision with other inner class name */
    public interface InterfaceC0052a {
        boolean a(int i10, int i11, int i12, int i13, int i14);
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f5358a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f5359b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f5360c;

        public b(int i10, int i11, boolean z10) {
            this.f5358a = i10;
            this.f5359b = z10;
            this.f5360c = i11;
        }
    }

    public a(InterfaceC0052a interfaceC0052a) {
        this.f5357a = interfaceC0052a;
    }

    public static PrivFrame A(int i10, x xVar) throws UnsupportedEncodingException {
        byte[] bArr = new byte[i10];
        xVar.c(0, bArr, i10);
        int iK = K(0, bArr);
        String str = new String(bArr, 0, iK, CharsetNames.CS_ISO_LATIN1);
        int i11 = iK + 1;
        return new PrivFrame(str, i10 <= i11 ? j0.f21518f : Arrays.copyOfRange(bArr, i11, i10));
    }

    public static String B(int i10, int i11, String str, byte[] bArr) throws UnsupportedEncodingException {
        return (i11 <= i10 || i11 > bArr.length) ? "" : new String(bArr, i10, i11 - i10, str);
    }

    public static TextInformationFrame C(int i10, x xVar, String str) throws UnsupportedEncodingException {
        if (i10 < 1) {
            return null;
        }
        int iQ = xVar.q();
        String strH = H(iQ);
        int i11 = i10 - 1;
        byte[] bArr = new byte[i11];
        xVar.c(0, bArr, i11);
        return new TextInformationFrame(str, null, new String(bArr, 0, J(0, bArr, iQ), strH));
    }

    public static TextInformationFrame D(int i10, x xVar) throws UnsupportedEncodingException {
        if (i10 < 1) {
            return null;
        }
        int iQ = xVar.q();
        String strH = H(iQ);
        int i11 = i10 - 1;
        byte[] bArr = new byte[i11];
        xVar.c(0, bArr, i11);
        int iJ = J(0, bArr, iQ);
        String str = new String(bArr, 0, iJ, strH);
        int iG = G(iQ) + iJ;
        return new TextInformationFrame("TXXX", str, B(iG, J(iG, bArr, iQ), strH, bArr));
    }

    public static UrlLinkFrame E(int i10, x xVar, String str) throws UnsupportedEncodingException {
        byte[] bArr = new byte[i10];
        xVar.c(0, bArr, i10);
        return new UrlLinkFrame(str, null, new String(bArr, 0, K(0, bArr), CharsetNames.CS_ISO_LATIN1));
    }

    public static UrlLinkFrame F(int i10, x xVar) throws UnsupportedEncodingException {
        if (i10 < 1) {
            return null;
        }
        int iQ = xVar.q();
        String strH = H(iQ);
        int i11 = i10 - 1;
        byte[] bArr = new byte[i11];
        xVar.c(0, bArr, i11);
        int iJ = J(0, bArr, iQ);
        String str = new String(bArr, 0, iJ, strH);
        int iG = G(iQ) + iJ;
        return new UrlLinkFrame("WXXX", str, B(iG, K(iG, bArr), CharsetNames.CS_ISO_LATIN1, bArr));
    }

    public static int G(int i10) {
        return (i10 == 0 || i10 == 3) ? 1 : 2;
    }

    public static String H(int i10) {
        if (i10 == 1) {
            return CharsetNames.CS_UTF16;
        }
        if (i10 != 2) {
            return i10 != 3 ? CharsetNames.CS_ISO_LATIN1 : "UTF-8";
        }
        return CharsetNames.CS_UTF16BE;
    }

    public static String I(int i10, int i11, int i12, int i13, int i14) {
        return i10 == 2 ? String.format(Locale.US, "%c%c%c", Integer.valueOf(i11), Integer.valueOf(i12), Integer.valueOf(i13)) : String.format(Locale.US, "%c%c%c%c", Integer.valueOf(i11), Integer.valueOf(i12), Integer.valueOf(i13), Integer.valueOf(i14));
    }

    public static int J(int i10, byte[] bArr, int i11) {
        int iK = K(i10, bArr);
        if (i11 == 0 || i11 == 3) {
            return iK;
        }
        while (iK < bArr.length - 1) {
            if ((iK - i10) % 2 == 0 && bArr[iK + 1] == 0) {
                return iK;
            }
            iK = K(iK + 1, bArr);
        }
        return bArr.length;
    }

    public static int K(int i10, byte[] bArr) {
        while (i10 < bArr.length) {
            if (bArr[i10] == 0) {
                return i10;
            }
            i10++;
        }
        return bArr.length;
    }

    public static int L(int i10, x xVar) {
        byte[] bArr = xVar.f21581a;
        int i11 = xVar.f21582b;
        int i12 = i11;
        while (true) {
            int i13 = i12 + 1;
            if (i13 >= i11 + i10) {
                return i10;
            }
            if ((bArr[i12] & 255) == 255 && bArr[i13] == 0) {
                System.arraycopy(bArr, i12 + 2, bArr, i13, (i10 - (i12 - i11)) - 2);
                i10--;
            }
            i12 = i13;
        }
    }

    public static boolean M(x xVar, int i10, int i11, boolean z10) {
        int iS;
        long jS;
        int iV;
        int i12;
        int i13 = xVar.f21582b;
        while (true) {
            try {
                boolean z11 = true;
                if (xVar.a() < i11) {
                    xVar.A(i13);
                    return true;
                }
                if (i10 >= 3) {
                    iS = xVar.d();
                    jS = xVar.r();
                    iV = xVar.v();
                } else {
                    iS = xVar.s();
                    jS = xVar.s();
                    iV = 0;
                }
                if (iS == 0 && jS == 0 && iV == 0) {
                    xVar.A(i13);
                    return true;
                }
                if (i10 == 4 && !z10) {
                    if ((8421504 & jS) != 0) {
                        xVar.A(i13);
                        return false;
                    }
                    jS = (((jS >> 24) & 255) << 21) | (jS & 255) | (((jS >> 8) & 255) << 7) | (((jS >> 16) & 255) << 14);
                }
                if (i10 == 4) {
                    i12 = (iV & 64) != 0 ? 1 : 0;
                    if ((iV & 1) == 0) {
                        z11 = false;
                    }
                } else {
                    if (i10 == 3) {
                        i12 = (iV & 32) != 0 ? 1 : 0;
                        if ((iV & 128) == 0) {
                        }
                    } else {
                        i12 = 0;
                    }
                    z11 = false;
                }
                if (z11) {
                    i12 += 4;
                }
                if (jS < i12) {
                    xVar.A(i13);
                    return false;
                }
                if (xVar.a() < jS) {
                    xVar.A(i13);
                    return false;
                }
                xVar.B((int) jS);
            } catch (Throwable th2) {
                xVar.A(i13);
                throw th2;
            }
        }
    }

    public static ApicFrame t(x xVar, int i10, int i11) throws UnsupportedEncodingException {
        int iK;
        String strU;
        int iQ = xVar.q();
        String strH = H(iQ);
        int i12 = i10 - 1;
        byte[] bArr = new byte[i12];
        xVar.c(0, bArr, i12);
        if (i11 == 2) {
            strU = "image/" + f.u(new String(bArr, 0, 3, CharsetNames.CS_ISO_LATIN1));
            if ("image/jpg".equals(strU)) {
                strU = "image/jpeg";
            }
            iK = 2;
        } else {
            iK = K(0, bArr);
            strU = f.u(new String(bArr, 0, iK, CharsetNames.CS_ISO_LATIN1));
            if (strU.indexOf(47) == -1) {
                strU = "image/".concat(strU);
            }
        }
        int i13 = bArr[iK + 1] & 255;
        int i14 = iK + 2;
        int iJ = J(i14, bArr, iQ);
        String str = new String(bArr, i14, iJ - i14, strH);
        int iG = G(iQ) + iJ;
        return new ApicFrame(strU, str, i13, i12 <= iG ? j0.f21518f : Arrays.copyOfRange(bArr, iG, i12));
    }

    public static ChapterFrame u(x xVar, int i10, int i11, boolean z10, int i12, InterfaceC0052a interfaceC0052a) throws Throwable {
        int i13 = xVar.f21582b;
        int iK = K(i13, xVar.f21581a);
        String str = new String(xVar.f21581a, i13, iK - i13, CharsetNames.CS_ISO_LATIN1);
        xVar.A(iK + 1);
        int iD = xVar.d();
        int iD2 = xVar.d();
        long jR = xVar.r();
        if (jR == 4294967295L) {
            jR = -1;
        }
        long jR2 = xVar.r();
        long j = jR2 == 4294967295L ? -1L : jR2;
        ArrayList arrayList = new ArrayList();
        int i14 = i13 + i10;
        while (xVar.f21582b < i14) {
            Id3Frame id3FrameX = x(i11, xVar, z10, i12, interfaceC0052a);
            if (id3FrameX != null) {
                arrayList.add(id3FrameX);
            }
        }
        return new ChapterFrame(str, iD, iD2, jR, j, (Id3Frame[]) arrayList.toArray(new Id3Frame[0]));
    }

    public static ChapterTocFrame v(x xVar, int i10, int i11, boolean z10, int i12, InterfaceC0052a interfaceC0052a) throws Throwable {
        int i13 = xVar.f21582b;
        int iK = K(i13, xVar.f21581a);
        String str = new String(xVar.f21581a, i13, iK - i13, CharsetNames.CS_ISO_LATIN1);
        xVar.A(iK + 1);
        int iQ = xVar.q();
        boolean z11 = (iQ & 2) != 0;
        boolean z12 = (iQ & 1) != 0;
        int iQ2 = xVar.q();
        String[] strArr = new String[iQ2];
        for (int i14 = 0; i14 < iQ2; i14++) {
            int i15 = xVar.f21582b;
            int iK2 = K(i15, xVar.f21581a);
            strArr[i14] = new String(xVar.f21581a, i15, iK2 - i15, CharsetNames.CS_ISO_LATIN1);
            xVar.A(iK2 + 1);
        }
        ArrayList arrayList = new ArrayList();
        int i16 = i13 + i10;
        while (xVar.f21582b < i16) {
            Id3Frame id3FrameX = x(i11, xVar, z10, i12, interfaceC0052a);
            if (id3FrameX != null) {
                arrayList.add(id3FrameX);
            }
        }
        return new ChapterTocFrame(str, z11, z12, strArr, (Id3Frame[]) arrayList.toArray(new Id3Frame[0]));
    }

    public static CommentFrame w(int i10, x xVar) throws UnsupportedEncodingException {
        if (i10 < 4) {
            return null;
        }
        int iQ = xVar.q();
        String strH = H(iQ);
        byte[] bArr = new byte[3];
        xVar.c(0, bArr, 3);
        String str = new String(bArr, 0, 3);
        int i11 = i10 - 4;
        byte[] bArr2 = new byte[i11];
        xVar.c(0, bArr2, i11);
        int iJ = J(0, bArr2, iQ);
        String str2 = new String(bArr2, 0, iJ, strH);
        int iG = G(iQ) + iJ;
        return new CommentFrame(str, str2, B(iG, J(iG, bArr2, iQ), strH, bArr2));
    }

    /* JADX WARN: Code duplicated, block: B:137:0x01ac  */
    /* JADX WARN: Code duplicated, block: B:156:0x01e5  */
    /* JADX WARN: Code duplicated, block: B:158:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:166:0x0207  */
    /* JADX WARN: Code duplicated, block: B:168:0x020d  */
    /* JADX WARN: Code duplicated, block: B:174:0x021c A[Catch: all -> 0x0205, UnsupportedEncodingException -> 0x024d, TryCatch #2 {all -> 0x0205, blocks: (B:176:0x022e, B:179:0x024d, B:163:0x0200, B:173:0x0217, B:174:0x021c), top: B:189:0x0112 }] */
    /* JADX WARN: Code duplicated, block: B:176:0x022e A[Catch: all -> 0x0205, UnsupportedEncodingException -> 0x024d, TRY_LEAVE, TryCatch #2 {all -> 0x0205, blocks: (B:176:0x022e, B:179:0x024d, B:163:0x0200, B:173:0x0217, B:174:0x021c), top: B:189:0x0112 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:176:0x022e, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v10 */
    /* JADX WARN: Type inference failed for: r10v12 */
    /* JADX WARN: Type inference failed for: r10v13 */
    /* JADX WARN: Type inference failed for: r10v14 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r10v5 */
    /* JADX WARN: Type inference failed for: r10v7 */
    /* JADX WARN: Type inference failed for: r10v8, types: [int] */
    /* JADX WARN: Type inference failed for: r16v0 */
    /* JADX WARN: Type inference failed for: r16v10, types: [com.google.android.exoplayer2.metadata.id3.Id3Frame] */
    /* JADX WARN: Type inference failed for: r16v11 */
    /* JADX WARN: Type inference failed for: r16v12 */
    /* JADX WARN: Type inference failed for: r16v13 */
    /* JADX WARN: Type inference failed for: r16v17 */
    /* JADX WARN: Type inference failed for: r16v20 */
    /* JADX WARN: Type inference failed for: r16v21 */
    /* JADX WARN: Type inference failed for: r16v22 */
    /* JADX WARN: Type inference failed for: r16v23 */
    /* JADX WARN: Type inference failed for: r16v24 */
    /* JADX WARN: Type inference failed for: r16v4 */
    /* JADX WARN: Type inference failed for: r16v6 */
    /* JADX WARN: Type inference failed for: r16v8 */
    /* JADX WARN: Type inference failed for: r16v9 */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v11, types: [d7.x] */
    /* JADX WARN: Type inference failed for: r1v12, types: [d7.x] */
    /* JADX WARN: Type inference failed for: r1v13 */
    /* JADX WARN: Type inference failed for: r1v18 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v22, types: [d7.x] */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v25 */
    /* JADX WARN: Type inference failed for: r1v33 */
    /* JADX WARN: Type inference failed for: r1v34 */
    /* JADX WARN: Type inference failed for: r1v35 */
    /* JADX WARN: Type inference failed for: r1v36 */
    /* JADX WARN: Type inference failed for: r1v5 */
    /* JADX WARN: Type inference failed for: r1v6, types: [int] */
    /* JADX WARN: Type inference failed for: r1v8 */
    /* JADX WARN: Type inference failed for: r1v9 */
    public static Id3Frame x(int i10, x xVar, boolean z10, int i11, InterfaceC0052a interfaceC0052a) throws Throwable {
        int iT;
        ?? r10;
        boolean z11;
        boolean z12;
        ?? r16;
        boolean z13;
        boolean z14;
        ?? r11;
        int i12;
        int i13;
        ?? r12;
        int i14;
        x xVar2;
        Id3Frame binaryFrame;
        ?? r13;
        int i15 = i10;
        int iQ = xVar.q();
        int iQ2 = xVar.q();
        int iQ3 = xVar.q();
        int iQ4 = i15 >= 3 ? xVar.q() : 0;
        if (i15 == 4) {
            iT = xVar.t();
            if (!z10) {
                iT = (((iT >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 21) | (iT & SnappyFramed.STREAM_IDENTIFIER_FLAG) | (((iT >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 7) | (((iT >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 14);
            }
        } else {
            iT = i15 == 3 ? xVar.t() : xVar.s();
        }
        int iL = iT;
        int iV = i15 >= 3 ? xVar.v() : 0;
        if (iQ == 0 && iQ2 == 0 && iQ3 == 0 && iQ4 == 0 && iL == 0 && iV == 0) {
            xVar.A(xVar.f21583c);
            return null;
        }
        int i16 = xVar.f21582b + iL;
        if (i16 > xVar.f21583c) {
            p.f("Id3Decoder", "Frame size exceeds remaining tag data");
            xVar.A(xVar.f21583c);
            return null;
        }
        if (interfaceC0052a != null) {
            r10 = iQ2;
            if (!interfaceC0052a.a(i15, iQ, iQ2, iQ3, iQ4)) {
                i15 = i15;
                xVar.A(i16);
                return null;
            }
        } else {
            r10 = iQ2;
        }
        i15 = i15;
        if (i15 == 3) {
            z11 = (iV & 128) != 0;
            z13 = (iV & 64) != 0;
            z14 = false;
            r16 = (iV & 32) != 0;
            z12 = z11;
        } else if (i15 == 4) {
            boolean z15 = (iV & 64) != 0;
            boolean z16 = (iV & 8) != 0;
            z13 = (iV & 4) != 0;
            z14 = (iV & 2) != 0;
            z12 = (iV & 1) != 0;
            boolean z17 = z16;
            r16 = z15;
            z11 = z17;
        } else {
            z11 = false;
            z12 = false;
            r16 = 0;
            z13 = false;
            z14 = false;
        }
        if (z11 || z13) {
            p.f("Id3Decoder", "Skipping unsupported compressed or encrypted frame");
            xVar.A(i16);
            return null;
        }
        if (r16 != 0) {
            iL--;
            xVar.B(1);
        }
        if (z12) {
            iL -= 4;
            xVar.B(4);
        }
        if (z14) {
            iL = L(iL, xVar);
        }
        try {
            try {
                try {
                    try {
                        if (iQ == 84 && r10 == 88 && iQ3 == 88 && (i15 == 2 || iQ4 == 88)) {
                            binaryFrame = D(iL, xVar);
                        } else if (iQ == 84) {
                            binaryFrame = C(iL, xVar, I(i15, iQ, r10, iQ3, iQ4));
                        } else {
                            if (iQ != 87 || r10 != 88 || iQ3 != 88 || (i15 != 2 && iQ4 != 88)) {
                                if (iQ == 87) {
                                    binaryFrame = E(iL, xVar, I(i15, iQ, r10, iQ3, iQ4));
                                } else {
                                    r16 = 0;
                                    try {
                                        if (iQ == 80 && r10 == 82 && iQ3 == 73 && iQ4 == 86) {
                                            binaryFrame = A(iL, xVar);
                                        } else if (iQ == 71 && r10 == 69 && iQ3 == 79 && (iQ4 == 66 || i15 == 2)) {
                                            binaryFrame = y(iL, xVar);
                                        } else if (i15 == 2) {
                                            if (iQ == 80 && r10 == 73 && iQ3 == 67) {
                                                binaryFrame = t(xVar, iL, i15);
                                            } else if (iQ != 67 && r10 == 79 && iQ3 == 77 && (iQ4 == 77 || i15 == 2)) {
                                                binaryFrame = w(iL, xVar);
                                            } else if (iQ != 67 && r10 == 72 && iQ3 == 65 && iQ4 == 80) {
                                                int i17 = iL;
                                                i12 = iQ3;
                                                i13 = i17;
                                                r13 = r10;
                                                i14 = iQ4;
                                                try {
                                                    binaryFrame = u(xVar, i13, i15, z10, i11, interfaceC0052a);
                                                    i15 = i10;
                                                    r10 = xVar;
                                                    r16 = r16;
                                                } catch (UnsupportedEncodingException unused) {
                                                    r10 = xVar;
                                                    p.f("Id3Decoder", "Unsupported character encoding");
                                                    r10.A(i16);
                                                    return r16;
                                                } catch (Throwable th2) {
                                                    th = th2;
                                                    r11 = xVar;
                                                    r11.A(i16);
                                                    throw th;
                                                }
                                            } else {
                                                int i18 = iL;
                                                i12 = iQ3;
                                                i13 = i18;
                                                r12 = r10;
                                                i14 = iQ4;
                                                if (iQ != 67 && r12 == 84 && i12 == 79 && i14 == 67) {
                                                    i15 = i10;
                                                    x xVar3 = xVar;
                                                    binaryFrame = v(xVar3, i13, i15, z10, i11, interfaceC0052a);
                                                    r10 = xVar3;
                                                    r13 = r12;
                                                    r16 = r16;
                                                } else {
                                                    i15 = i10;
                                                    xVar2 = xVar;
                                                    if (iQ != 77 && r12 == 76 && i12 == 76 && i14 == 84) {
                                                        binaryFrame = z(i13, xVar2);
                                                    } else {
                                                        String strI = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr = new byte[i13];
                                                        xVar2.c(0, bArr, i13);
                                                        binaryFrame = new BinaryFrame(strI, bArr);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    }
                                                }
                                            }
                                        } else if (iQ == 65 && r10 == 80 && iQ3 == 73 && iQ4 == 67) {
                                            binaryFrame = t(xVar, iL, i15);
                                        } else {
                                            if (iQ != 67) {
                                            }
                                            if (iQ != 67) {
                                                int i19 = iL;
                                                i12 = iQ3;
                                                i13 = i19;
                                                r12 = r10;
                                                i14 = iQ4;
                                                if (iQ != 67) {
                                                    i15 = i10;
                                                    xVar2 = xVar;
                                                    if (iQ != 77) {
                                                        String strI2 = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr2 = new byte[i13];
                                                        xVar2.c(0, bArr2, i13);
                                                        binaryFrame = new BinaryFrame(strI2, bArr2);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    } else {
                                                        String strI3 = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr3 = new byte[i13];
                                                        xVar2.c(0, bArr3, i13);
                                                        binaryFrame = new BinaryFrame(strI3, bArr3);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    }
                                                } else {
                                                    i15 = i10;
                                                    xVar2 = xVar;
                                                    if (iQ != 77) {
                                                        String strI4 = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr4 = new byte[i13];
                                                        xVar2.c(0, bArr4, i13);
                                                        binaryFrame = new BinaryFrame(strI4, bArr4);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    } else {
                                                        String strI5 = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr5 = new byte[i13];
                                                        xVar2.c(0, bArr5, i13);
                                                        binaryFrame = new BinaryFrame(strI5, bArr5);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    }
                                                }
                                            } else {
                                                int i110 = iL;
                                                i12 = iQ3;
                                                i13 = i110;
                                                r12 = r10;
                                                i14 = iQ4;
                                                if (iQ != 67) {
                                                    i15 = i10;
                                                    xVar2 = xVar;
                                                    if (iQ != 77) {
                                                        String strI6 = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr6 = new byte[i13];
                                                        xVar2.c(0, bArr6, i13);
                                                        binaryFrame = new BinaryFrame(strI6, bArr6);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    } else {
                                                        String strI7 = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr7 = new byte[i13];
                                                        xVar2.c(0, bArr7, i13);
                                                        binaryFrame = new BinaryFrame(strI7, bArr7);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    }
                                                } else {
                                                    i15 = i10;
                                                    xVar2 = xVar;
                                                    if (iQ != 77) {
                                                        String strI8 = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr8 = new byte[i13];
                                                        xVar2.c(0, bArr8, i13);
                                                        binaryFrame = new BinaryFrame(strI8, bArr8);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    } else {
                                                        String strI9 = I(i15, iQ, r12 == true ? 1 : 0, i12, i14);
                                                        byte[] bArr9 = new byte[i13];
                                                        xVar2.c(0, bArr9, i13);
                                                        binaryFrame = new BinaryFrame(strI9, bArr9);
                                                        r10 = xVar2;
                                                        r13 = r12;
                                                        r16 = r16;
                                                    }
                                                }
                                            }
                                        }
                                        int i20 = iL;
                                        i12 = iQ3;
                                        i13 = i20;
                                        r13 = r10;
                                        i14 = iQ4;
                                        r10 = xVar;
                                        r16 = r16;
                                    } catch (UnsupportedEncodingException unused2) {
                                        r10 = xVar;
                                    }
                                }
                                if (binaryFrame == null) {
                                    r10 = xVar2;
                                    r13 = r12;
                                    r16 = r16;
                                    p.f("Id3Decoder", "Failed to decode frame: id=" + I(i15, iQ, r13, i12, i14) + ", frameSize=" + i13);
                                }
                                r10 = xVar2;
                                r13 = r12;
                                r16 = r16;
                                r10.A(i16);
                                return binaryFrame;
                            }
                            binaryFrame = F(iL, xVar);
                        }
                        int i21 = iL;
                        i12 = iQ3;
                        i13 = i21;
                        r13 = r10;
                        i14 = iQ4;
                        r10 = xVar;
                        r16 = 0;
                        if (binaryFrame == null) {
                            r10 = xVar2;
                            r13 = r12;
                            r16 = r16;
                            p.f("Id3Decoder", "Failed to decode frame: id=" + I(i15, iQ, r13, i12, i14) + ", frameSize=" + i13);
                        }
                        r10 = xVar2;
                        r13 = r12;
                        r16 = r16;
                        r10.A(i16);
                        return binaryFrame;
                    } catch (Throwable th3) {
                        th = th3;
                        r11 = r10;
                    }
                } catch (Throwable th4) {
                    th = th4;
                    r11 = xVar;
                }
            } catch (UnsupportedEncodingException unused3) {
                r10 = xVar;
                r16 = 0;
            }
        } catch (UnsupportedEncodingException unused4) {
        }
    }

    public static GeobFrame y(int i10, x xVar) throws UnsupportedEncodingException {
        int iQ = xVar.q();
        String strH = H(iQ);
        int i11 = i10 - 1;
        byte[] bArr = new byte[i11];
        xVar.c(0, bArr, i11);
        int iK = K(0, bArr);
        String str = new String(bArr, 0, iK, CharsetNames.CS_ISO_LATIN1);
        int i12 = iK + 1;
        int iJ = J(i12, bArr, iQ);
        String strB = B(i12, iJ, strH, bArr);
        int iG = G(iQ) + iJ;
        int iJ2 = J(iG, bArr, iQ);
        String strB2 = B(iG, iJ2, strH, bArr);
        int iG2 = G(iQ) + iJ2;
        return new GeobFrame(str, strB, strB2, i11 <= iG2 ? j0.f21518f : Arrays.copyOfRange(bArr, iG2, i11));
    }

    public static MlltFrame z(int i10, x xVar) {
        int iV = xVar.v();
        int iS = xVar.s();
        int iS2 = xVar.s();
        int iQ = xVar.q();
        int iQ2 = xVar.q();
        w wVar = new w();
        wVar.i(xVar.f21583c, xVar.f21581a);
        wVar.j(xVar.f21582b * 8);
        int i11 = ((i10 - 10) * 8) / (iQ + iQ2);
        int[] iArr = new int[i11];
        int[] iArr2 = new int[i11];
        for (int i12 = 0; i12 < i11; i12++) {
            int iF = wVar.f(iQ);
            int iF2 = wVar.f(iQ2);
            iArr[i12] = iF;
            iArr2[i12] = iF2;
        }
        return new MlltFrame(iV, iS, iS2, iArr, iArr2);
    }

    @Override // k7.c
    public final Metadata i(y5.b bVar, ByteBuffer byteBuffer) {
        return s(byteBuffer.limit(), byteBuffer.array());
    }

    /* JADX WARN: Code duplicated, block: B:30:0x008c  */
    /* JADX WARN: Code duplicated, block: B:34:0x009b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:35:0x009c  */
    /* JADX WARN: Code duplicated, block: B:37:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:40:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:43:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:51:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:57:0x00d5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:59:0x00c7 A[SYNTHETIC] */
    public final Metadata s(int i10, byte[] bArr) throws Throwable {
        boolean z10;
        b bVar;
        int i11;
        int i12;
        int iL;
        Id3Frame id3FrameX;
        ArrayList arrayList = new ArrayList();
        x xVar = new x(bArr, i10);
        boolean z11 = false;
        if (xVar.a() < 10) {
            p.f("Id3Decoder", "Data too short to be an ID3 tag");
        } else {
            int iS = xVar.s();
            if (iS == 4801587) {
                int iQ = xVar.q();
                xVar.B(1);
                int iQ2 = xVar.q();
                int iP = xVar.p();
                if (iQ != 2) {
                    if (iQ == 3) {
                        if ((iQ2 & 64) != 0) {
                            int iD = xVar.d();
                            xVar.B(iD);
                            iP -= iD + 4;
                        }
                    } else if (iQ == 4) {
                        if ((iQ2 & 64) != 0) {
                            int iP2 = xVar.p();
                            xVar.B(iP2 - 4);
                            iP -= iP2;
                        }
                        if ((iQ2 & 16) != 0) {
                            iP -= 10;
                        }
                    } else {
                        a9.b.e(iQ, "Skipped ID3 tag with unsupported majorVersion=", "Id3Decoder");
                    }
                    if (iQ < 4) {
                        z10 = false;
                    } else {
                        z10 = false;
                    }
                    bVar = new b(iQ, iP, z10);
                } else if ((iQ2 & 64) != 0) {
                    p.f("Id3Decoder", "Skipped ID3 tag with majorVersion=2 and undefined compression scheme");
                } else {
                    if (iQ < 4 || (iQ2 & 128) == 0) {
                        z10 = false;
                    } else {
                        z10 = true;
                    }
                    bVar = new b(iQ, iP, z10);
                }
                if (bVar == null) {
                    return null;
                }
                i11 = bVar.f5358a;
                int i13 = xVar.f21582b;
                i12 = i11 == 2 ? 6 : 10;
                iL = bVar.f5360c;
                if (bVar.f5359b) {
                    iL = L(iL, xVar);
                }
                xVar.z(i13 + iL);
                if (!M(xVar, i11, i12, false)) {
                    if (i11 == 4 || !M(xVar, 4, i12, true)) {
                        a9.b.e(i11, "Failed to validate ID3 tag with majorVersion=", "Id3Decoder");
                        return null;
                    }
                    z11 = true;
                }
                while (xVar.a() >= i12) {
                    id3FrameX = x(i11, xVar, z11, i12, this.f5357a);
                    if (id3FrameX != null) {
                        arrayList.add(id3FrameX);
                    }
                }
                return new Metadata(arrayList);
            }
            p.f("Id3Decoder", "Unexpected first three bytes of ID3 tag header: 0x".concat(String.format("%06X", Integer.valueOf(iS))));
        }
        bVar = null;
        if (bVar == null) {
            return null;
        }
        i11 = bVar.f5358a;
        int i14 = xVar.f21582b;
        if (i11 == 2) {
        }
        iL = bVar.f5360c;
        if (bVar.f5359b) {
            iL = L(iL, xVar);
        }
        xVar.z(i14 + iL);
        if (!M(xVar, i11, i12, false)) {
            if (i11 == 4) {
            }
            a9.b.e(i11, "Failed to validate ID3 tag with majorVersion=", "Id3Decoder");
            return null;
        }
        while (xVar.a() >= i12) {
            id3FrameX = x(i11, xVar, z11, i12, this.f5357a);
            if (id3FrameX != null) {
                arrayList.add(id3FrameX);
            }
        }
        return new Metadata(arrayList);
    }
}
