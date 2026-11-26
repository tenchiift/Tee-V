package l6;

import android.text.TextUtils;
import c5.c1;
import com.google.android.exoplayer2.Format;
import d7.g0;
import d7.x;
import java.io.IOException;
import java.util.Arrays;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import l5.t;
import l5.u;
import l5.w;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: loaded from: classes.dex */
public final class n implements l5.h {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Pattern f27492g = Pattern.compile("LOCAL:([^,]+)");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Pattern f27493h = Pattern.compile("MPEGTS:(-?\\d+)");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f27494a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g0 f27495b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public l5.j f27497d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f27499f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f27496c = new x();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public byte[] f27498e = new byte[1024];

    public n(String str, g0 g0Var) {
        this.f27494a = str;
        this.f27495b = g0Var;
    }

    @RequiresNonNull({"output"})
    public final w a(long j) {
        w wVarB = this.f27497d.b(0, 3);
        Format.b bVar = new Format.b();
        bVar.f9448k = "text/vtt";
        bVar.f9441c = this.f27494a;
        bVar.f9452o = j;
        wVarB.b(new Format(bVar));
        this.f27497d.e();
        return wVarB;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        throw new IllegalStateException();
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        this.f27497d = jVar;
        jVar.a(new u.b(-9223372036854775807L));
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        l5.e eVar = (l5.e) iVar;
        eVar.b(this.f27498e, 0, 6, false);
        byte[] bArr = this.f27498e;
        x xVar = this.f27496c;
        xVar.y(6, bArr);
        Pattern pattern = a7.i.f461a;
        String strE = xVar.e();
        if (strE != null && strE.startsWith("WEBVTT")) {
            return true;
        }
        eVar.b(this.f27498e, 6, 3, false);
        xVar.y(9, this.f27498e);
        String strE2 = xVar.e();
        return strE2 != null && strE2.startsWith("WEBVTT");
    }

    @Override // l5.h
    public final int i(l5.i iVar, t tVar) throws IOException {
        String strE;
        this.f27497d.getClass();
        int length = (int) iVar.getLength();
        int i10 = this.f27499f;
        byte[] bArr = this.f27498e;
        if (i10 == bArr.length) {
            this.f27498e = Arrays.copyOf(bArr, ((length != -1 ? length : bArr.length) * 3) / 2);
        }
        byte[] bArr2 = this.f27498e;
        int i11 = this.f27499f;
        int i12 = iVar.read(bArr2, i11, bArr2.length - i11);
        if (i12 != -1) {
            int i13 = this.f27499f + i12;
            this.f27499f = i13;
            if (length == -1 || i13 != length) {
                return 0;
            }
        }
        x xVar = new x(this.f27498e);
        a7.i.c(xVar);
        String strE2 = xVar.e();
        long j = 0;
        long jB = 0;
        while (true) {
            Matcher matcher = null;
            if (TextUtils.isEmpty(strE2)) {
                while (true) {
                    String strE3 = xVar.e();
                    if (strE3 == null) {
                        break;
                    }
                    if (a7.i.f461a.matcher(strE3).matches()) {
                        do {
                            strE = xVar.e();
                            if (strE == null) {
                                break;
                            }
                        } while (!strE.isEmpty());
                    } else {
                        Matcher matcher2 = a7.g.f436a.matcher(strE3);
                        if (matcher2.matches()) {
                            matcher = matcher2;
                            break;
                        }
                    }
                }
                if (matcher == null) {
                    a(0L);
                    return -1;
                }
                String strGroup = matcher.group(1);
                strGroup.getClass();
                long jB2 = a7.i.b(strGroup);
                long jB3 = this.f27495b.b(((((j + jB2) - jB) * 90000) / 1000000) % 8589934592L);
                w wVarA = a(jB3 - jB2);
                byte[] bArr3 = this.f27498e;
                int i14 = this.f27499f;
                x xVar2 = this.f27496c;
                xVar2.y(i14, bArr3);
                wVarA.a(this.f27499f, xVar2);
                wVarA.d(jB3, 1, this.f27499f, 0, null);
                return -1;
            }
            if (strE2.startsWith("X-TIMESTAMP-MAP")) {
                Matcher matcher3 = f27492g.matcher(strE2);
                if (!matcher3.find()) {
                    throw c1.a(null, "X-TIMESTAMP-MAP doesn't contain local timestamp: ".concat(strE2));
                }
                Matcher matcher4 = f27493h.matcher(strE2);
                if (!matcher4.find()) {
                    throw c1.a(null, "X-TIMESTAMP-MAP doesn't contain media timestamp: ".concat(strE2));
                }
                String strGroup2 = matcher3.group(1);
                strGroup2.getClass();
                jB = a7.i.b(strGroup2);
                String strGroup3 = matcher4.group(1);
                strGroup3.getClass();
                j = (Long.parseLong(strGroup3) * 1000000) / 90000;
            }
            strE2 = xVar.e();
        }
    }

    @Override // l5.h
    public final void release() {
    }
}
