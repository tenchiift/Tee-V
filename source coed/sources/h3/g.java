package h3;

import android.content.Context;
import android.content.ContextWrapper;
import android.graphics.Bitmap;
import android.view.View;
import android.widget.ImageView;
import androidx.mediarouter.media.x;
import dc.u;
import java.util.LinkedHashMap;
import java.util.List;
import okhttp3.Headers;
import zc.y;

/* JADX INFO: loaded from: classes.dex */
public final class g {
    public final int A;
    public final int B;
    public final int C;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f23740a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f23741b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j3.b f23742c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b f23743d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Bitmap.Config f23744e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final i3.c f23745f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final List<k3.b> f23746g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final l3.c.a f23747h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Headers f23748i;
    public final q j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f23749k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f23750l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final boolean f23751m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f23752n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final y f23753o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final y f23754p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final y f23755q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final y f23756r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final androidx.lifecycle.k f23757s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final i3.h f23758t;
    public final i3.f u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final m f23759v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final Integer f23760w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final Integer f23761x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final c f23762y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final h3.b f23763z;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f23764a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public h3.b f23765b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Object f23766c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public j3.b f23767d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public b f23768e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public List<? extends k3.b> f23769f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public l3.c.a f23770g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final Headers.Builder f23771h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final LinkedHashMap f23772i;
        public final boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public Boolean f23773k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public Boolean f23774l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final boolean f23775m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final m.a f23776n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public Integer f23777o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public Integer f23778p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public i3.h f23779q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public i3.f f23780r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public androidx.lifecycle.k f23781s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public i3.h f23782t;
        public i3.f u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public int f23783v;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public int f23784w;

        public a(Context context) {
            this.f23764a = context;
            this.f23765b = m3.h.f28035a;
            this.f23766c = null;
            this.f23767d = null;
            this.f23768e = null;
            this.f23769f = u.f21755a;
            this.f23770g = null;
            this.f23771h = null;
            this.f23772i = null;
            this.j = true;
            this.f23773k = null;
            this.f23774l = null;
            this.f23775m = true;
            this.f23783v = 0;
            this.f23784w = 0;
            this.f23776n = null;
            this.f23777o = null;
            this.f23778p = null;
            this.f23779q = null;
            this.f23780r = null;
            this.f23781s = null;
            this.f23782t = null;
            this.u = null;
        }

        public a(g gVar, Context context) {
            this.f23764a = context;
            this.f23765b = gVar.f23763z;
            this.f23766c = gVar.f23741b;
            this.f23767d = gVar.f23742c;
            this.f23768e = gVar.f23743d;
            c cVar = gVar.f23762y;
            cVar.getClass();
            this.f23769f = gVar.f23746g;
            this.f23770g = cVar.f23731c;
            this.f23771h = gVar.f23748i.newBuilder();
            this.f23772i = new LinkedHashMap(gVar.j.f23814a);
            this.j = gVar.f23749k;
            this.f23773k = cVar.f23732d;
            this.f23774l = cVar.f23733e;
            this.f23775m = gVar.f23752n;
            this.f23783v = cVar.f23734f;
            this.f23784w = cVar.f23735g;
            m mVar = gVar.f23759v;
            mVar.getClass();
            this.f23776n = new m.a(mVar);
            this.f23777o = gVar.f23760w;
            this.f23778p = gVar.f23761x;
            this.f23779q = cVar.f23729a;
            this.f23780r = cVar.f23730b;
            if (gVar.f23740a == context) {
                this.f23781s = gVar.f23757s;
                this.f23782t = gVar.f23758t;
                this.u = gVar.u;
            } else {
                this.f23781s = null;
                this.f23782t = null;
                this.u = null;
            }
        }

