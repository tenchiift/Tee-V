package k4;

import b5.m;
import b5.r;
import com.ctc.wstx.io.CharsetNames;
import java.nio.charset.Charset;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f26208a = r.g("ID3");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Charset[] f26209b = {Charset.forName(CharsetNames.CS_ISO_LATIN1), Charset.forName(CharsetNames.CS_UTF16LE), Charset.forName(CharsetNames.CS_UTF16BE), Charset.forName("UTF-8")};

    public static boolean a(m mVar, boolean z10) {
        mVar.w(0);
        while (mVar.a() >= 10 && mVar.e() != 0) {
            long jO = mVar.o();
            if (z10) {
                if (jO <= mVar.a() - 2 && ((1 & mVar.s()) == 0 || mVar.a() >= 4)) {
                    mVar.x((int) jO);
                }
            } else if ((8421504 & jO) == 0) {
                jO = (((jO >> 24) & 127) << 21) | (jO & 127) | (((jO >> 8) & 127) << 7) | (((jO >> 16) & 127) << 14);
                if (jO <= mVar.a() - 2) {
                    mVar.x((int) jO);
                }
            }
            return false;
        }
        return true;
    }

    public static void b(m mVar, boolean z10) {
        int i10;
        mVar.w(0);
        byte[] bArr = mVar.f4523a;
        while (mVar.a() >= 10 && mVar.e() != 0) {
            int iQ = z10 ? mVar.q() : mVar.m();
            int iS = mVar.s();
            if ((iS & 1) != 0) {
                int i11 = mVar.f4524b;
                System.arraycopy(bArr, i11 + 4, bArr, i11, mVar.a() - 4);
                iQ -= 4;
                i10 = iS & (-2);
                mVar.v(mVar.f4525c - 4);
            } else {
                i10 = iS;
            }
            if ((i10 & 2) != 0) {
                int i12 = mVar.f4524b + 1;
                int i13 = i12;
                int i14 = 0;
                while (true) {
                    i14++;
                    if (i14 >= iQ) {
                        break;
                    }
                    if ((bArr[i12 - 1] & 255) == 255 && bArr[i12] == 0) {
                        i12++;
                        iQ--;
                    }
                    bArr[i13] = bArr[i12];
                    i13++;
                    i12++;
                }
                mVar.v(mVar.f4525c - (i12 - i13));
                System.arraycopy(bArr, i12, bArr, i13, mVar.a() - i12);
                i10 &= -3;
            }
            if (i10 != iS || z10) {
                int i15 = mVar.f4524b;
                bArr[i15 - 6] = (byte) ((iQ >> 21) & 127);
                bArr[i15 - 5] = (byte) ((iQ >> 14) & 127);
                bArr[i15 - 4] = (byte) ((iQ >> 7) & 127);
                bArr[i15 - 3] = (byte) (iQ & 127);
                bArr[i15 - 2] = (byte) (i10 >> 8);
                bArr[i15 - 1] = (byte) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
            }
            mVar.x(iQ);
        }
    }
}
