package m6;

import android.net.Uri;
import android.os.Handler;
import android.os.SystemClock;
import c5.c1;
import c7.b0;
import c7.s;
import c7.w;
import c7.x;
import c7.z;
import com.applovin.impl.ga;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.hls.HlsMediaSource;
import com.huawei.hms.framework.common.NetworkUtil;
import d7.j0;
import g6.k;
import g6.u;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import l6.j;
import q9.m0;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class b implements i, x.a<z<f>> {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final a0.a f28133o = new a0.a(6);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l6.c f28134a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f28135b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final w f28136c;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public u.a f28139f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public x f28140g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Handler f28141h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public HlsMediaSource f28142i;
    public d j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Uri f28143k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public e f28144l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f28145m;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CopyOnWriteArrayList<i.a> f28138e = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap<Uri, C0276b> f28137d = new HashMap<>();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f28146n = -9223372036854775807L;

    public class a implements i.a {
        public a() {
        }

        @Override // m6.i.a
        public final boolean b(Uri uri, w.c cVar, boolean z10) {
            C0276b c0276b;
            b bVar = b.this;
            HashMap<Uri, C0276b> map = bVar.f28137d;
            if (bVar.f28144l == null) {
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                d dVar = bVar.j;
                int i10 = j0.f21513a;
                List<d.b> list = dVar.f28162e;
                int i11 = 0;
                for (int i12 = 0; i12 < list.size(); i12++) {
                    C0276b c0276b2 = map.get(list.get(i12).f28173a);
                    if (c0276b2 != null && jElapsedRealtime < c0276b2.f28155h) {
                        i11++;
                    }
                }
                w.b bVarA = ((s) bVar.f28136c).a(new w.a(1, 0, bVar.j.f28162e.size(), i11), cVar);
                if (bVarA != null && bVarA.f5506a == 2 && (c0276b = map.get(uri)) != null) {
                    C0276b.a(c0276b, bVarA.f5507b);
                }
            }
            return false;
        }

        @Override // m6.i.a
        public final void d() {
            b.this.f28138e.remove(this);
        }
    }

    /* JADX INFO: renamed from: m6.b$b, reason: collision with other inner class name */
    public final class C0276b implements x.a<z<f>> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f28148a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final x f28149b = new x("DefaultHlsPlaylistTracker:MediaPlaylist");

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final c7.i f28150c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public e f28151d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f28152e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f28153f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f28154g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f28155h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f28156i;
        public IOException j;

        public C0276b(Uri uri) {
            this.f28148a = uri;
            this.f28150c = b.this.f28134a.f27392a.a();
        }

        public static boolean a(C0276b c0276b, long j) {
            c0276b.f28155h = SystemClock.elapsedRealtime() + j;
            Uri uri = c0276b.f28148a;
            b bVar = b.this;
            if (!uri.equals(bVar.f28143k)) {
                return false;
            }
            List<d.b> list = bVar.j.f28162e;
            int size = list.size();
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            for (int i10 = 0; i10 < size; i10++) {
                C0276b c0276b2 = bVar.f28137d.get(list.get(i10).f28173a);
                c0276b2.getClass();
                if (jElapsedRealtime > c0276b2.f28155h) {
                    Uri uri2 = c0276b2.f28148a;
                    bVar.f28143k = uri2;
                    c0276b2.c(bVar.l(uri2));
                    return false;
                }
            }
            return true;
        }

        public final void b(Uri uri) {
            b bVar = b.this;
            z zVar = new z(this.f28150c, uri, 4, bVar.f28135b.a(bVar.j, this.f28151d));
            s sVar = (s) bVar.f28136c;
            int i10 = zVar.f5530c;
            this.f28149b.f(zVar, this, sVar.b(i10));
            bVar.f28139f.l(new k(zVar.f5529b), i10, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
        }

        public final void c(Uri uri) {
            this.f28155h = 0L;
            if (this.f28156i) {
                return;
            }
            x xVar = this.f28149b;
            if (xVar.d() || xVar.c()) {
                return;
            }
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            long j = this.f28154g;
            if (jElapsedRealtime >= j) {
                b(uri);
            } else {
                this.f28156i = true;
                b.this.f28141h.postDelayed(new ga(3, this, uri), j - jElapsedRealtime);
            }
        }

        @Override // c7.x.a
        public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
            z zVar = (z) dVar;
            long j11 = zVar.f5528a;
            int i11 = zVar.f5530c;
            b0 b0Var = zVar.f5531d;
            Uri uri = b0Var.f5376c;
            k kVar = new k(b0Var.f5377d);
            boolean z10 = uri.getQueryParameter("_HLS_msn") != null;
            boolean z11 = iOException instanceof g.a;
            x.b bVar = x.f5511e;
            Uri uri2 = this.f28148a;
            b bVar2 = b.this;
            if (z10 || z11) {
                int i12 = iOException instanceof c7.u.c ? ((c7.u.c) iOException).f5496b : NetworkUtil.UNAVAILABLE;
                if (z11 || i12 == 400 || i12 == 503) {
                    this.f28154g = SystemClock.elapsedRealtime();
                    c(uri2);
                    u.a aVar = bVar2.f28139f;
                    int i13 = j0.f21513a;
                    aVar.j(kVar, i11, iOException, true);
                    return bVar;
                }
            }
            w.c cVar = new w.c(i10, iOException);
            Iterator<i.a> it = bVar2.f28138e.iterator();
            boolean z12 = false;
            while (it.hasNext()) {
                z12 |= !it.next().b(uri2, cVar, false);
            }
            w wVar = bVar2.f28136c;
            if (z12) {
                long jC = ((s) wVar).c(cVar);
                bVar = jC != -9223372036854775807L ? new x.b(0, jC) : x.f5512f;
            }
            boolean zA = bVar.a();
            bVar2.f28139f.j(kVar, i11, iOException, !zA);
            if (!zA) {
                wVar.getClass();
            }
            return bVar;
        }

        /* JADX WARN: Code duplicated, block: B:100:0x024b  */
        /* JADX WARN: Code duplicated, block: B:107:0x0271  */
        /* JADX WARN: Code duplicated, block: B:112:0x027e  */
        /* JADX WARN: Code duplicated, block: B:114:0x028a  */
        /* JADX WARN: Code duplicated, block: B:116:0x02a5  */
        /* JADX WARN: Code duplicated, block: B:118:0x02b1  */
        /* JADX WARN: Code duplicated, block: B:124:0x02d0  */
        /* JADX WARN: Code duplicated, block: B:126:0x02d4  */
        /* JADX WARN: Code duplicated, block: B:127:0x02d7  */
        /* JADX WARN: Code duplicated, block: B:135:? A[RETURN, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:24:0x0057  */
        /* JADX WARN: Code duplicated, block: B:26:0x005b  */
        /* JADX WARN: Code duplicated, block: B:28:0x005f  */
        /* JADX WARN: Code duplicated, block: B:29:0x0068  */
        /* JADX WARN: Code duplicated, block: B:31:0x00c5  */
        /* JADX WARN: Code duplicated, block: B:32:0x00cc  */
        /* JADX WARN: Code duplicated, block: B:34:0x00d4  */
        /* JADX WARN: Code duplicated, block: B:36:0x00d9  */
        /* JADX WARN: Code duplicated, block: B:38:0x00dd  */
        /* JADX WARN: Code duplicated, block: B:39:0x00e0  */
        /* JADX WARN: Code duplicated, block: B:42:0x00e5  */
        /* JADX WARN: Code duplicated, block: B:44:0x00fc  */
        /* JADX WARN: Code duplicated, block: B:45:0x0103  */
        /* JADX WARN: Code duplicated, block: B:47:0x0106  */
        /* JADX WARN: Code duplicated, block: B:49:0x010b  */
        /* JADX WARN: Code duplicated, block: B:51:0x0112  */
        /* JADX WARN: Code duplicated, block: B:54:0x0119  */
        /* JADX WARN: Code duplicated, block: B:55:0x0121  */
        /* JADX WARN: Code duplicated, block: B:57:0x0125  */
        /* JADX WARN: Code duplicated, block: B:58:0x0128  */
        /* JADX WARN: Code duplicated, block: B:60:0x012b  */
        /* JADX WARN: Code duplicated, block: B:61:0x012d  */
        /* JADX WARN: Code duplicated, block: B:63:0x013a  */
        /* JADX WARN: Code duplicated, block: B:64:0x0141  */
        /* JADX WARN: Code duplicated, block: B:66:0x0144  */
        /* JADX WARN: Code duplicated, block: B:71:0x01b1  */
        /* JADX WARN: Code duplicated, block: B:73:0x01bd  */
        /* JADX WARN: Code duplicated, block: B:75:0x01c1  */
        /* JADX WARN: Code duplicated, block: B:80:0x01dc A[LOOP:0: B:78:0x01d6->B:80:0x01dc, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:81:0x01e6  */
        /* JADX WARN: Code duplicated, block: B:83:0x01ea  */
        /* JADX WARN: Code duplicated, block: B:85:0x01fa  */
        /* JADX WARN: Code duplicated, block: B:86:0x0201  */
        /* JADX WARN: Code duplicated, block: B:88:0x0215  */
        /* JADX WARN: Code duplicated, block: B:90:0x021c  */
        /* JADX WARN: Code duplicated, block: B:92:0x0220  */
        /* JADX WARN: Code duplicated, block: B:95:0x0232 A[LOOP:1: B:93:0x022c->B:95:0x0232, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:98:0x0246 A[DONT_INVERT] */
        /* JADX WARN: Multi-variable type inference failed */
        public final void e(e eVar) {
            boolean z10;
            r rVar;
            long j;
            long j10;
            e eVar2;
            long j11;
            long j12;
            r rVar2;
            long j13;
            int size;
            int i10;
            e.c cVar;
            long j14;
            e eVar3;
            int i11;
            int i12;
            r rVar3;
            e.c cVar2;
            int i13;
            e eVar4;
            IOException iOException;
            Uri uriBuild;
            long size2;
            e eVar5;
            IOException cVar3;
            boolean z11;
            w.c cVar4;
            Iterator<i.a> it;
            e eVar6;
            e.C0277e c0277e;
            long j15;
            e eVar7;
            e.C0277e c0277e2;
            Uri.Builder builderBuildUpon;
            e eVar8;
            e.C0277e c0277e3;
            String str;
            e eVar9;
            r rVar4;
            int size3;
            Iterator<i.a> it2;
            int size4;
            int size5;
            int size6;
            e eVar10 = this.f28151d;
            long jElapsedRealtime = SystemClock.elapsedRealtime();
            this.f28152e = jElapsedRealtime;
            b bVar = b.this;
            CopyOnWriteArrayList<i.a> copyOnWriteArrayList = bVar.f28138e;
            if (eVar10 != null) {
                long j16 = eVar.f28185k;
                long j17 = eVar10.f28185k;
                z10 = j16 > j17 || (j16 >= j17 && ((size4 = eVar.f28192r.size() - eVar10.f28192r.size()) == 0 ? (size5 = eVar.f28193s.size()) > (size6 = eVar10.f28193s.size()) || (size5 == size6 && eVar.f28189o && !eVar10.f28189o) : size4 > 0));
                rVar = eVar.f28192r;
                j = eVar.f28185k;
                j10 = 0;
                if (z10) {
                    copyOnWriteArrayList = copyOnWriteArrayList;
                    if (eVar.f28190p) {
                        j11 = eVar.f28183h;
                    } else {
                        eVar2 = bVar.f28144l;
                        if (eVar2 != null) {
                            j11 = eVar2.f28183h;
                        } else {
                            j11 = 0;
                        }
                        if (eVar10 == null) {
                            long j18 = eVar10.f28183h;
                            j12 = eVar10.f28185k;
                            rVar2 = eVar10.f28192r;
                            j13 = j11;
                            size = rVar2.size();
                            i10 = (int) (j - j12);
                            if (i10 < rVar2.size()) {
                                cVar = (e.c) rVar2.get(i10);
                            } else {
                                cVar = null;
                            }
                            if (cVar != null) {
                                j14 = cVar.f28206e;
                            } else if (size == j - j12) {
                                j14 = eVar10.u;
                            }
                            j11 = j18 + j14;
                        }
                        if (eVar.f28184i) {
                            i13 = eVar.j;
                        } else {
                            eVar3 = bVar.f28144l;
                            if (eVar3 != null) {
                                i11 = eVar3.j;
                            } else {
                                i11 = 0;
                            }
                            if (eVar10 == null) {
                                i12 = (int) (j - eVar10.f28185k);
                                rVar3 = eVar10.f28192r;
                                if (i12 < rVar3.size()) {
                                    cVar2 = (e.c) rVar3.get(i12);
                                } else {
                                    cVar2 = null;
                                }
                                if (cVar2 != null) {
                                    i11 = (eVar10.j + cVar2.f28205d) - ((e.c) rVar.get(0)).f28205d;
                                }
                            }
                            i13 = i11;
                        }
                        iOException = null;
                        j = j;
                        eVar4 = new e(eVar.f28179d, eVar.f28217a, eVar.f28218b, eVar.f28180e, eVar.f28182g, j13, true, i13, eVar.f28185k, eVar.f28186l, eVar.f28187m, eVar.f28188n, eVar.f28219c, eVar.f28189o, eVar.f28190p, eVar.f28191q, rVar, eVar.f28193s, eVar.f28195v, eVar.f28194t);
                    }
                    j13 = j11;
                    if (eVar.f28184i) {
                        i13 = eVar.j;
                    } else {
                        eVar3 = bVar.f28144l;
                        if (eVar3 != null) {
                            i11 = eVar3.j;
                        } else {
                            i11 = 0;
                        }
                        if (eVar10 == null) {
                            i12 = (int) (j - eVar10.f28185k);
                            rVar3 = eVar10.f28192r;
                            if (i12 < rVar3.size()) {
                                cVar2 = (e.c) rVar3.get(i12);
                            } else {
                                cVar2 = null;
                            }
                            if (cVar2 != null) {
                                i11 = (eVar10.j + cVar2.f28205d) - ((e.c) rVar.get(0)).f28205d;
                            }
                        }
                        i13 = i11;
                    }
                    iOException = null;
                    j = j;
                    eVar4 = new e(eVar.f28179d, eVar.f28217a, eVar.f28218b, eVar.f28180e, eVar.f28182g, j13, true, i13, eVar.f28185k, eVar.f28186l, eVar.f28187m, eVar.f28188n, eVar.f28219c, eVar.f28189o, eVar.f28190p, eVar.f28191q, rVar, eVar.f28193s, eVar.f28195v, eVar.f28194t);
                } else {
                    if (eVar.f28189o) {
                        eVar4 = eVar10;
                    } else if (eVar10.f28189o) {
                        eVar4 = eVar10;
                        copyOnWriteArrayList = copyOnWriteArrayList;
                        j = j;
                        iOException = null;
                    } else {
                        eVar4 = new e(eVar10.f28179d, eVar10.f28217a, eVar10.f28218b, eVar10.f28180e, eVar10.f28182g, eVar10.f28183h, eVar10.f28184i, eVar10.j, eVar10.f28185k, eVar10.f28186l, eVar10.f28187m, eVar10.f28188n, eVar10.f28219c, true, eVar10.f28190p, eVar10.f28191q, eVar10.f28192r, eVar10.f28193s, eVar10.f28195v, eVar10.f28194t);
                    }
                    iOException = null;
                }
                this.f28151d = eVar4;
                uriBuild = this.f28148a;
                if (eVar4 != eVar10) {
                    this.j = iOException;
                    this.f28153f = jElapsedRealtime;
                    if (uriBuild.equals(bVar.f28143k)) {
                        if (bVar.f28144l == null) {
                            bVar.f28145m = !eVar4.f28189o;
                            bVar.f28146n = eVar4.f28183h;
                        }
                        bVar.f28144l = eVar4;
                        bVar.f28142i.w(eVar4);
                    }
                    it2 = copyOnWriteArrayList.iterator();
                    while (it2.hasNext()) {
                        it2.next().d();
                    }
                } else if (!eVar4.f28189o) {
                    size2 = j + ((long) eVar.f28192r.size());
                    eVar5 = this.f28151d;
                    if (size2 < eVar5.f28185k) {
                        cVar3 = new i.b();
                        z11 = true;
                    } else {
                        if (jElapsedRealtime - this.f28153f > c5.f.c(eVar5.f28187m) * 3.5d) {
                            cVar3 = new i.c();
                        } else {
                            cVar3 = iOException;
                        }
                        z11 = false;
                    }
                    if (cVar3 != null) {
                        this.j = cVar3;
                        cVar4 = new w.c(1, cVar3);
                        it = copyOnWriteArrayList.iterator();
                        while (it.hasNext()) {
                            it.next().b(uriBuild, cVar4, z11);
                        }
                    }
                }
                eVar6 = this.f28151d;
                c0277e = eVar6.f28195v;
                j15 = eVar6.f28187m;
                if (!c0277e.f28216e) {
                    if (eVar6 == eVar10) {
                        j15 /= 2;
                    }
                    j10 = j15;
                }
                this.f28154g = c5.f.c(j10) + jElapsedRealtime;
                if (this.f28151d.f28188n == -9223372036854775807L || uriBuild.equals(bVar.f28143k)) {
                    eVar7 = this.f28151d;
                    if (eVar7.f28189o) {
                    }
                    c0277e2 = eVar7.f28195v;
                    if (c0277e2.f28212a == -9223372036854775807L || c0277e2.f28216e) {
                        builderBuildUpon = uriBuild.buildUpon();
                        eVar8 = this.f28151d;
                        if (eVar8.f28195v.f28216e) {
                            builderBuildUpon.appendQueryParameter("_HLS_msn", String.valueOf(eVar8.f28185k + ((long) eVar8.f28192r.size())));
                            eVar9 = this.f28151d;
                            if (eVar9.f28188n != -9223372036854775807L) {
                                rVar4 = eVar9.f28193s;
                                size3 = rVar4.size();
                                if (!rVar4.isEmpty() && ((e.a) q9.w.b(rVar4)).f28197m) {
                                    size3--;
                                }
                                builderBuildUpon.appendQueryParameter("_HLS_part", String.valueOf(size3));
                            }
                        }
                        c0277e3 = this.f28151d.f28195v;
                        if (c0277e3.f28212a != -9223372036854775807L) {
                            if (c0277e3.f28213b) {
                                str = "v2";
                            } else {
                                str = "YES";
                            }
                            builderBuildUpon.appendQueryParameter("_HLS_skip", str);
                        }
                        uriBuild = builderBuildUpon.build();
                    }
                    c(uriBuild);
                }
                return;
            }
            eVar.getClass();
            rVar = eVar.f28192r;
            j = eVar.f28185k;
            j10 = 0;
            if (z10) {
                if (eVar.f28189o) {
                    eVar4 = eVar10;
                } else if (eVar10.f28189o) {
                    eVar4 = eVar10;
                    copyOnWriteArrayList = copyOnWriteArrayList;
                    j = j;
                    iOException = null;
                } else {
                    eVar4 = new e(eVar10.f28179d, eVar10.f28217a, eVar10.f28218b, eVar10.f28180e, eVar10.f28182g, eVar10.f28183h, eVar10.f28184i, eVar10.j, eVar10.f28185k, eVar10.f28186l, eVar10.f28187m, eVar10.f28188n, eVar10.f28219c, true, eVar10.f28190p, eVar10.f28191q, eVar10.f28192r, eVar10.f28193s, eVar10.f28195v, eVar10.f28194t);
                }
                iOException = null;
            } else {
                copyOnWriteArrayList = copyOnWriteArrayList;
                if (eVar.f28190p) {
                    j11 = eVar.f28183h;
                } else {
                    eVar2 = bVar.f28144l;
                    if (eVar2 != null) {
                        j11 = eVar2.f28183h;
                    } else {
                        j11 = 0;
                    }
                    if (eVar10 == null) {
                        long j19 = eVar10.f28183h;
                        j12 = eVar10.f28185k;
                        rVar2 = eVar10.f28192r;
                        j13 = j11;
                        size = rVar2.size();
                        i10 = (int) (j - j12);
                        if (i10 < rVar2.size()) {
                            cVar = (e.c) rVar2.get(i10);
                        } else {
                            cVar = null;
                        }
                        if (cVar != null) {
                            j14 = cVar.f28206e;
                        } else if (size == j - j12) {
                            j14 = eVar10.u;
                        }
                        j11 = j19 + j14;
                    }
                    if (eVar.f28184i) {
                        i13 = eVar.j;
                    } else {
                        eVar3 = bVar.f28144l;
                        if (eVar3 != null) {
                            i11 = eVar3.j;
                        } else {
                            i11 = 0;
                        }
                        if (eVar10 == null) {
                            i12 = (int) (j - eVar10.f28185k);
                            rVar3 = eVar10.f28192r;
                            if (i12 < rVar3.size()) {
                                cVar2 = (e.c) rVar3.get(i12);
                            } else {
                                cVar2 = null;
                            }
                            if (cVar2 != null) {
                                i11 = (eVar10.j + cVar2.f28205d) - ((e.c) rVar.get(0)).f28205d;
                            }
                        }
                        i13 = i11;
                    }
                    iOException = null;
                    j = j;
                    eVar4 = new e(eVar.f28179d, eVar.f28217a, eVar.f28218b, eVar.f28180e, eVar.f28182g, j13, true, i13, eVar.f28185k, eVar.f28186l, eVar.f28187m, eVar.f28188n, eVar.f28219c, eVar.f28189o, eVar.f28190p, eVar.f28191q, rVar, eVar.f28193s, eVar.f28195v, eVar.f28194t);
                }
                j13 = j11;
                if (eVar.f28184i) {
                    i13 = eVar.j;
                } else {
                    eVar3 = bVar.f28144l;
                    if (eVar3 != null) {
                        i11 = eVar3.j;
                    } else {
                        i11 = 0;
                    }
                    if (eVar10 == null) {
                        i12 = (int) (j - eVar10.f28185k);
                        rVar3 = eVar10.f28192r;
                        if (i12 < rVar3.size()) {
                            cVar2 = (e.c) rVar3.get(i12);
                        } else {
                            cVar2 = null;
                        }
                        if (cVar2 != null) {
                            i11 = (eVar10.j + cVar2.f28205d) - ((e.c) rVar.get(0)).f28205d;
                        }
                    }
                    i13 = i11;
                }
                iOException = null;
                j = j;
                eVar4 = new e(eVar.f28179d, eVar.f28217a, eVar.f28218b, eVar.f28180e, eVar.f28182g, j13, true, i13, eVar.f28185k, eVar.f28186l, eVar.f28187m, eVar.f28188n, eVar.f28219c, eVar.f28189o, eVar.f28190p, eVar.f28191q, rVar, eVar.f28193s, eVar.f28195v, eVar.f28194t);
            }
            this.f28151d = eVar4;
            uriBuild = this.f28148a;
            if (eVar4 != eVar10) {
                this.j = iOException;
                this.f28153f = jElapsedRealtime;
                if (uriBuild.equals(bVar.f28143k)) {
                    if (bVar.f28144l == null) {
                        bVar.f28145m = !eVar4.f28189o;
                        bVar.f28146n = eVar4.f28183h;
                    }
                    bVar.f28144l = eVar4;
                    bVar.f28142i.w(eVar4);
                }
                it2 = copyOnWriteArrayList.iterator();
                while (it2.hasNext()) {
                    it2.next().d();
                }
            } else if (!eVar4.f28189o) {
                size2 = j + ((long) eVar.f28192r.size());
                eVar5 = this.f28151d;
                if (size2 < eVar5.f28185k) {
                    cVar3 = new i.b();
                    z11 = true;
                } else {
                    if (jElapsedRealtime - this.f28153f > c5.f.c(eVar5.f28187m) * 3.5d) {
                        cVar3 = new i.c();
                    } else {
                        cVar3 = iOException;
                    }
                    z11 = false;
                }
                if (cVar3 != null) {
                    this.j = cVar3;
                    cVar4 = new w.c(1, cVar3);
                    it = copyOnWriteArrayList.iterator();
                    while (it.hasNext()) {
                        it.next().b(uriBuild, cVar4, z11);
                    }
                }
            }
            eVar6 = this.f28151d;
            c0277e = eVar6.f28195v;
            j15 = eVar6.f28187m;
            if (!c0277e.f28216e) {
                if (eVar6 == eVar10) {
                    j15 /= 2;
                }
                j10 = j15;
            }
            this.f28154g = c5.f.c(j10) + jElapsedRealtime;
            if (this.f28151d.f28188n == -9223372036854775807L) {
            }
            eVar7 = this.f28151d;
            if (eVar7.f28189o) {
                c0277e2 = eVar7.f28195v;
                if (c0277e2.f28212a == -9223372036854775807L) {
                    builderBuildUpon = uriBuild.buildUpon();
                    eVar8 = this.f28151d;
                    if (eVar8.f28195v.f28216e) {
                        builderBuildUpon.appendQueryParameter("_HLS_msn", String.valueOf(eVar8.f28185k + ((long) eVar8.f28192r.size())));
                        eVar9 = this.f28151d;
                        if (eVar9.f28188n != -9223372036854775807L) {
                            rVar4 = eVar9.f28193s;
                            size3 = rVar4.size();
                            if (!rVar4.isEmpty()) {
                                size3--;
                            }
                            builderBuildUpon.appendQueryParameter("_HLS_part", String.valueOf(size3));
                        }
                    }
                    c0277e3 = this.f28151d.f28195v;
                    if (c0277e3.f28212a != -9223372036854775807L) {
                        if (c0277e3.f28213b) {
                            str = "v2";
                        } else {
                            str = "YES";
                        }
                        builderBuildUpon.appendQueryParameter("_HLS_skip", str);
                    }
                    uriBuild = builderBuildUpon.build();
                } else {
                    builderBuildUpon = uriBuild.buildUpon();
                    eVar8 = this.f28151d;
                    if (eVar8.f28195v.f28216e) {
                        builderBuildUpon.appendQueryParameter("_HLS_msn", String.valueOf(eVar8.f28185k + ((long) eVar8.f28192r.size())));
                        eVar9 = this.f28151d;
                        if (eVar9.f28188n != -9223372036854775807L) {
                            rVar4 = eVar9.f28193s;
                            size3 = rVar4.size();
                            if (!rVar4.isEmpty()) {
                                size3--;
                            }
                            builderBuildUpon.appendQueryParameter("_HLS_part", String.valueOf(size3));
                        }
                    }
                    c0277e3 = this.f28151d.f28195v;
                    if (c0277e3.f28212a != -9223372036854775807L) {
                        if (c0277e3.f28213b) {
                            str = "v2";
                        } else {
                            str = "YES";
                        }
                        builderBuildUpon.appendQueryParameter("_HLS_skip", str);
                    }
                    uriBuild = builderBuildUpon.build();
                }
                c(uriBuild);
            }
        }

        @Override // c7.x.a
        public final void m(x.d dVar, long j, long j10, boolean z10) {
            z zVar = (z) dVar;
            long j11 = zVar.f5528a;
            b0 b0Var = zVar.f5531d;
            Uri uri = b0Var.f5376c;
            k kVar = new k(b0Var.f5377d);
            b bVar = b.this;
            bVar.f28136c.getClass();
            bVar.f28139f.d(kVar, 4, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // c7.x.a
        public final void p(x.d dVar, long j, long j10) {
            z zVar = (z) dVar;
            f fVar = (f) zVar.f5533f;
            b0 b0Var = zVar.f5531d;
            Uri uri = b0Var.f5376c;
            k kVar = new k(b0Var.f5377d);
            if (fVar instanceof e) {
                e((e) fVar);
                b.this.f28139f.f(kVar, 4);
            } else {
                c1 c1VarB = c1.b(null, "Loaded playlist has unexpected type.");
                this.j = c1VarB;
                b.this.f28139f.j(kVar, 4, c1VarB, true);
            }
            b.this.f28136c.getClass();
        }
    }

    public b(l6.c cVar, s sVar, h hVar) {
        this.f28134a = cVar;
        this.f28135b = hVar;
        this.f28136c = sVar;
    }

    @Override // m6.i
    public final void a(j jVar) {
        this.f28138e.remove(jVar);
    }

    @Override // m6.i
    public final void b(Uri uri) throws IOException {
        C0276b c0276b = this.f28137d.get(uri);
        c0276b.f28149b.a();
        IOException iOException = c0276b.j;
        if (iOException != null) {
            throw iOException;
        }
    }

    @Override // m6.i
    public final long c() {
        return this.f28146n;
    }

    @Override // c7.x.a
    public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
        z zVar = (z) dVar;
        long j11 = zVar.f5528a;
        b0 b0Var = zVar.f5531d;
        Uri uri = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        int i11 = zVar.f5530c;
        w wVar = this.f28136c;
        ((s) wVar).getClass();
        long jMin = ((iOException instanceof c1) || (iOException instanceof FileNotFoundException) || (iOException instanceof c7.u.a) || (iOException instanceof x.g)) ? -9223372036854775807L : Math.min((i10 - 1) * 1000, 5000);
        boolean z10 = jMin == -9223372036854775807L;
        this.f28139f.j(kVar, i11, iOException, z10);
        if (z10) {
            wVar.getClass();
        }
        return z10 ? x.f5512f : new x.b(0, jMin);
    }

    @Override // m6.i
    public final d e() {
        return this.j;
    }

    @Override // m6.i
    public final void f(Uri uri) {
        C0276b c0276b = this.f28137d.get(uri);
        c0276b.c(c0276b.f28148a);
    }

    @Override // m6.i
    public final e g(boolean z10, Uri uri) {
        HashMap<Uri, C0276b> map = this.f28137d;
        e eVar = map.get(uri).f28151d;
        if (eVar != null && z10 && !uri.equals(this.f28143k)) {
            List<d.b> list = this.j.f28162e;
            for (int i10 = 0; i10 < list.size(); i10++) {
                if (uri.equals(list.get(i10).f28173a)) {
                    e eVar2 = this.f28144l;
                    if (eVar2 != null && eVar2.f28189o) {
                        break;
                    }
                    this.f28143k = uri;
                    C0276b c0276b = map.get(uri);
                    e eVar3 = c0276b.f28151d;
                    if (eVar3 == null || !eVar3.f28189o) {
                        c0276b.c(l(uri));
                        return eVar;
                    }
                    this.f28144l = eVar3;
                    this.f28142i.w(eVar3);
                    return eVar;
                }
            }
        }
        return eVar;
    }

    @Override // m6.i
    public final boolean h(Uri uri) {
        int i10;
        C0276b c0276b = this.f28137d.get(uri);
        if (c0276b.f28151d == null) {
            return false;
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        long jMax = Math.max(30000L, c5.f.c(c0276b.f28151d.u));
        e eVar = c0276b.f28151d;
        return eVar.f28189o || (i10 = eVar.f28179d) == 2 || i10 == 1 || c0276b.f28152e + jMax > jElapsedRealtime;
    }

    @Override // m6.i
    public final void i(j jVar) {
        this.f28138e.add(jVar);
    }

    @Override // m6.i
    public final boolean j() {
        return this.f28145m;
    }

    @Override // m6.i
    public final boolean k(Uri uri, long j) {
        C0276b c0276b = this.f28137d.get(uri);
        if (c0276b != null) {
            return !C0276b.a(c0276b, j);
        }
        return false;
    }

    public final Uri l(Uri uri) {
        e.b bVar;
        e eVar = this.f28144l;
        if (eVar == null || !eVar.f28195v.f28216e || (bVar = (e.b) ((m0) eVar.f28194t).get(uri)) == null) {
            return uri;
        }
        Uri.Builder builderBuildUpon = uri.buildUpon();
        builderBuildUpon.appendQueryParameter("_HLS_msn", String.valueOf(bVar.f28198a));
        int i10 = bVar.f28199b;
        if (i10 != -1) {
            builderBuildUpon.appendQueryParameter("_HLS_part", String.valueOf(i10));
        }
        return builderBuildUpon.build();
    }

    @Override // c7.x.a
    public final void m(x.d dVar, long j, long j10, boolean z10) {
        z zVar = (z) dVar;
        long j11 = zVar.f5528a;
        b0 b0Var = zVar.f5531d;
        Uri uri = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        this.f28136c.getClass();
        this.f28139f.d(kVar, 4, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // c7.x.a
    public final void p(x.d dVar, long j, long j10) {
        d dVar2;
        z zVar = (z) dVar;
        f fVar = (f) zVar.f5533f;
        boolean z10 = fVar instanceof e;
        if (z10) {
            String str = fVar.f28217a;
            d dVar3 = d.f28160n;
            Uri uri = Uri.parse(str);
            Format.b bVar = new Format.b();
            bVar.f9439a = "0";
            bVar.j = "application/x-mpegURL";
            List listSingletonList = Collections.singletonList(new d.b(uri, new Format(bVar), null, null, null, null));
            List list = Collections.EMPTY_LIST;
            dVar2 = new d("", list, listSingletonList, list, list, list, list, null, null, false, Collections.EMPTY_MAP, list);
        } else {
            dVar2 = (d) fVar;
        }
        this.j = dVar2;
        this.f28143k = dVar2.f28162e.get(0).f28173a;
        this.f28138e.add(new a());
        List<Uri> list2 = dVar2.f28161d;
        int size = list2.size();
        for (int i10 = 0; i10 < size; i10++) {
            Uri uri2 = list2.get(i10);
            this.f28137d.put(uri2, new C0276b(uri2));
        }
        b0 b0Var = zVar.f5531d;
        Uri uri3 = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        C0276b c0276b = this.f28137d.get(this.f28143k);
        if (z10) {
            c0276b.e((e) fVar);
        } else {
            c0276b.c(c0276b.f28148a);
        }
        this.f28136c.getClass();
        this.f28139f.f(kVar, 4);
    }
}
