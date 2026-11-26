package q4;

import android.text.TextUtils;
import c4.b0;
import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;
import java.util.Arrays;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class t implements i4.e {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Pattern f31293g = Pattern.compile("LOCAL:([^,]+)");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Pattern f31294h = Pattern.compile("MPEGTS:(\\d+)");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n4.m f31295b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public i4.f f31297d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f31299f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b5.m f31296c = new b5.m();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public byte[] f31298e = new byte[1024];

    public t(n4.m mVar) {
        this.f31295b = mVar;
    }

    @Override // i4.e
    public final void b() {
        throw new IllegalStateException();
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        throw new IllegalStateException();
    }

    @Override // i4.e
    public final void f(i4.f fVar) {
        this.f31297d = fVar;
        fVar.d(i4.l.f24286a);
    }

    @Override // i4.e
    public final int g(i4.b bVar, i4.j jVar) throws InterruptedException, IOException {
        int i10 = (int) bVar.f24214b;
        int i11 = this.f31299f;
        byte[] bArr = this.f31298e;
        if (i11 == bArr.length) {
            this.f31298e = Arrays.copyOf(bArr, ((i10 != -1 ? i10 : bArr.length) * 3) / 2);
        }
        byte[] bArr2 = this.f31298e;
        int i12 = this.f31299f;
        int iC = bVar.c(bArr2, i12, bArr2.length - i12);
        if (iC != -1) {
            int i13 = this.f31299f + iC;
            this.f31299f = i13;
            if (i10 == -1 || i13 != i10) {
                return 0;
            }
        }
        b5.m mVar = new b5.m(this.f31298e);
        z4.e.c(mVar);
        long j = 0;
        long jB = 0;
        while (true) {
            String strF = mVar.f();
            if (TextUtils.isEmpty(strF)) {
                Matcher matcherB = z4.c.b(mVar);
                if (matcherB == null) {
                    this.f31297d.k(0).h(MediaFormat.g(-1, -1L, 0L, "id", "text/vtt", "en"));
                    this.f31297d.e();
                    return -1;
                }
                long jB2 = z4.e.b(matcherB.group(1));
                long jA = this.f31295b.a((((j + jB2) - jB) * 90000) / 1000000);
                i4.m mVarK = this.f31297d.k(0);
                mVarK.h(MediaFormat.g(-1, -1L, jA - jB2, "id", "text/vtt", "en"));
                this.f31297d.e();
                byte[] bArr3 = this.f31298e;
                int i14 = this.f31299f;
                b5.m mVar2 = this.f31296c;
                mVar2.u(i14, bArr3);
                mVarK.i(this.f31299f, mVar2);
                mVarK.g(jA, 1, this.f31299f, 0, null);
                return -1;
            }
            if (strF.startsWith("X-TIMESTAMP-MAP")) {
                Matcher matcher = f31293g.matcher(strF);
                if (!matcher.find()) {
                    throw new b0("X-TIMESTAMP-MAP doesn't contain local timestamp: ".concat(strF));
                }
                Matcher matcher2 = f31294h.matcher(strF);
                if (!matcher2.find()) {
                    throw new b0("X-TIMESTAMP-MAP doesn't contain media timestamp: ".concat(strF));
                }
                jB = z4.e.b(matcher.group(1));
                j = (Long.parseLong(matcher2.group(1)) * 1000000) / 90000;
            }
        }
    }
}