        /* JADX WARN: Code duplicated, block: B:106:0x015f  */
        public final g a() {
            boolean zBooleanValue;
            y yVar;
            Object obj;
            View viewF;
            i3.h eVar;
            Object obj2 = this.f23766c;
            if (obj2 == null) {
                obj2 = i.f23785a;
            }
            Object obj3 = obj2;
            j3.b bVar = this.f23767d;
            b bVar2 = this.f23768e;
            h3.b bVar3 = this.f23765b;
            Bitmap.Config config = bVar3.f23725g;
            i3.c cVar = bVar3.f23724f;
            List<? extends k3.b> list = this.f23769f;
            l3.c.a aVar = this.f23770g;
            if (aVar == null) {
                aVar = bVar3.f23723e;
            }
            l3.c.a aVar2 = aVar;
            Headers.Builder builder = this.f23771h;
            Headers headersBuild = builder != null ? builder.build() : null;
            if (headersBuild == null) {
                headersBuild = m3.j.f28038c;
            } else {
                Bitmap.Config[] configArr = m3.j.f28036a;
            }
            Headers headers = headersBuild;
            LinkedHashMap linkedHashMap = this.f23772i;
            q qVar = linkedHashMap != null ? new q(m3.b.b(linkedHashMap)) : null;
            if (qVar == null) {
                qVar = q.f23813b;
            }
            q qVar2 = qVar;
            Boolean bool = this.f23773k;
            boolean zBooleanValue2 = bool != null ? bool.booleanValue() : this.f23765b.f23726h;
            Boolean bool2 = this.f23774l;
            if (bool2 != null) {
                zBooleanValue = bool2.booleanValue();
            } else {
                this.f23765b.getClass();
                zBooleanValue = false;
            }
            int i10 = this.f23783v;
            if (i10 == 0) {
                i10 = this.f23765b.f23727i;
            }
            int i11 = i10;
            int i12 = this.f23784w;
            if (i12 == 0) {
                i12 = this.f23765b.j;
            }
            int i13 = i12;
            h3.b bVar4 = this.f23765b;
            int i14 = bVar4.f23728k;
            y yVar2 = bVar4.f23719a;
            y yVar3 = bVar4.f23720b;
            y yVar4 = bVar4.f23721c;
            y yVar5 = bVar4.f23722d;
            androidx.lifecycle.k lifecycle = this.f23781s;
            Context context = this.f23764a;
            if (lifecycle == null) {
                j3.b bVar5 = this.f23767d;
                yVar = yVar5;
                Object context2 = bVar5 instanceof j3.c ? ((j3.c) bVar5).f().getContext() : context;
                while (true) {
                    if (context2 instanceof androidx.lifecycle.r) {
                        lifecycle = ((androidx.lifecycle.r) context2).getLifecycle();
                        break;
                    }
                    if (!(context2 instanceof ContextWrapper)) {
                        lifecycle = null;
                        break;
                    }
                    context2 = ((ContextWrapper) context2).getBaseContext();
                }
                if (lifecycle == null) {
                    lifecycle = f.f23739b;
                }
            } else {
                yVar = yVar5;
            }
            androidx.lifecycle.k kVar = lifecycle;
            i3.h bVar6 = this.f23779q;
            if (bVar6 == null && (bVar6 = this.f23782t) == null) {
                j3.b bVar7 = this.f23767d;
                if (bVar7 instanceof j3.c) {
                    ImageView imageViewF = ((j3.c) bVar7).f();
                    if (x.e(imageViewF)) {
                        ImageView.ScaleType scaleType = imageViewF.getScaleType();
                        obj = obj3;
                        if (scaleType == ImageView.ScaleType.CENTER || scaleType == ImageView.ScaleType.MATRIX) {
                            eVar = new i3.d(i3.g.f24197c);
                        }
                        bVar6 = eVar;
                    } else {
                        obj = obj3;
                    }
                    eVar = new i3.e(imageViewF);
                    bVar6 = eVar;
                } else {
                    obj = obj3;
                    bVar6 = new i3.b(context);
                }
            } else {
                obj = obj3;
            }
            i3.h hVar = bVar6;
            i3.f fVar = this.f23780r;
            if (fVar == null && (fVar = this.u) == null) {
                i3.h hVar2 = this.f23779q;
                i3.k kVar2 = hVar2 instanceof i3.k ? (i3.k) hVar2 : null;
                if (kVar2 == null || (viewF = kVar2.getView()) == null) {
                    j3.b bVar8 = this.f23767d;
                    j3.c cVar2 = bVar8 instanceof j3.c ? (j3.c) bVar8 : null;
                    viewF = cVar2 != null ? cVar2.f() : null;
                }
                boolean z10 = viewF instanceof ImageView;
                i3.f fVar2 = i3.f.f24195b;
                if (z10) {
                    Bitmap.Config[] configArr2 = m3.j.f28036a;
                    ImageView.ScaleType scaleType2 = ((ImageView) viewF).getScaleType();
                    int i15 = scaleType2 == null ? -1 : m3.j.a.f28039a[scaleType2.ordinal()];
                    if (i15 == 1 || i15 == 2 || i15 == 3 || i15 == 4) {
                        fVar = fVar2;
                    } else {
                        fVar = i3.f.f24194a;
                    }
                } else {
                    fVar = fVar2;
                }
            }
            i3.f fVar3 = fVar;
            m.a aVar3 = this.f23776n;
            m mVar = aVar3 != null ? new m(m3.b.b(aVar3.f23802a)) : null;
            if (mVar == null) {
                mVar = m.f23800b;
            }
            return new g(context, obj, bVar, bVar2, config, cVar, list, aVar2, headers, qVar2, this.j, zBooleanValue2, zBooleanValue, this.f23775m, i11, i13, i14, yVar2, yVar3, yVar4, yVar, kVar, hVar, fVar3, mVar, this.f23777o, this.f23778p, new c(this.f23779q, this.f23780r, this.f23770g, this.f23773k, this.f23774l, this.f23783v, this.f23784w), this.f23765b);
        }

