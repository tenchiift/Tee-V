package z4;

import b5.m;
import b5.r;
import c4.b0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class a implements u4.f {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f37342c = r.g("payl");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f37343d = r.g("sttg");

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int f37344e = r.g("vttc");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f37345a = new m();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b.C0404b f37346b = new b.C0404b();

    @Override // u4.f
    public final boolean a(String str) {
        return "application/x-mp4vtt".equals(str);
    }

    @Override // u4.f
    public final u4.e b(int i10, byte[] bArr) throws b0 {
        m mVar = this.f37345a;
        mVar.u(i10, bArr);
        mVar.w(0);
        ArrayList arrayList = new ArrayList();
        while (mVar.a() > 0) {
            if (mVar.a() < 8) {
                throw new b0("Incomplete Mp4Webvtt Top Level box header found.");
            }
            int iE = mVar.e();
            if (mVar.e() == f37344e) {
                int i11 = iE - 8;
                b.C0404b c0404b = this.f37346b;
                c0404b.b();
                while (i11 > 0) {
                    if (i11 < 8) {
                        throw new b0("Incomplete vtt cue box header found.");
                    }
                    int iE2 = mVar.e();
                    int iE3 = mVar.e();
                    int i12 = iE2 - 8;
                    String str = new String(mVar.f4523a, mVar.f4524b, i12);
                    mVar.x(i12);
                    i11 = (i11 - 8) - i12;
                    if (iE3 == f37343d) {
                        c.c(str, c0404b);
                    } else if (iE3 == f37342c) {
                        c.d(str.trim(), c0404b);
                    }
                }
                arrayList.add(c0404b.a());
            } else {
                mVar.x(iE - 8);
            }
        }
        return new bb.a(arrayList);
    }
}
