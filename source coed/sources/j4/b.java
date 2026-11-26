package j4;

import a1.h;
import android.util.Pair;
import b5.k;
import b5.m;
import b5.r;
import c4.b0;
import com.google.android.exoplayer.MediaFormat;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.services.core.device.MimeTypes;
import i4.f;
import i4.j;
import i4.l;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class b implements i4.e, l {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int f25518o = r.g("FLV");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public f f25523f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f25525h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f25526i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f25527k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public a f25528l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public e f25529m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public c f25530n;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f25519b = new m(4);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m f25520c = new m(9);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final m f25521d = new m(11);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final m f25522e = new m();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f25524g = 1;

    @Override // i4.e
    public final void b() {
        this.f25524g = 1;
        this.f25525h = 0;
    }

    @Override // i4.l
    public final boolean c() {
        return false;
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        m mVar = this.f25519b;
        bVar.b(mVar.f4523a, 0, 3, false);
        mVar.w(0);
        if (mVar.p() == f25518o) {
            bVar.b(mVar.f4523a, 0, 2, false);
            mVar.w(0);
            if ((mVar.s() & 250) == 0) {
                bVar.b(mVar.f4523a, 0, 4, false);
                mVar.w(0);
                int iE = mVar.e();
                bVar.f24217e = 0;
                bVar.a(iE, false);
                bVar.b(mVar.f4523a, 0, 4, false);
                mVar.w(0);
                if (mVar.e() == 0) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // i4.e
    public final void f(f fVar) {
        this.f25523f = fVar;
    }

    /* JADX WARN: Code duplicated, block: B:149:0x0270 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:160:0x0004 A[SYNTHETIC] */
    @Override // i4.e
    public final int g(i4.b bVar, j jVar) throws InterruptedException, IOException {
        int i10;
        boolean z10;
        c cVar;
        e eVar;
        int i11;
        int i12;
        float f10;
        a aVar;
        int i13;
        while (true) {
            int i14 = this.f25524g;
            if (i14 == 1) {
                m mVar = this.f25520c;
                if (!bVar.e(mVar.f4523a, 0, 9, true)) {
                    return -1;
                }
                mVar.w(0);
                mVar.x(4);
                int iN = mVar.n();
                boolean z11 = (iN & 4) != 0;
                boolean z12 = (iN & 1) != 0;
                if (z11 && this.f25528l == null) {
                    this.f25528l = new a(this.f25523f.k(8));
                }
                if (z12 && this.f25529m == null) {
                    this.f25529m = new e(this.f25523f.k(9));
                }
                if (this.f25530n == null) {
                    this.f25530n = new c(null);
                }
                this.f25523f.e();
                this.f25523f.d(this);
                this.f25525h = mVar.e() - 5;
                this.f25524g = 2;
            } else if (i14 == 2) {
                bVar.f(this.f25525h);
                this.f25525h = 0;
                this.f25524g = 3;
            } else if (i14 == 3) {
                m mVar2 = this.f25521d;
                if (!bVar.e(mVar2.f4523a, 0, 11, true)) {
                    return -1;
                }
                mVar2.w(0);
                this.f25526i = mVar2.n();
                this.j = mVar2.p();
                this.f25527k = mVar2.p();
                this.f25527k = (((long) (mVar2.n() << 24)) | this.f25527k) * 1000;
                mVar2.x(3);
                this.f25524g = 4;
            } else if (i14 == 4) {
                int i15 = this.f25526i;
                if (i15 != 8 || (aVar = this.f25528l) == null) {
                    if (i15 != 9 || (eVar = this.f25529m) == null) {
                        i10 = 0;
                        if (i15 != 18 || (cVar = this.f25530n) == null) {
                            bVar.f(this.j);
                            z10 = false;
                        } else {
                            m mVarI = i(bVar);
                            cVar.getClass();
                            if (mVarI.n() != 2) {
                                throw new b0();
                            }
                            if ("onMetaData".equals(c.c(mVarI))) {
                                if (mVarI.n() != 8) {
                                    throw new b0();
                                }
                                HashMap<String, Object> mapB = c.b(mVarI);
                                if (mapB.containsKey(fv.f15045o)) {
                                    double dDoubleValue = ((Double) mapB.get(fv.f15045o)).doubleValue();
                                    if (dDoubleValue > 0.0d) {
                                        cVar.f25532b = (long) (dDoubleValue * 1000000.0d);
                                    }
                                }
                            }
                            c cVar2 = this.f25530n;
                            long j = cVar2.f25532b;
                            if (j != -1) {
                                a aVar2 = this.f25528l;
                                if (aVar2 != null) {
                                    aVar2.f25532b = j;
                                }
                                e eVar2 = this.f25529m;
                                if (eVar2 != null) {
                                    eVar2.f25532b = cVar2.f25532b;
                                }
                            }
                        }
                        this.f25525h = 4;
                        this.f25524g = 2;
                        if (z10) {
                            return i10;
                        }
                    } else {
                        m mVarI2 = i(bVar);
                        long j10 = this.f25527k;
                        eVar.getClass();
                        int iN2 = mVarI2.n();
                        int i16 = (iN2 >> 4) & 15;
                        int i17 = iN2 & 15;
                        if (i17 != 7) {
                            throw new d.a(androidx.appcompat.view.menu.r.f(i17, "Video format not supported: "));
                        }
                        eVar.f25537g = i16;
                        if (i16 != 5) {
                            m mVar3 = eVar.f25533c;
                            i4.m mVar4 = eVar.f25531a;
                            m mVar5 = eVar.f25534d;
                            int iN3 = mVarI2.n();
                            long jP = (((long) mVarI2.p()) * 1000) + j10;
                            if (iN3 != 0 || eVar.f25536f) {
                                i10 = 0;
                                if (iN3 == 1) {
                                    byte[] bArr = mVar5.f4523a;
                                    bArr[0] = 0;
                                    bArr[1] = 0;
                                    bArr[2] = 0;
                                    int i18 = 4 - eVar.f25535e;
                                    int i19 = 0;
                                    while (mVarI2.a() > 0) {
                                        mVarI2.c(i18, mVar5.f4523a, eVar.f25535e);
                                        mVar5.w(0);
                                        int iQ = mVar5.q();
                                        mVar3.w(0);
                                        mVar4.i(4, mVar3);
                                        mVar4.i(iQ, mVarI2);
                                        i19 = i19 + 4 + iQ;
                                    }
                                    eVar.f25531a.g(jP, eVar.f25537g == 1 ? 1 : 0, i19, 0, null);
                                }
                            } else {
                                byte[] bArr2 = new byte[mVarI2.a()];
                                m mVar6 = new m(bArr2);
                                mVarI2.c(0, bArr2, mVarI2.a());
                                mVar6.w(4);
                                int iN4 = mVar6.n() & 3;
                                int i20 = iN4 + 1;
                                h.f(i20 != 3);
                                ArrayList arrayList = new ArrayList();
                                int iN5 = mVar6.n() & 31;
                                for (int i21 = 0; i21 < iN5; i21++) {
                                    arrayList.add(k.c(mVar6));
                                }
                                int iN6 = mVar6.n();
                                for (int i22 = 0; i22 < iN6; i22++) {
                                    arrayList.add(k.c(mVar6));
                                }
                                i10 = 0;
                                if (iN5 > 0) {
                                    byte[] bArr3 = (byte[]) arrayList.get(0);
                                    b5.l lVar = new b5.l(bArr3, bArr3.length);
                                    lVar.i((iN4 + 2) * 8);
                                    k.b bVarD = k.d(lVar);
                                    int i23 = bVarD.f4510b;
                                    int i24 = bVarD.f4511c;
                                    f10 = bVarD.f4512d;
                                    i11 = i23;
                                    i12 = i24;
                                } else {
                                    i11 = -1;
                                    i12 = -1;
                                    f10 = 1.0f;
                                }
                                eVar.f25535e = i20;
                                mVar4.h(MediaFormat.h(MimeTypes.VIDEO_H264, eVar.f25532b, i11, i12, arrayList, f10));
                                eVar.f25536f = true;
                            }
                        }
                    }
                    z10 = true;
                    this.f25525h = 4;
                    this.f25524g = 2;
                    if (z10) {
                        return i10;
                    }
                } else {
                    m mVarI3 = i(bVar);
                    long j11 = this.f25527k;
                    if (aVar.f25516c) {
                        mVarI3.x(1);
                    } else {
                        int iN7 = mVarI3.n();
                        int i25 = (iN7 >> 4) & 15;
                        i13 = (iN7 >> 2) & 3;
                        if (i13 < 0 || i13 >= 4) {
                            break;
                        }
                        if (i25 != 10) {
                            throw new d.a(androidx.appcompat.view.menu.r.f(i25, "Audio format not supported: "));
                        }
                        aVar.f25516c = true;
                    }
                    i4.m mVar7 = aVar.f25531a;
                    int iN8 = mVarI3.n();
                    if (iN8 == 0 && !aVar.f25517d) {
                        int iA = mVarI3.a();
                        byte[] bArr4 = new byte[iA];
                        mVarI3.c(0, bArr4, iA);
                        Pair<Integer, Integer> pairA = b5.b.a(bArr4);
                        mVar7.h(MediaFormat.f(null, "audio/mp4a-latm", -1, -1, aVar.f25532b, ((Integer) pairA.second).intValue(), ((Integer) pairA.first).intValue(), Collections.singletonList(bArr4), null, -1));
                        aVar.f25517d = true;
                    } else if (iN8 == 1) {
                        int iA2 = mVarI3.a();
                        mVar7.i(iA2, mVarI3);
                        aVar.f25531a.g(j11, 1, iA2, 0, null);
                    }
                }
                i10 = 0;
                z10 = true;
                this.f25525h = 4;
                this.f25524g = 2;
                if (z10) {
                    return i10;
                }
            } else {
                continue;
            }
        }
        throw new d.a(androidx.appcompat.view.menu.r.f(i13, "Invalid sample rate index: "));
    }

    @Override // i4.l
    public final long h(long j) {
        return 0L;
    }

    public final m i(i4.b bVar) throws InterruptedException, IOException {
        int i10 = this.j;
        m mVar = this.f25522e;
        if (i10 > mVar.b()) {
            mVar.u(0, new byte[Math.max(mVar.b() * 2, this.j)]);
        } else {
            mVar.w(0);
        }
        mVar.v(this.j);
        bVar.e(mVar.f4523a, 0, this.j, false);
        return mVar;
    }
}
