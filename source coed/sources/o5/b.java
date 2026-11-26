package o5;

import androidx.appcompat.view.menu.r;
import com.google.android.exoplayer2.Format;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.unity3d.services.core.device.MimeTypes;
import d7.x;
import java.io.IOException;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import l5.g;
import l5.h;
import l5.i;
import l5.j;
import l5.s;
import l5.t;
import l5.u;
import l5.w;

/* JADX INFO: loaded from: classes.dex */
public final class b implements h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f29619a = new x(4);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f29620b = new x(9);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f29621c = new x(11);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final x f29622d = new x();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f29623e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public j f29624f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f29625g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f29626h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f29627i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f29628k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f29629l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f29630m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f29631n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public a f29632o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public e f29633p;

    public b() {
        c cVar = new c(new g());
        cVar.f29634b = -9223372036854775807L;
        cVar.f29635c = new long[0];
        cVar.f29636d = new long[0];
        this.f29623e = cVar;
        this.f29625g = 1;
    }

    public final x a(i iVar) throws IOException {
        int i10 = this.f29629l;
        x xVar = this.f29622d;
        byte[] bArr = xVar.f21581a;
        if (i10 > bArr.length) {
            xVar.y(0, new byte[Math.max(bArr.length * 2, i10)]);
        } else {
            xVar.A(0);
        }
        xVar.z(this.f29629l);
        iVar.readFully(xVar.f21581a, 0, this.f29629l);
        return xVar;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        if (j == 0) {
            this.f29625g = 1;
            this.f29626h = false;
        } else {
            this.f29625g = 3;
        }
        this.j = 0;
    }

    @Override // l5.h
    public final void e(j jVar) {
        this.f29624f = jVar;
    }

    @Override // l5.h
    public final boolean f(i iVar) throws IOException {
        x xVar = this.f29619a;
        l5.e eVar = (l5.e) iVar;
        eVar.b(xVar.f21581a, 0, 3, false);
        xVar.A(0);
        if (xVar.s() == 4607062) {
            eVar.b(xVar.f21581a, 0, 2, false);
            xVar.A(0);
            if ((xVar.v() & 250) == 0) {
                eVar.b(xVar.f21581a, 0, 4, false);
                xVar.A(0);
                int iD = xVar.d();
                eVar.f27332f = 0;
                eVar.o(iD, false);
                eVar.b(xVar.f21581a, 0, 4, false);
                xVar.A(0);
                if (xVar.d() == 0) {
                    return true;
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x028a  */
    /* JADX WARN: Code duplicated, block: B:137:0x0360  */
    /* JADX WARN: Code duplicated, block: B:140:0x036b A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:143:0x0375  */
    /* JADX WARN: Code duplicated, block: B:144:0x0379  */
    /* JADX WARN: Code duplicated, block: B:182:0x0384 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:192:0x0009 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:60:0x015b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:61:0x015d  */
    @Override // l5.h
    public final int i(i iVar, t tVar) throws IOException {
        long j;
        long j10;
        int i10;
        long j11;
        int i11;
        boolean z10;
        boolean z11;
        long j12;
        d7.a.e(this.f29624f);
        while (true) {
            int i12 = this.f29625g;
            if (i12 == 1) {
                x xVar = this.f29620b;
                if (!iVar.e(xVar.f21581a, 0, 9, true)) {
                    return -1;
                }
                xVar.A(0);
                xVar.B(4);
                int iQ = xVar.q();
                boolean z12 = (iQ & 4) != 0;
                boolean z13 = (iQ & 1) != 0;
                if (z12 && this.f29632o == null) {
                    this.f29632o = new a(this.f29624f.b(8, 1));
                }
                if (z13 && this.f29633p == null) {
                    this.f29633p = new e(this.f29624f.b(9, 2));
                }
                this.f29624f.e();
                this.j = xVar.d() - 5;
                this.f29625g = 2;
            } else if (i12 == 2) {
                iVar.n(this.j);
                this.j = 0;
                this.f29625g = 3;
            } else if (i12 == 3) {
                x xVar2 = this.f29621c;
                if (!iVar.e(xVar2.f21581a, 0, 11, true)) {
                    return -1;
                }
                xVar2.A(0);
                this.f29628k = xVar2.q();
                this.f29629l = xVar2.s();
                this.f29630m = xVar2.s();
                this.f29630m = (((long) (xVar2.q() << 24)) | this.f29630m) * 1000;
                xVar2.B(3);
                this.f29625g = 4;
            } else {
                if (i12 != 4) {
                    throw new IllegalStateException();
                }
                boolean z14 = this.f29626h;
                c cVar = this.f29623e;
                if (z14) {
                    j = this.f29627i + this.f29630m;
                } else {
                    if (cVar.f29634b == -9223372036854775807L) {
                        j10 = 0;
                    } else {
                        j = this.f29630m;
                    }
                    i10 = this.f29628k;
                    if (i10 == 8 || this.f29632o == null) {
                        if (i10 == 9 || this.f29633p == null) {
                            j11 = -9223372036854775807L;
                            i11 = 0;
                            if (i10 == 18 || this.f29631n) {
                                iVar.n(this.f29629l);
                                z10 = false;
                            } else {
                                x xVarA = a(iVar);
                                cVar.getClass();
                                cVar.getClass();
                                if (xVarA.q() == 2 && "onMetaData".equals(c.c(xVarA)) && xVarA.q() == 8) {
                                    HashMap<String, Object> mapB = c.b(xVarA);
                                    Object obj = mapB.get(fv.f15045o);
                                    double d10 = 1000000.0d;
                                    if (obj instanceof Double) {
                                        double dDoubleValue = ((Double) obj).doubleValue();
                                        if (dDoubleValue > 0.0d) {
                                            cVar.f29634b = (long) (dDoubleValue * 1000000.0d);
                                        }
                                    }
                                    Object obj2 = mapB.get("keyframes");
                                    if (obj2 instanceof Map) {
                                        Map map = (Map) obj2;
                                        Object obj3 = map.get("filepositions");
                                        Object obj4 = map.get("times");
                                        if ((obj3 instanceof List) && (obj4 instanceof List)) {
                                            List list = (List) obj3;
                                            List list2 = (List) obj4;
                                            int size = list2.size();
                                            cVar.f29635c = new long[size];
                                            cVar.f29636d = new long[size];
                                            int i13 = 0;
                                            while (i13 < size) {
                                                Object obj5 = list.get(i13);
                                                Object obj6 = list2.get(i13);
                                                if (!(obj6 instanceof Double) || !(obj5 instanceof Double)) {
                                                    cVar.f29635c = new long[0];
                                                    cVar.f29636d = new long[0];
                                                    break;
                                                }
                                                double d11 = d10;
                                                cVar.f29635c[i13] = (long) (((Double) obj6).doubleValue() * d11);
                                                cVar.f29636d[i13] = ((Double) obj5).longValue();
                                                i13++;
                                                d10 = d11;
                                            }
                                        }
                                    }
                                }
                                long j13 = cVar.f29634b;
                                if (j13 != -9223372036854775807L) {
                                    this.f29624f.a(new s(j13, cVar.f29636d, cVar.f29635c));
                                    this.f29631n = true;
                                }
                                z10 = true;
                            }
                            z11 = false;
                        } else {
                            if (!this.f29631n) {
                                this.f29624f.a(new u.b(-9223372036854775807L));
                                this.f29631n = true;
                            }
                            e eVar = this.f29633p;
                            x xVarA2 = a(iVar);
                            eVar.getClass();
                            int iQ2 = xVarA2.q();
                            int i14 = (iQ2 >> 4) & 15;
                            int i15 = iQ2 & 15;
                            if (i15 != 7) {
                                throw new d.a(r.f(i15, "Video format not supported: "));
                            }
                            eVar.f29643g = i14;
                            if (i14 != 5) {
                                x xVar3 = eVar.f29638b;
                                w wVar = eVar.f29637a;
                                x xVar4 = eVar.f29639c;
                                int iQ3 = xVarA2.q();
                                byte[] bArr = xVarA2.f21581a;
                                j11 = -9223372036854775807L;
                                int i16 = xVarA2.f21582b;
                                int i17 = i16 + 1;
                                xVarA2.f21582b = i17;
                                i11 = 0;
                                int i18 = ((bArr[i16] & 255) << 24) >> 8;
                                int i19 = i16 + 2;
                                xVarA2.f21582b = i19;
                                int i20 = i18 | ((bArr[i17] & 255) << 8);
                                xVarA2.f21582b = i16 + 3;
                                long j14 = (((long) ((bArr[i19] & 255) | i20)) * 1000) + j10;
                                boolean z15 = false;
                                if (iQ3 == 0 && !eVar.f29641e) {
                                    byte[] bArr2 = new byte[xVarA2.a()];
                                    x xVar5 = new x(bArr2);
                                    xVarA2.c(0, bArr2, xVarA2.a());
                                    e7.a aVarA = e7.a.a(xVar5);
                                    eVar.f29640d = aVarA.f22353b;
                                    Format.b bVar = new Format.b();
                                    bVar.f9448k = MimeTypes.VIDEO_H264;
                                    bVar.f9446h = aVarA.f22357f;
                                    bVar.f9453p = aVarA.f22354c;
                                    bVar.f9454q = aVarA.f22355d;
                                    bVar.f9457t = aVarA.f22356e;
                                    bVar.f9450m = aVarA.f22352a;
                                    wVar.b(new Format(bVar));
                                    eVar.f29641e = true;
                                } else if (iQ3 == 1 && eVar.f29641e) {
                                    int i21 = eVar.f29643g == 1 ? 1 : 0;
                                    if (eVar.f29642f || i21 != 0) {
                                        byte[] bArr3 = xVar4.f21581a;
                                        bArr3[0] = 0;
                                        bArr3[1] = 0;
                                        bArr3[2] = 0;
                                        int i22 = 4 - eVar.f29640d;
                                        int i23 = 0;
                                        while (xVarA2.a() > 0) {
                                            xVarA2.c(i22, xVar4.f21581a, eVar.f29640d);
                                            xVar4.A(0);
                                            int iT = xVar4.t();
                                            xVar3.A(0);
                                            wVar.a(4, xVar3);
                                            wVar.a(iT, xVarA2);
                                            i23 = i23 + 4 + iT;
                                        }
                                        eVar.f29637a.d(j14, i21, i23, 0, null);
                                        eVar.f29642f = true;
                                        z15 = true;
                                    }
                                }
                                if (z15) {
                                    z11 = true;
                                }
                            } else {
                                j11 = -9223372036854775807L;
                                i11 = 0;
                            }
                            z11 = false;
                        }
                        if (!this.f29626h && z11) {
                            this.f29626h = true;
                            if (cVar.f29634b == j11) {
                                j12 = -this.f29630m;
                            } else {
                                j12 = 0;
                            }
                            this.f29627i = j12;
                        }
                        this.j = 4;
                        this.f29625g = 2;
                        if (z10) {
                            return i11;
                        }
                    } else {
                        if (!this.f29631n) {
                            this.f29624f.a(new u.b(-9223372036854775807L));
                            this.f29631n = true;
                        }
                        a aVar = this.f29632o;
                        x xVarA3 = a(iVar);
                        w wVar2 = aVar.f29637a;
                        if (aVar.f29616b) {
                            xVarA3.B(1);
                        } else {
                            int iQ4 = xVarA3.q();
                            int i24 = (iQ4 >> 4) & 15;
                            aVar.f29618d = i24;
                            if (i24 == 2) {
                                int i25 = a.f29615e[(iQ4 >> 2) & 3];
                                Format.b bVar2 = new Format.b();
                                bVar2.f9448k = "audio/mpeg";
                                bVar2.f9460x = 1;
                                bVar2.f9461y = i25;
                                wVar2.b(new Format(bVar2));
                                aVar.f29617c = true;
                            } else if (i24 == 7 || i24 == 8) {
                                String str = i24 == 7 ? "audio/g711-alaw" : "audio/g711-mlaw";
                                Format.b bVar3 = new Format.b();
                                bVar3.f9448k = str;
                                bVar3.f9460x = 1;
                                bVar3.f9461y = aw.ck;
                                wVar2.b(new Format(bVar3));
                                aVar.f29617c = true;
                            } else if (i24 != 10) {
                                throw new d.a("Audio format not supported: " + aVar.f29618d);
                            }
                            aVar.f29616b = true;
                        }
                        w wVar3 = aVar.f29637a;
                        z11 = true;
                        if (aVar.f29618d == 2) {
                            int iA = xVarA3.a();
                            wVar3.a(iA, xVarA3);
                            aVar.f29637a.d(j10, 1, iA, 0, null);
                        } else {
                            int iQ5 = xVarA3.q();
                            if (iQ5 == 0 && !aVar.f29617c) {
                                int iA2 = xVarA3.a();
                                byte[] bArr4 = new byte[iA2];
                                xVarA3.c(0, bArr4, iA2);
                                e5.a.C0217a c0217aD = e5.a.d(new d7.w(bArr4, iA2), false);
                                Format.b bVar4 = new Format.b();
                                bVar4.f9448k = "audio/mp4a-latm";
                                bVar4.f9446h = c0217aD.f22133c;
                                bVar4.f9460x = c0217aD.f22132b;
                                bVar4.f9461y = c0217aD.f22131a;
                                bVar4.f9450m = Collections.singletonList(bArr4);
                                wVar3.b(new Format(bVar4));
                                aVar.f29617c = true;
                            } else if (aVar.f29618d != 10 || iQ5 == 1) {
                                int iA3 = xVarA3.a();
                                wVar3.a(iA3, xVarA3);
                                aVar.f29637a.d(j10, 1, iA3, 0, null);
                            }
                            z11 = false;
                        }
                        j11 = -9223372036854775807L;
                        i11 = 0;
                    }
                    z10 = true;
                    if (!this.f29626h) {
                        this.f29626h = true;
                        if (cVar.f29634b == j11) {
                            j12 = -this.f29630m;
                        } else {
                            j12 = 0;
                        }
                        this.f29627i = j12;
                    }
                    this.j = 4;
                    this.f29625g = 2;
                    if (z10) {
                        return i11;
                    }
                }
                j10 = j;
                i10 = this.f29628k;
                if (i10 == 8) {
                    if (i10 == 9) {
                    }
                    j11 = -9223372036854775807L;
                    i11 = 0;
                    if (i10 == 18) {
                        iVar.n(this.f29629l);
                        z10 = false;
                    } else {
                        iVar.n(this.f29629l);
                        z10 = false;
                    }
                    z11 = false;
                } else {
                    if (i10 == 9) {
                    }
                    j11 = -9223372036854775807L;
                    i11 = 0;
                    if (i10 == 18) {
                        iVar.n(this.f29629l);
                        z10 = false;
                    } else {
                        iVar.n(this.f29629l);
                        z10 = false;
                    }
                    z11 = false;
                }
                if (!this.f29626h) {
                    this.f29626h = true;
                    if (cVar.f29634b == j11) {
                        j12 = -this.f29630m;
                    } else {
                        j12 = 0;
                    }
                    this.f29627i = j12;
                }
                this.j = 4;
                this.f29625g = 2;
                if (z10) {
                    return i11;
                }
            }
        }
    }

    @Override // l5.h
    public final void release() {
    }
}
