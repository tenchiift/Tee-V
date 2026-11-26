package z6;

import android.text.SpannableStringBuilder;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.text.style.TypefaceSpan;
import android.text.style.UnderlineSpan;
import androidx.appcompat.widget.p;
import d7.j0;
import d7.x;
import java.util.List;
import org.iq80.snappy.SnappyFramed;
import p9.c;
import r6.d;
import r6.f;

/* JADX INFO: loaded from: classes.dex */
public final class a extends r6.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f37372b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f37373c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f37374d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f37375e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f37376f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f37377g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f37378h;

    public a(List<byte[]> list) {
        super("Tx3gDecoder");
        this.f37372b = new x();
        if (list.size() != 1 || (list.get(0).length != 48 && list.get(0).length != 53)) {
            this.f37374d = 0;
            this.f37375e = -1;
            this.f37376f = "sans-serif";
            this.f37373c = false;
            this.f37377g = 0.85f;
            this.f37378h = -1;
            return;
        }
        byte[] bArr = list.get(0);
        this.f37374d = bArr[24];
        this.f37375e = ((bArr[26] & 255) << 24) | ((bArr[27] & 255) << 16) | ((bArr[28] & 255) << 8) | (bArr[29] & 255);
        int length = bArr.length - 43;
        int i10 = j0.f21513a;
        this.f37376f = "Serif".equals(new String(bArr, 43, length, c.f30913c)) ? "serif" : "sans-serif";
        int i11 = bArr[25] * 20;
        this.f37378h = i11;
        boolean z10 = (bArr[0] & 32) != 0;
        this.f37373c = z10;
        if (z10) {
            this.f37377g = j0.j(((bArr[11] & 255) | ((bArr[10] & 255) << 8)) / i11, 0.0f, 0.95f);
        } else {
            this.f37377g = 0.85f;
        }
    }

    public static void c(SpannableStringBuilder spannableStringBuilder, int i10, int i11, int i12, int i13, int i14) {
        if (i10 != i11) {
            spannableStringBuilder.setSpan(new ForegroundColorSpan((i10 >>> 8) | ((i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG) << 24)), i12, i13, i14 | 33);
        }
    }

    public static void d(SpannableStringBuilder spannableStringBuilder, int i10, int i11, int i12, int i13, int i14) {
        if (i10 != i11) {
            int i15 = i14 | 33;
            boolean z10 = (i10 & 1) != 0;
            boolean z11 = (i10 & 2) != 0;
            if (z10) {
                if (z11) {
                    spannableStringBuilder.setSpan(new StyleSpan(3), i12, i13, i15);
                } else {
                    spannableStringBuilder.setSpan(new StyleSpan(1), i12, i13, i15);
                }
            } else if (z11) {
                spannableStringBuilder.setSpan(new StyleSpan(2), i12, i13, i15);
            }
            boolean z12 = (i10 & 4) != 0;
            if (z12) {
                spannableStringBuilder.setSpan(new UnderlineSpan(), i12, i13, i15);
            }
            if (z12 || z10 || z11) {
                return;
            }
            spannableStringBuilder.setSpan(new StyleSpan(0), i12, i13, i15);
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0047  */
    @Override // r6.b
    public final d b(int i10, boolean z10, byte[] bArr) throws f {
        String strO;
        x xVar = this.f37372b;
        xVar.y(i10, bArr);
        int i11 = 2;
        if (xVar.a() < 2) {
            throw new f("Unexpected subtitle format.");
        }
        int iV = xVar.v();
        int i12 = 8;
        int i13 = 1;
        if (iV == 0) {
            strO = "";
        } else if (xVar.a() >= 2) {
            byte[] bArr2 = xVar.f21581a;
            int i14 = xVar.f21582b;
            char c10 = (char) ((bArr2[i14 + 1] & 255) | ((bArr2[i14] & 255) << 8));
            if (c10 == 65279 || c10 == 65534) {
                strO = xVar.o(iV, c.f30915e);
            } else {
                strO = xVar.o(iV, c.f30913c);
            }
        } else {
            strO = xVar.o(iV, c.f30913c);
        }
        if (strO.isEmpty()) {
            return b.f37379b;
        }
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(strO);
        d(spannableStringBuilder, this.f37374d, 0, 0, spannableStringBuilder.length(), 16711680);
        c(spannableStringBuilder, this.f37375e, -1, 0, spannableStringBuilder.length(), 16711680);
        int length = spannableStringBuilder.length();
        String str = this.f37376f;
        if (str != "sans-serif") {
            spannableStringBuilder.setSpan(new TypefaceSpan(str), 0, length, 16711713);
        }
        float fJ = this.f37377g;
        while (xVar.a() >= i12) {
            int i15 = xVar.f21582b;
            int iD = xVar.d();
            int iD2 = xVar.d();
            if (iD2 == 1937013100) {
                if (xVar.a() < i11) {
                    throw new f("Unexpected subtitle format.");
                }
                int iV2 = xVar.v();
                int i16 = 0;
                while (i16 < iV2) {
                    if (xVar.a() < 12) {
                        throw new f("Unexpected subtitle format.");
                    }
                    int iV3 = xVar.v();
                    int iV4 = xVar.v();
                    xVar.B(i11);
                    int i17 = iV2;
                    int iQ = xVar.q();
                    xVar.B(i13);
                    int iD3 = xVar.d();
                    if (iV4 > spannableStringBuilder.length()) {
                        StringBuilder sbB = p.b(iV4, "Truncating styl end (", ") to cueText.length() (");
                        sbB.append(spannableStringBuilder.length());
                        sbB.append(").");
                        d7.p.f("Tx3gDecoder", sbB.toString());
                        iV4 = spannableStringBuilder.length();
                    }
                    if (iV3 >= iV4) {
                        d7.p.f("Tx3gDecoder", androidx.mediarouter.media.x.c("Ignoring styl with start (", iV3, ") >= end (", iV4, ")."));
                    } else {
                        d(spannableStringBuilder, iQ, this.f37374d, iV3, iV4, 0);
                        c(spannableStringBuilder, iD3, this.f37375e, iV3, iV4, 0);
                    }
                    i16++;
                    iV2 = i17;
                    i11 = 2;
                    i13 = 1;
                }
            } else if (iD2 == 1952608120 && this.f37373c) {
                i11 = 2;
                if (xVar.a() < 2) {
                    throw new f("Unexpected subtitle format.");
                }
                fJ = j0.j(xVar.v() / this.f37378h, 0.0f, 0.95f);
            } else {
                i11 = 2;
            }
            xVar.A(i15 + iD);
            i12 = 8;
            i13 = 1;
        }
        r6.a.C0327a c0327a = new r6.a.C0327a();
        c0327a.f32063a = spannableStringBuilder;
        c0327a.f32067e = fJ;
        c0327a.f32068f = 0;
        c0327a.f32069g = 0;
        return new b(c0327a.a());
    }
}
