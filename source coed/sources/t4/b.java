package t4;

import a5.g;
import android.net.Uri;
import android.os.SystemClock;
import android.util.Base64;
import android.util.SparseArray;
import b5.r;
import com.google.android.exoplayer.MediaFormat;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.unity3d.services.core.di.ServiceProvider;
import e4.e;
import e4.l;
import e4.m;
import e4.o;
import e4.p;
import e4.s;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import l4.h;

/* JADX INFO: loaded from: classes.dex */
public final class b implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t4.a f34119a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a5.l f34120b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final p.b f34121c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f34122d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final h[] f34123e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final b5.h<c> f34124f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final h4.a.C0238a f34125g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final p f34126h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f34127i;
    public final ArrayList<a> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final SparseArray<e4.d> f34128k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final SparseArray<MediaFormat> f34129l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f34130m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public c f34131n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f34132o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f34133p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public a f34134q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public IOException f34135r;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaFormat f34136a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f34137b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final o f34138c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final o[] f34139d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int f34140e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int f34141f;

        public a(MediaFormat mediaFormat, int i10, o oVar) {
            this.f34136a = mediaFormat;
            this.f34137b = i10;
            this.f34138c = oVar;
            this.f34139d = null;
            this.f34140e = -1;
            this.f34141f = -1;
        }

        public a(MediaFormat mediaFormat, int i10, o[] oVarArr, int i11, int i12) {
            this.f34136a = mediaFormat;
            this.f34137b = i10;
            this.f34139d = oVarArr;
            this.f34140e = i11;
            this.f34141f = i12;
            this.f34138c = null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public b(b5.h hVar, t4.a aVar, a5.l lVar, p.a aVar2) {
        c cVar = (c) hVar.f4480l;
        this.f34124f = hVar;
        this.f34131n = cVar;
        this.f34119a = aVar;
        this.f34120b = lVar;
        this.f34126h = aVar2;
        this.f34122d = aw.dK;
        this.f34121c = new p.b();
        this.j = new ArrayList<>();
        this.f34128k = new SparseArray<>();
        this.f34129l = new SparseArray<>();
        this.f34127i = cVar.f34142a;
        c.a aVar3 = cVar.f34143b;
        if (aVar3 == null) {
            this.f34123e = null;
            this.f34125g = null;
            return;
        }
        byte[] bArr = aVar3.f34147b;
        StringBuilder sb2 = new StringBuilder();
        for (int i10 = 0; i10 < bArr.length; i10 += 2) {
            sb2.append((char) bArr[i10]);
        }
        String string = sb2.toString();
        byte[] bArrDecode = Base64.decode(string.substring(string.indexOf("<KID>") + 5, string.indexOf("</KID>")), 0);
        byte b10 = bArrDecode[0];
        bArrDecode[0] = bArrDecode[3];
        bArrDecode[3] = b10;
        byte b11 = bArrDecode[1];
        bArrDecode[1] = bArrDecode[2];
        bArrDecode[2] = b11;
        byte b12 = bArrDecode[4];
        bArrDecode[4] = bArrDecode[5];
        bArrDecode[5] = b12;
        byte b13 = bArrDecode[6];
        bArrDecode[6] = bArrDecode[7];
        bArrDecode[7] = b13;
        this.f34123e = new h[]{new h(8, bArrDecode)};
        h4.a.C0238a c0238a = new h4.a.C0238a();
        this.f34125g = c0238a;
        c0238a.f23827a.put(aVar3.f34146a, new h4.a.b("video/mp4", bArr));
    }

    @Override // e4.l
    public final void a() throws IOException {
        IOException iOException = this.f34135r;
        if (iOException != null) {
            throw iOException;
        }
        b5.h<c> hVar = this.f34124f;
        b5.h.b bVar = hVar.f4479k;
        if (bVar != null && hVar.f4478i > hVar.f4472c) {
            throw bVar;
        }
    }

    @Override // e4.l
    public final MediaFormat b(int i10) {
        return this.j.get(i10).f34136a;
    }

    @Override // e4.l
    public final void c(e4.c cVar) {
    }

    @Override // e4.l
    public final void d(List<? extends s> list, long j, e eVar) {
        boolean z10;
        int iC;
        int i10;
        long j10;
        e4.c cVar;
        if (this.f34135r != null) {
            eVar.f22043b = null;
            return;
        }
        int size = list.size();
        p.b bVar = this.f34121c;
        bVar.f22115a = size;
        a aVar = this.f34134q;
        o[] oVarArr = aVar.f34139d;
        if (oVarArr != null) {
            this.f34126h.a(list, j, oVarArr, this.f34121c);
        } else {
            bVar.f22117c = aVar.f34138c;
            bVar.f22116b = 2;
        }
        o oVar = bVar.f22117c;
        int i11 = bVar.f22115a;
        eVar.f22042a = i11;
        if (oVar == null) {
            eVar.f22043b = null;
            return;
        }
        if (i11 == list.size() && (cVar = eVar.f22043b) != null && cVar.f22033c.equals(oVar)) {
            return;
        }
        eVar.f22043b = null;
        c cVar2 = this.f34131n;
        c.b bVar2 = cVar2.f34144c[this.f34134q.f34137b];
        int i12 = bVar2.f34151d;
        long[] jArr = bVar2.f34155h;
        c.C0359c[] c0359cArr = bVar2.f34150c;
        if (i12 == 0) {
            if (cVar2.f34142a) {
                this.f34133p = true;
                return;
            } else {
                eVar.f22044c = true;
                return;
            }
        }
        boolean zIsEmpty = list.isEmpty();
        boolean z11 = this.f34127i;
        if (zIsEmpty) {
            if (z11) {
                c cVar3 = this.f34131n;
                long jMax = Long.MIN_VALUE;
                int i13 = 0;
                while (true) {
                    c.b[] bVarArr = cVar3.f34144c;
                    if (i13 >= bVarArr.length) {
                        break;
                    }
                    c.b bVar3 = bVarArr[i13];
                    int i14 = bVar3.f34151d;
                    if (i14 > 0) {
                        int i15 = i14 - 1;
                        jMax = Math.max(jMax, bVar3.a(i15) + bVar3.f34155h[i15]);
                    }
                    i13++;
                    z11 = z11;
                }
                z10 = z11;
                j10 = jMax - this.f34122d;
            } else {
                z10 = z11;
                j10 = j;
            }
            iC = r.c(jArr, j10, true);
        } else {
            z10 = z11;
            iC = (list.get(eVar.f22042a - 1).f22125i + 1) - this.f34132o;
        }
        if (z10 && iC < 0) {
            this.f34135r = new c4.a();
            return;
        }
        boolean z12 = this.f34131n.f34142a;
        if (!z12) {
            i10 = 1;
            if (iC >= i12) {
                eVar.f22044c = true;
                return;
            }
        } else if (iC >= i12) {
            this.f34133p = true;
            return;
        } else {
            i10 = 1;
            if (iC == i12 - 1) {
                this.f34133p = true;
            }
        }
        boolean z13 = !z12 && iC == i12 - i10;
        long j11 = jArr[iC];
        long jA = z13 ? -1L : bVar2.a(iC) + j11;
        int i16 = iC + this.f34132o;
        int i17 = 0;
        while (i17 < c0359cArr.length) {
            if (c0359cArr[i17].f34157a.equals(oVar)) {
                int i18 = this.f34134q.f34137b;
                a1.h.f(i18 <= 65536 && i17 <= 65536);
                int i19 = (i18 << 16) | i17;
                List<Long> list2 = bVar2.f34154g;
                a1.h.f(list2 != null);
                a1.h.f(iC < list2.size());
                String string = Integer.toString(c0359cArr[i17].f34157a.f22104c);
                String string2 = list2.get(iC).toString();
                Uri uriO = a4.c.o(bVar2.f34152e, bVar2.f34153f.replace("{bitrate}", string).replace("{Bitrate}", string).replace("{start time}", string2).replace("{start_time}", string2));
                e4.d dVar = this.f34128k.get(i19);
                int i20 = bVar.f22116b;
                MediaFormat mediaFormat = this.f34129l.get(i19);
                a aVar2 = this.f34134q;
                eVar.f22043b = new m(this.f34120b, new g(uriO, 0L, 0L, -1L, null, 0), i20, oVar, j11, jA, i16, j11, dVar, mediaFormat, aVar2.f34140e, aVar2.f34141f, this.f34125g, true, -1);
                return;
            }
            i17++;
        }
        throw new IllegalStateException("Invalid format: " + oVar);
    }

    @Override // e4.l
    public final void disable() {
        a5.p pVar;
        if (this.f34134q.f34139d != null) {
            this.f34126h.getClass();
        }
        b5.h<c> hVar = this.f34124f;
        if (hVar != null) {
            int i10 = hVar.f4474e - 1;
            hVar.f4474e = i10;
            if (i10 == 0 && (pVar = hVar.f4475f) != null) {
                pVar.b(null);
                hVar.f4475f = null;
            }
        }
        this.f34121c.f22117c = null;
        this.f34135r = null;
    }

    @Override // e4.l
    public final void e() {
        b5.h<c> hVar = this.f34124f;
        if (hVar != null && this.f34131n.f34142a && this.f34135r == null) {
            c cVar = hVar.f4480l;
            c cVar2 = this.f34131n;
            if (cVar2 != cVar && cVar != null) {
                c.b[] bVarArr = cVar2.f34144c;
                int i10 = this.f34134q.f34137b;
                c.b bVar = bVarArr[i10];
                int i11 = bVar.f34151d;
                c.b bVar2 = cVar.f34144c[i10];
                if (i11 == 0 || bVar2.f34151d == 0) {
                    this.f34132o += i11;
                } else {
                    int i12 = i11 - 1;
                    long jA = bVar.a(i12) + bVar.f34155h[i12];
                    long j = bVar2.f34155h[0];
                    if (jA <= j) {
                        this.f34132o += i11;
                    } else {
                        this.f34132o = r.c(bVar.f34155h, j, true) + this.f34132o;
                    }
                }
                this.f34131n = cVar;
                this.f34133p = false;
            }
            if (!this.f34133p || SystemClock.elapsedRealtime() <= this.f34124f.f4481m + ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT) {
                return;
            }
            this.f34124f.a();
        }
    }

    @Override // e4.l
    public final void f(int i10) {
        a aVar = this.j.get(i10);
        this.f34134q = aVar;
        if (aVar.f34139d != null) {
            this.f34126h.getClass();
        }
        b5.h<c> hVar = this.f34124f;
        if (hVar != null) {
            int i11 = hVar.f4474e;
            hVar.f4474e = i11 + 1;
            if (i11 == 0) {
                hVar.f4478i = 0;
                hVar.f4479k = null;
            }
        }
    }

    public final MediaFormat g(c cVar, int i10, int i11) {
        List listSingletonList;
        MediaFormat mediaFormatF;
        int i12;
        a1.h.f(i10 <= 65536 && i11 <= 65536);
        int i13 = (i10 << 16) | i11;
        SparseArray<MediaFormat> sparseArray = this.f34129l;
        MediaFormat mediaFormat = sparseArray.get(i13);
        if (mediaFormat != null) {
            return mediaFormat;
        }
        long j = this.f34127i ? -1L : cVar.f34145d;
        c.b bVar = cVar.f34144c[i10];
        c.C0359c[] c0359cArr = bVar.f34150c;
        int i14 = bVar.f34148a;
        c.C0359c c0359c = c0359cArr[i11];
        o oVar = c0359c.f34157a;
        byte[][] bArr = c0359c.f34158b;
        if (i14 == 0) {
            if (bArr != null) {
                listSingletonList = Arrays.asList(bArr);
            } else {
                int i15 = oVar.f22109h;
                int i16 = oVar.f22108g;
                int i17 = -1;
                for (int i18 = 0; i18 < 13; i18++) {
                    if (i15 == b5.b.f4451b[i18]) {
                        i17 = i18;
                    }
                }
                int i19 = -1;
                for (int i20 = 0; i20 < 16; i20++) {
                    if (i16 == b5.b.f4452c[i20]) {
                        i19 = i20;
                    }
                }
                listSingletonList = Collections.singletonList(new byte[]{(byte) ((i17 >> 1) | 16), (byte) (((i17 & 1) << 7) | (i19 << 3))});
            }
            mediaFormatF = MediaFormat.f(oVar.f22102a, oVar.f22103b, oVar.f22104c, -1, j, oVar.f22108g, oVar.f22109h, listSingletonList, oVar.j, -1);
            i12 = l4.g.f27257k;
        } else if (i14 == 1) {
            mediaFormatF = MediaFormat.i(oVar.f22102a, oVar.f22103b, oVar.f22104c, -1, j, oVar.f22105d, oVar.f22106e, Arrays.asList(bArr), -1, -1.0f, null, -1, null);
            i12 = l4.g.j;
        } else {
            if (i14 != 2) {
                throw new IllegalStateException(androidx.appcompat.view.menu.r.f(i14, "Invalid type: "));
            }
            mediaFormatF = MediaFormat.g(oVar.f22104c, j, Long.MAX_VALUE, oVar.f22102a, oVar.f22103b, oVar.j);
            i12 = l4.g.f27258l;
        }
        MediaFormat mediaFormat2 = mediaFormatF;
        l4.d dVar = new l4.d(3, new l4.g(i11, i12, bVar.f34149b, -1L, mediaFormat2, this.f34123e, i12 == l4.g.j ? 4 : -1, null, null));
        sparseArray.put(i13, mediaFormat2);
        this.f34128k.put(i13, new e4.d(dVar));
        return mediaFormat2;
    }

    @Override // e4.l
    public final int getTrackCount() {
        return this.j.size();
    }

    @Override // e4.l
    public final boolean j() {
        if (!this.f34130m) {
            this.f34130m = true;
            try {
                this.f34119a.a(this.f34131n, this);
            } catch (IOException e10) {
                this.f34135r = e10;
            }
        }
        return this.f34135r == null;
    }
}