        public final void b(boolean z10) {
            int i10 = z10 ? 100 : 0;
            this.f23770g = i10 > 0 ? new l3.a.C0267a(i10, 2) : l3.c.a.f27136a;
        }

        public final void c(int i10, int i11) {
            this.f23779q = new i3.d(new i3.g(new i3.a.C0245a(i10), new i3.a.C0245a(i11)));
            this.f23781s = null;
            this.f23782t = null;
            this.u = null;
        }

        public final void d(ImageView imageView) {
            this.f23767d = new j3.a(imageView);
            this.f23781s = null;
            this.f23782t = null;
            this.u = null;
        }
    }

    public interface b {
        void a();

        void onSuccess();
    }

    public g(Context context, Object obj, j3.b bVar, b bVar2, Bitmap.Config config, i3.c cVar, List list, l3.c.a aVar, Headers headers, q qVar, boolean z10, boolean z11, boolean z12, boolean z13, int i10, int i11, int i12, y yVar, y yVar2, y yVar3, y yVar4, androidx.lifecycle.k kVar, i3.h hVar, i3.f fVar, m mVar, Integer num, Integer num2, c cVar2, h3.b bVar3) {
        this.f23740a = context;
        this.f23741b = obj;
        this.f23742c = bVar;
        this.f23743d = bVar2;
        this.f23744e = config;
        this.f23745f = cVar;
        this.f23746g = list;
        this.f23747h = aVar;
        this.f23748i = headers;
        this.j = qVar;
        this.f23749k = z10;
        this.f23750l = z11;
        this.f23751m = z12;
        this.f23752n = z13;
        this.A = i10;
        this.B = i11;
        this.C = i12;
        this.f23753o = yVar;
        this.f23754p = yVar2;
        this.f23755q = yVar3;
        this.f23756r = yVar4;
        this.f23757s = kVar;
        this.f23758t = hVar;
        this.u = fVar;
        this.f23759v = mVar;
        this.f23760w = num;
        this.f23761x = num2;
        this.f23762y = cVar2;
        this.f23763z = bVar3;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        return kotlin.jvm.internal.l.a(this.f23740a, gVar.f23740a) && kotlin.jvm.internal.l.a(this.f23741b, gVar.f23741b) && kotlin.jvm.internal.l.a(this.f23742c, gVar.f23742c) && kotlin.jvm.internal.l.a(this.f23743d, gVar.f23743d) && this.f23744e == gVar.f23744e && this.f23745f == gVar.f23745f && kotlin.jvm.internal.l.a(this.f23746g, gVar.f23746g) && kotlin.jvm.internal.l.a(this.f23747h, gVar.f23747h) && kotlin.jvm.internal.l.a(this.f23748i, gVar.f23748i) && kotlin.jvm.internal.l.a(this.j, gVar.j) && this.f23749k == gVar.f23749k && this.f23750l == gVar.f23750l && this.f23751m == gVar.f23751m && this.f23752n == gVar.f23752n && this.A == gVar.A && this.B == gVar.B && this.C == gVar.C && kotlin.jvm.internal.l.a(this.f23753o, gVar.f23753o) && kotlin.jvm.internal.l.a(this.f23754p, gVar.f23754p) && kotlin.jvm.internal.l.a(this.f23755q, gVar.f23755q) && kotlin.jvm.internal.l.a(this.f23756r, gVar.f23756r) && kotlin.jvm.internal.l.a(this.f23760w, gVar.f23760w) && kotlin.jvm.internal.l.a(this.f23761x, gVar.f23761x) && kotlin.jvm.internal.l.a(this.f23757s, gVar.f23757s) && kotlin.jvm.internal.l.a(this.f23758t, gVar.f23758t) && this.u == gVar.u && kotlin.jvm.internal.l.a(this.f23759v, gVar.f23759v) && kotlin.jvm.internal.l.a(this.f23762y, gVar.f23762y) && kotlin.jvm.internal.l.a(this.f23763z, gVar.f23763z);
    }

    public final int hashCode() {
        int iHashCode = (this.f23741b.hashCode() + (this.f23740a.hashCode() * 31)) * 31;
        j3.b bVar = this.f23742c;
        int iHashCode2 = (iHashCode + (bVar != null ? bVar.hashCode() : 0)) * 31;
        b bVar2 = this.f23743d;
        int iHashCode3 = (this.f23759v.f23801a.hashCode() + ((this.u.hashCode() + ((this.f23758t.hashCode() + ((this.f23757s.hashCode() + ((this.f23756r.hashCode() + ((this.f23755q.hashCode() + ((this.f23754p.hashCode() + ((this.f23753o.hashCode() + ((t1.d.a(this.C) + ((t1.d.a(this.B) + ((t1.d.a(this.A) + ((((((((((this.j.f23814a.hashCode() + ((this.f23748i.hashCode() + ((this.f23747h.hashCode() + ((this.f23746g.hashCode() + ((this.f23745f.hashCode() + ((this.f23744e.hashCode() + ((iHashCode2 + (bVar2 != null ? bVar2.hashCode() : 0)) * 29791)) * 961)) * 29791)) * 31)) * 31)) * 31)) * 31) + (this.f23749k ? 1231 : 1237)) * 31) + (this.f23750l ? 1231 : 1237)) * 31) + (this.f23751m ? 1231 : 1237)) * 31) + (this.f23752n ? 1231 : 1237)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 31)) * 961;
        Integer num = this.f23760w;
        int iHashCode4 = (iHashCode3 + (num != null ? num.hashCode() : 0)) * 961;
        Integer num2 = this.f23761x;
        return this.f23763z.hashCode() + ((this.f23762y.hashCode() + ((iHashCode4 + (num2 != null ? num2.hashCode() : 0)) * 923521)) * 31);
    }
}
