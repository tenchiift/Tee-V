package d3;

import cc.r;
import h3.l;
import java.util.List;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "coil.intercept.EngineInterceptor$transform$3", f = "EngineInterceptor.kt", l = {246}, m = "invokeSuspend")
public final class h extends ic.i implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public List f21361a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public l f21362b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21363c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21364d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21365e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public /* synthetic */ Object f21366f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ a f21367g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a.C0210a f21368h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f21369i;
    public final /* synthetic */ List<k3.b> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y2.c f21370k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ h3.g f21371l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public h(a aVar, a.C0210a c0210a, l lVar, List<? extends k3.b> list, y2.c cVar, h3.g gVar, gc.d<? super h> dVar) {
        super(2, dVar);
        this.f21367g = aVar;
        this.f21368h = c0210a;
        this.f21369i = lVar;
        this.j = list;
        this.f21370k = cVar;
        this.f21371l = gVar;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        h hVar = new h(this.f21367g, this.f21368h, this.f21369i, this.j, this.f21370k, this.f21371l, dVar);
        hVar.f21366f = obj;
        return hVar;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:16:0x004d  */
    /* JADX WARN: Code duplicated, block: B:19:0x006e  */
    /* JADX WARN: Code duplicated, block: B:21:0x008d A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x008b -> B:22:0x008e). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // ic.a
    public final java.lang.Object invokeSuspend(java.lang.Object r11) {
        /*
            r10 = this;
            int r0 = r10.f21365e
            y2.c r1 = r10.f21370k
            d3.a$a r2 = r10.f21368h
            r3 = 1
            if (r0 == 0) goto L26
            if (r0 != r3) goto L1e
            int r0 = r10.f21364d
            int r4 = r10.f21363c
            h3.l r5 = r10.f21362b
            java.util.List r6 = r10.f21361a
            java.util.List r6 = (java.util.List) r6
            java.lang.Object r7 = r10.f21366f
            zc.c0 r7 = (zc.c0) r7
            cc.l.a(r11)
            goto L8e
        L1e:
            java.lang.IllegalStateException r11 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r11.<init>(r0)
            throw r11
        L26:
            cc.l.a(r11)
            java.lang.Object r11 = r10.f21366f
            zc.c0 r11 = (zc.c0) r11
            android.graphics.drawable.Drawable r0 = r2.f21305a
            boolean r4 = r0 instanceof android.graphics.drawable.BitmapDrawable
            h3.l r5 = r10.f21369i
            if (r4 == 0) goto L4d
            r4 = r0
            android.graphics.drawable.BitmapDrawable r4 = (android.graphics.drawable.BitmapDrawable) r4
            android.graphics.Bitmap r4 = r4.getBitmap()
            android.graphics.Bitmap$Config r6 = r4.getConfig()
            if (r6 != 0) goto L44
            android.graphics.Bitmap$Config r6 = android.graphics.Bitmap.Config.ARGB_8888
        L44:
            android.graphics.Bitmap$Config[] r7 = m3.j.f28036a
            boolean r6 = dc.k.u(r7, r6)
            if (r6 == 0) goto L4d
            goto L59
        L4d:
            android.graphics.Bitmap$Config r4 = r5.f23787b
            i3.g r6 = r5.f23789d
            i3.f r7 = r5.f23790e
            boolean r8 = r5.f23791f
            android.graphics.Bitmap r4 = m3.l.a(r0, r4, r6, r7, r8)
        L59:
            r1.getClass()
            java.util.List<k3.b> r0 = r10.j
            r6 = r0
            java.util.Collection r6 = (java.util.Collection) r6
            int r6 = r6.size()
            r7 = 0
            r7 = r6
            r6 = r0
            r0 = r7
            r7 = r11
            r11 = r4
            r4 = 0
        L6c:
            if (r4 >= r0) goto L99
            java.lang.Object r8 = r6.get(r4)
            k3.b r8 = (k3.b) r8
            i3.g r9 = r5.f23789d
            r10.f21366f = r7
            r9 = r6
            java.util.List r9 = (java.util.List) r9
            r10.f21361a = r9
            r10.f21362b = r5
            r10.f21363c = r4
            r10.f21364d = r0
            r10.f21365e = r3
            android.graphics.Bitmap r11 = r8.b(r11)
            hc.a r8 = hc.a.f23978a
            if (r11 != r8) goto L8e
            return r8
        L8e:
            android.graphics.Bitmap r11 = (android.graphics.Bitmap) r11
            gc.f r8 = r7.getCoroutineContext()
            a1.h.i(r8)
            int r4 = r4 + r3
            goto L6c
        L99:
            r1.getClass()
            h3.g r0 = r10.f21371l
            android.content.Context r0 = r0.f23740a
            android.content.res.Resources r0 = r0.getResources()
            android.graphics.drawable.BitmapDrawable r1 = new android.graphics.drawable.BitmapDrawable
            r1.<init>(r0, r11)
            boolean r11 = r2.f21306b
            z2.d r0 = r2.f21307c
            java.lang.String r2 = r2.f21308d
            d3.a$a r3 = new d3.a$a
            r3.<init>(r1, r11, r0, r2)
            return r3
        */
        throw new UnsupportedOperationException("Method not decompiled: d3.h.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
