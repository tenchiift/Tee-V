package y2;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import cc.l;
import cc.n;
import cc.r;
import coil.memory.MemoryCache;
import dc.s;
import java.io.File;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.concurrent.CancellationException;
import java.util.concurrent.atomic.AtomicBoolean;
import m3.o;
import okhttp3.HttpUrl;
import pc.p;
import zc.a2;
import zc.c0;
import zc.d0;
import zc.j1;
import zc.k0;
import zc.r0;
import zc.y;

/* JADX INFO: loaded from: classes.dex */
public final class f implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f37013a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h3.b f37014b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final n f37015c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final n f37016d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f37017e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final o f37018f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ed.e f37019g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final h3.o f37020h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b f37021i;
    public final ArrayList j;

    @ic.e(c = "coil.RealImageLoader$enqueue$job$1", f = "RealImageLoader.kt", l = {113}, m = "invokeSuspend")
    public static final class a extends ic.i implements p<c0, gc.d<? super h3.h>, Object> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f37022a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ f f37023b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ h3.g f37024c;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(gc.d dVar, h3.g gVar, f fVar) {
            super(2, dVar);
            this.f37023b = fVar;
            this.f37024c = gVar;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            return new a(dVar, this.f37024c, this.f37023b);
        }

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return ((a) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.f37022a;
            if (i10 == 0) {
                l.a(obj);
                this.f37022a = 1;
                obj = f.e(this.f37023b, this.f37024c, 0, this);
                hc.a aVar = hc.a.f23978a;
                if (obj == aVar) {
                    return aVar;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
            }
            return obj;
        }
    }

    public f(Context context, h3.b bVar, n nVar, n nVar2, cc.e eVar, b bVar2, o oVar) {
        this.f37013a = context;
        this.f37014b = bVar;
        this.f37015c = nVar;
        this.f37016d = nVar2;
        this.f37017e = eVar;
        this.f37018f = oVar;
        a2 a2Var = new a2();
        gd.c cVar = r0.f37554a;
        this.f37019g = d0.a(gc.f.a.a(a2Var, ed.r.f22573a.T()).plus(new k(this)));
        m3.r rVar = new m3.r(this);
        h3.o oVar2 = new h3.o(this, rVar);
        this.f37020h = oVar2;
        b.a aVar = new b.a(bVar2);
        aVar.b(new f3.c(), HttpUrl.class);
        aVar.b(new f3.g(), String.class);
        aVar.b(new f3.b(), Uri.class);
        aVar.b(new f3.f(), Uri.class);
        aVar.b(new f3.e(), Integer.class);
        aVar.b(new f3.a(), byte[].class);
        cc.j jVar = new cc.j(new e3.c(), Uri.class);
        ArrayList arrayList = aVar.f37002c;
        arrayList.add(jVar);
        arrayList.add(new cc.j(new e3.a(oVar.f28047a), File.class));
        aVar.a(new c3.j.a(eVar, nVar2, oVar.f28049c), Uri.class);
        aVar.a(new c3.i.a(), File.class);
        aVar.a(new c3.a.C0050a(), Uri.class);
        aVar.a(new c3.d.a(), Uri.class);
        aVar.a(new c3.l.a(), Uri.class);
        aVar.a(new c3.e.a(), Drawable.class);
        aVar.a(new c3.b.a(), Bitmap.class);
        aVar.a(new c3.c.a(), ByteBuffer.class);
        aVar.f37004e.add(new z2.b.C0403b(oVar.f28050d, oVar.f28051e));
        b bVarC = aVar.c();
        this.f37021i = bVarC;
        this.j = s.m0(bVarC.f36995a, new d3.a(this, rVar, oVar2));
        new AtomicBoolean(false);
    }

    /* JADX WARN: Code duplicated, block: B:43:0x00df A[Catch: all -> 0x00dc, PHI: r1 r2 r3 r4
      0x00df: PHI (r1v18 y2.f) = (r1v3 y2.f), (r1v19 y2.f), (r1v20 y2.f) binds: [B:28:0x0077, B:37:0x00c7, B:39:0x00d9] A[DONT_GENERATE, DONT_INLINE]
      0x00df: PHI (r2v14 h3.n) = (r2v5 h3.n), (r2v25 h3.n), (r2v26 h3.n) binds: [B:28:0x0077, B:37:0x00c7, B:39:0x00d9] A[DONT_GENERATE, DONT_INLINE]
      0x00df: PHI (r3v12 h3.g) = (r3v22 h3.g), (r3v23 h3.g), (r3v24 h3.g) binds: [B:28:0x0077, B:37:0x00c7, B:39:0x00d9] A[DONT_GENERATE, DONT_INLINE]
      0x00df: PHI (r4v13 y2.c) = (r4v3 y2.c), (r4v16 y2.c), (r4v17 y2.c) binds: [B:28:0x0077, B:37:0x00c7, B:39:0x00d9] A[DONT_GENERATE, DONT_INLINE], TryCatch #5 {all -> 0x00dc, blocks: (B:43:0x00df, B:45:0x00e5, B:46:0x00e8, B:48:0x00fa, B:49:0x00fd, B:34:0x00be, B:36:0x00c4, B:38:0x00c9, B:86:0x01a8, B:87:0x01af), top: B:106:0x00be }] */
    /* JADX WARN: Code duplicated, block: B:45:0x00e5 A[Catch: all -> 0x00dc, TryCatch #5 {all -> 0x00dc, blocks: (B:43:0x00df, B:45:0x00e5, B:46:0x00e8, B:48:0x00fa, B:49:0x00fd, B:34:0x00be, B:36:0x00c4, B:38:0x00c9, B:86:0x01a8, B:87:0x01af), top: B:106:0x00be }] */
    /* JADX WARN: Code duplicated, block: B:48:0x00fa A[Catch: all -> 0x00dc, TryCatch #5 {all -> 0x00dc, blocks: (B:43:0x00df, B:45:0x00e5, B:46:0x00e8, B:48:0x00fa, B:49:0x00fd, B:34:0x00be, B:36:0x00c4, B:38:0x00c9, B:86:0x01a8, B:87:0x01af), top: B:106:0x00be }] */
    /* JADX WARN: Code duplicated, block: B:52:0x0115  */
    /* JADX WARN: Code duplicated, block: B:58:0x0142  */
    /* JADX WARN: Code duplicated, block: B:61:0x014a A[Catch: all -> 0x0183, TryCatch #1 {all -> 0x0183, blocks: (B:59:0x0144, B:61:0x014a, B:64:0x015c, B:69:0x0174, B:71:0x017b, B:65:0x0160, B:68:0x016e, B:75:0x0185, B:77:0x0189, B:80:0x0198, B:81:0x019d), top: B:100:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:63:0x015a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:64:0x015c A[Catch: all -> 0x0183, TryCatch #1 {all -> 0x0183, blocks: (B:59:0x0144, B:61:0x014a, B:64:0x015c, B:69:0x0174, B:71:0x017b, B:65:0x0160, B:68:0x016e, B:75:0x0185, B:77:0x0189, B:80:0x0198, B:81:0x019d), top: B:100:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:65:0x0160 A[Catch: all -> 0x0183, TryCatch #1 {all -> 0x0183, blocks: (B:59:0x0144, B:61:0x014a, B:64:0x015c, B:69:0x0174, B:71:0x017b, B:65:0x0160, B:68:0x016e, B:75:0x0185, B:77:0x0189, B:80:0x0198, B:81:0x019d), top: B:100:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:67:0x016d  */
    /* JADX WARN: Code duplicated, block: B:68:0x016e A[Catch: all -> 0x0183, TryCatch #1 {all -> 0x0183, blocks: (B:59:0x0144, B:61:0x014a, B:64:0x015c, B:69:0x0174, B:71:0x017b, B:65:0x0160, B:68:0x016e, B:75:0x0185, B:77:0x0189, B:80:0x0198, B:81:0x019d), top: B:100:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:71:0x017b A[Catch: all -> 0x0183, TryCatch #1 {all -> 0x0183, blocks: (B:59:0x0144, B:61:0x014a, B:64:0x015c, B:69:0x0174, B:71:0x017b, B:65:0x0160, B:68:0x016e, B:75:0x0185, B:77:0x0189, B:80:0x0198, B:81:0x019d), top: B:100:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:75:0x0185 A[Catch: all -> 0x0183, TryCatch #1 {all -> 0x0183, blocks: (B:59:0x0144, B:61:0x014a, B:64:0x015c, B:69:0x0174, B:71:0x017b, B:65:0x0160, B:68:0x016e, B:75:0x0185, B:77:0x0189, B:80:0x0198, B:81:0x019d), top: B:100:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:77:0x0189 A[Catch: all -> 0x0183, TRY_LEAVE, TryCatch #1 {all -> 0x0183, blocks: (B:59:0x0144, B:61:0x014a, B:64:0x015c, B:69:0x0174, B:71:0x017b, B:65:0x0160, B:68:0x016e, B:75:0x0185, B:77:0x0189, B:80:0x0198, B:81:0x019d), top: B:100:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:80:0x0198 A[Catch: all -> 0x0183, TRY_ENTER, TryCatch #1 {all -> 0x0183, blocks: (B:59:0x0144, B:61:0x014a, B:64:0x015c, B:69:0x0174, B:71:0x017b, B:65:0x0160, B:68:0x016e, B:75:0x0185, B:77:0x0189, B:80:0x0198, B:81:0x019d), top: B:100:0x0144 }] */
    /* JADX WARN: Code duplicated, block: B:8:0x001a  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v15 */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v9, types: [java.lang.Object, y2.f] */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v27 */
    /* JADX WARN: Type inference failed for: r2v4 */
    /* JADX WARN: Type inference failed for: r2v6 */
    /* JADX WARN: Type inference failed for: r2v7, types: [h3.n] */
    /* JADX WARN: Type inference failed for: r2v9 */
    /* JADX WARN: Type inference failed for: r3v26 */
    /* JADX WARN: Type inference failed for: r3v27 */
    /* JADX WARN: Type inference failed for: r3v28 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v5, types: [h3.g] */
    /* JADX WARN: Type inference failed for: r3v9 */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v12 */
    /* JADX WARN: Type inference failed for: r4v20 */
    /* JADX WARN: Type inference failed for: r4v5 */
    /* JADX WARN: Type inference failed for: r4v8, types: [java.lang.Object, y2.c] */
    public static final Object e(f fVar, h3.g gVar, int i10, ic.c cVar) {
        i iVar;
        ?? r10;
        ?? r11;
        ?? r12;
        h3.n nVar;
        c cVar2;
        f fVar2;
        ?? r13;
        Bitmap bitmap;
        c cVar3;
        h3.g gVar2;
        h3.n nVar2;
        f fVar3;
        f fVar4;
        h3.n nVar3;
        h3.g gVar3;
        c cVar4;
        h3.h hVar;
        h3.p pVar;
        j3.b bVar;
        h3.g gVar4;
        Drawable drawable;
        l3.c cVarA;
        h3.g.b bVar2;
        c cVar5;
        h3.g gVar5;
        Drawable drawableB;
        j3.b bVar3;
        Object objA;
        h3.n sVar;
        h3.g gVarA;
        c.a aVar;
        f fVar5 = fVar;
        if (cVar instanceof i) {
            iVar = (i) cVar;
            int i11 = iVar.f37042h;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                iVar.f37042h = i11 - Integer.MIN_VALUE;
            } else {
                iVar = new i(fVar5, cVar);
            }
        } else {
            iVar = new i(fVar5, cVar);
        }
        i iVar2 = iVar;
        Object objD = iVar2.f37040f;
        int i12 = iVar2.f37042h;
        hc.a aVar2 = hc.a.f23978a;
        if (i12 != 0) {
            try {
                if (i12 == 1) {
                    c cVar6 = iVar2.f37038d;
                    h3.g gVar6 = iVar2.f37037c;
                    h3.n nVar4 = iVar2.f37036b;
                    f fVar6 = iVar2.f37035a;
                    l.a(objD);
                    nVar = nVar4;
                    cVar2 = cVar6;
                    fVar2 = fVar6;
                    gVar5 = gVar6;
                    fVar2 = fVar5;
                    nVar = sVar;
                    gVar5 = gVarA;
                    cVar2 = aVar;
                    fVar2 = fVar5;
                    nVar = sVar;
                    gVar5 = gVarA;
                    cVar2 = aVar;
                    fVar2 = fVar5;
                    nVar = sVar;
                    gVar5 = gVarA;
                    cVar2 = aVar;
                    if (fVar2.d() != null) {
                        gVar5.getClass();
                    }
                    gVar5.getClass();
                    Integer num = gVar5.f23760w;
                    gVar5.f23763z.getClass();
                    drawableB = m3.h.b(gVar5, num);
                    bVar3 = gVar5.f23742c;
                    if (bVar3 != null) {
                        bVar3.e(drawableB);
                    }
                    cVar2.getClass();
                    i3.h hVar2 = gVar5.f23758t;
                    iVar2.f37035a = fVar2;
                    iVar2.f37036b = nVar;
                    iVar2.f37037c = gVar5;
                    iVar2.f37038d = cVar2;
                    iVar2.f37039e = null;
                    iVar2.f37042h = 2;
                    objA = hVar2.a(iVar2);
                    if (objA != aVar2) {
                        fVar3 = fVar2;
                        gVar2 = gVar5;
                        cVar3 = cVar2;
                        bitmap = null;
                        nVar2 = nVar;
                        objD = objA;
                        cVar3.getClass();
                        y yVar = gVar2.f23753o;
                        j jVar = new j(gVar2, fVar3, (i3.g) objD, cVar3, bitmap, null);
                        cVar5 = cVar3;
                        iVar2.f37035a = fVar3;
                        iVar2.f37036b = nVar2;
                        iVar2.f37037c = gVar2;
                        iVar2.f37038d = cVar5;
                        iVar2.f37039e = null;
                        iVar2.f37042h = 3;
                        objD = zc.f.d(yVar, jVar, iVar2);
                        if (objD != aVar2) {
                            cVar4 = cVar5;
                            gVar3 = gVar2;
                            nVar3 = nVar2;
                            fVar4 = fVar3;
                            hVar = (h3.h) objD;
                            if (hVar instanceof h3.p) {
                                pVar = (h3.p) hVar;
                                bVar = gVar3.f23742c;
                                fVar4.getClass();
                                gVar4 = pVar.f23807b;
                                drawable = pVar.f23806a;
                                if (bVar instanceof j3.a) {
                                    cVarA = gVar4.f23747h.a((j3.a) bVar, pVar);
                                    if (cVarA instanceof l3.b) {
                                        bVar.d(drawable);
                                    } else {
                                        cVar4.getClass();
                                        cVarA.a();
                                    }
                                } else if (bVar != null) {
                                    bVar.d(drawable);
                                }
                                cVar4.onSuccess();
                                bVar2 = gVar4.f23743d;
                                if (bVar2 != null) {
                                    bVar2.onSuccess();
                                }
                            } else {
                                if (!(hVar instanceof h3.e)) {
                                    throw new cc.h();
                                }
                                j3.b bVar4 = gVar3.f23742c;
                                fVar4.getClass();
                                f((h3.e) hVar, bVar4, cVar4);
                            }
                            nVar3.a();
                            return hVar;
                        }
                    }
                    return aVar2;
                }
                if (i12 == 2) {
                    Bitmap bitmap2 = iVar2.f37039e;
                    c cVar7 = iVar2.f37038d;
                    h3.g gVar7 = iVar2.f37037c;
                    h3.n nVar5 = iVar2.f37036b;
                    f fVar7 = iVar2.f37035a;
                    try {
                        l.a(objD);
                        bitmap = bitmap2;
                        cVar3 = cVar7;
                        gVar2 = gVar7;
                        nVar2 = nVar5;
                        fVar3 = fVar7;
                        try {
                            cVar3.getClass();
                            y yVar2 = gVar2.f23753o;
                            j jVar2 = new j(gVar2, fVar3, (i3.g) objD, cVar3, bitmap, null);
                            cVar5 = cVar3;
                            try {
                                iVar2.f37035a = fVar3;
                                iVar2.f37036b = nVar2;
                                iVar2.f37037c = gVar2;
                                iVar2.f37038d = cVar5;
                                iVar2.f37039e = null;
                                iVar2.f37042h = 3;
                                objD = zc.f.d(yVar2, jVar2, iVar2);
                                if (objD != aVar2) {
                                    cVar4 = cVar5;
                                    gVar3 = gVar2;
                                    nVar3 = nVar2;
                                    fVar4 = fVar3;
                                    hVar = (h3.h) objD;
                                    if (hVar instanceof h3.p) {
                                        pVar = (h3.p) hVar;
                                        bVar = gVar3.f23742c;
                                        fVar4.getClass();
                                        gVar4 = pVar.f23807b;
                                        drawable = pVar.f23806a;
                                        if (bVar instanceof j3.a) {
                                            cVarA = gVar4.f23747h.a((j3.a) bVar, pVar);
                                            if (cVarA instanceof l3.b) {
                                                bVar.d(drawable);
                                            } else {
                                                cVar4.getClass();
                                                cVarA.a();
                                            }
                                        } else if (bVar != null) {
                                            bVar.d(drawable);
                                        }
                                        cVar4.onSuccess();
                                        bVar2 = gVar4.f23743d;
                                        if (bVar2 != null) {
                                            bVar2.onSuccess();
                                        }
                                    } else {
                                        if (!(hVar instanceof h3.e)) {
                                            throw new cc.h();
                                        }
                                        j3.b bVar5 = gVar3.f23742c;
                                        fVar4.getClass();
                                        f((h3.e) hVar, bVar5, cVar4);
                                    }
                                    nVar3.a();
                                    return hVar;
                                }
                                return aVar2;
                            } catch (Throwable th2) {
                                th = th2;
                                r10 = nVar2;
                                r12 = fVar3;
                                r11 = cVar5;
                                r13 = gVar2;
                            }
                        } catch (Throwable th3) {
                            th = th3;
                            cVar5 = cVar3;
                        }
                    } catch (Throwable th4) {
                        th = th4;
                        r11 = cVar7;
                        r13 = gVar7;
                        r10 = nVar5;
                        r12 = fVar7;
                    }
                } else {
                    if (i12 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    c cVar8 = iVar2.f37038d;
                    h3.g gVar8 = iVar2.f37037c;
                    h3.n nVar6 = iVar2.f37036b;
                    f fVar8 = iVar2.f37035a;
                    l.a(objD);
                    fVar4 = fVar8;
                    cVar4 = cVar8;
                    gVar3 = gVar8;
                    nVar3 = nVar6;
                    try {
                        hVar = (h3.h) objD;
                        if (hVar instanceof h3.p) {
                            pVar = (h3.p) hVar;
                            bVar = gVar3.f23742c;
                            fVar4.getClass();
                            gVar4 = pVar.f23807b;
                            drawable = pVar.f23806a;
                            if (bVar instanceof j3.a) {
                                cVarA = gVar4.f23747h.a((j3.a) bVar, pVar);
                                if (cVarA instanceof l3.b) {
                                    bVar.d(drawable);
                                } else {
                                    cVar4.getClass();
                                    cVarA.a();
                                }
                            } else if (bVar != null) {
                                bVar.d(drawable);
                            }
                            cVar4.onSuccess();
                            bVar2 = gVar4.f23743d;
                            if (bVar2 != null) {
                                bVar2.onSuccess();
                            }
                        } else {
                            if (!(hVar instanceof h3.e)) {
                                throw new cc.h();
                            }
                            j3.b bVar6 = gVar3.f23742c;
                            fVar4.getClass();
                            f((h3.e) hVar, bVar6, cVar4);
                        }
                        nVar3.a();
                        return hVar;
                    } catch (Throwable th5) {
                        th = th5;
                        r10 = nVar3;
                        r11 = cVar4;
                        r12 = fVar4;
                        r13 = gVar3;
                    }
                }
            } catch (Throwable th6) {
                th = th6;
                r10 = gVar;
                r11 = fVar5;
                r12 = -2147483648;
                r13 = i12;
            }
        } else {
            l.a(objD);
            h3.o oVar = fVar5.f37020h;
            j1 j1VarJ = a1.h.j(iVar2.getContext());
            oVar.getClass();
            androidx.lifecycle.k kVar = gVar.f23757s;
            j3.b bVar7 = gVar.f23742c;
            sVar = bVar7 instanceof j3.c ? new h3.s(oVar.f23803a, gVar, (j3.c) bVar7, kVar, j1VarJ) : new h3.a(kVar, j1VarJ);
            sVar.g();
            h3.g.a aVar3 = new h3.g.a(gVar, gVar.f23740a);
            aVar3.f23765b = fVar5.f37014b;
            aVar3.u = null;
            gVarA = aVar3.a();
            aVar = c.f37005a;
            try {
                if (gVarA.f23741b == h3.i.f23785a) {
                    throw new h3.j("The request's data is null.");
                }
                sVar.start();
                if (i10 == 0) {
                    androidx.lifecycle.k kVar2 = gVarA.f23757s;
                    iVar2.f37035a = fVar5;
                    iVar2.f37036b = sVar;
                    iVar2.f37037c = gVarA;
                    iVar2.f37038d = aVar;
                    iVar2.f37042h = 1;
                    if (m3.g.a(kVar2, iVar2) == aVar2) {
                        fVar2 = fVar5;
                        nVar = sVar;
                        gVar5 = gVarA;
                        cVar2 = aVar;
                        fVar2 = fVar5;
                        nVar = sVar;
                        gVar5 = gVarA;
                        cVar2 = aVar;
                    } else {
                        fVar2 = fVar5;
                        nVar = sVar;
                        gVar5 = gVarA;
                        cVar2 = aVar;
                        fVar2 = fVar5;
                        nVar = sVar;
                        gVar5 = gVarA;
                        cVar2 = aVar;
                        fVar2 = fVar5;
                        nVar = sVar;
                        gVar5 = gVarA;
                        cVar2 = aVar;
                        if (fVar2.d() != null) {
                            gVar5.getClass();
                        }
                        gVar5.getClass();
                        Integer num2 = gVar5.f23760w;
                        gVar5.f23763z.getClass();
                        drawableB = m3.h.b(gVar5, num2);
                        bVar3 = gVar5.f23742c;
                        if (bVar3 != null) {
                            bVar3.e(drawableB);
                        }
                        cVar2.getClass();
                        i3.h hVar3 = gVar5.f23758t;
                        iVar2.f37035a = fVar2;
                        iVar2.f37036b = nVar;
                        iVar2.f37037c = gVar5;
                        iVar2.f37038d = cVar2;
                        iVar2.f37039e = null;
                        iVar2.f37042h = 2;
                        objA = hVar3.a(iVar2);
                        if (objA != aVar2) {
                            fVar3 = fVar2;
                            gVar2 = gVar5;
                            cVar3 = cVar2;
                            bitmap = null;
                            nVar2 = nVar;
                            objD = objA;
                            cVar3.getClass();
                            y yVar3 = gVar2.f23753o;
                            j jVar3 = new j(gVar2, fVar3, (i3.g) objD, cVar3, bitmap, null);
                            cVar5 = cVar3;
                            iVar2.f37035a = fVar3;
                            iVar2.f37036b = nVar2;
                            iVar2.f37037c = gVar2;
                            iVar2.f37038d = cVar5;
                            iVar2.f37039e = null;
                            iVar2.f37042h = 3;
                            objD = zc.f.d(yVar3, jVar3, iVar2);
                            if (objD != aVar2) {
                                cVar4 = cVar5;
                                gVar3 = gVar2;
                                nVar3 = nVar2;
                                fVar4 = fVar3;
                                hVar = (h3.h) objD;
                                if (hVar instanceof h3.p) {
                                    pVar = (h3.p) hVar;
                                    bVar = gVar3.f23742c;
                                    fVar4.getClass();
                                    gVar4 = pVar.f23807b;
                                    drawable = pVar.f23806a;
                                    if (bVar instanceof j3.a) {
                                        cVarA = gVar4.f23747h.a((j3.a) bVar, pVar);
                                        if (cVarA instanceof l3.b) {
                                            bVar.d(drawable);
                                        } else {
                                            cVar4.getClass();
                                            cVarA.a();
                                        }
                                    } else if (bVar != null) {
                                        bVar.d(drawable);
                                    }
                                    cVar4.onSuccess();
                                    bVar2 = gVar4.f23743d;
                                    if (bVar2 != null) {
                                        bVar2.onSuccess();
                                    }
                                } else {
                                    if (!(hVar instanceof h3.e)) {
                                        throw new cc.h();
                                    }
                                    j3.b bVar8 = gVar3.f23742c;
                                    fVar4.getClass();
                                    f((h3.e) hVar, bVar8, cVar4);
                                }
                                nVar3.a();
                                return hVar;
                            }
                        }
                    }
                } else {
                    fVar2 = fVar5;
                    nVar = sVar;
                    gVar5 = gVarA;
                    cVar2 = aVar;
                    fVar2 = fVar5;
                    nVar = sVar;
                    gVar5 = gVarA;
                    cVar2 = aVar;
                    fVar2 = fVar5;
                    nVar = sVar;
                    gVar5 = gVarA;
                    cVar2 = aVar;
                    if (fVar2.d() != null) {
                        gVar5.getClass();
                    }
                    gVar5.getClass();
                    Integer num3 = gVar5.f23760w;
                    gVar5.f23763z.getClass();
                    drawableB = m3.h.b(gVar5, num3);
                    bVar3 = gVar5.f23742c;
                    if (bVar3 != null) {
                        bVar3.e(drawableB);
                    }
                    cVar2.getClass();
                    i3.h hVar4 = gVar5.f23758t;
                    iVar2.f37035a = fVar2;
                    iVar2.f37036b = nVar;
                    iVar2.f37037c = gVar5;
                    iVar2.f37038d = cVar2;
                    iVar2.f37039e = null;
                    iVar2.f37042h = 2;
                    objA = hVar4.a(iVar2);
                    if (objA != aVar2) {
                        fVar3 = fVar2;
                        gVar2 = gVar5;
                        cVar3 = cVar2;
                        bitmap = null;
                        nVar2 = nVar;
                        objD = objA;
                        cVar3.getClass();
                        y yVar4 = gVar2.f23753o;
                        j jVar4 = new j(gVar2, fVar3, (i3.g) objD, cVar3, bitmap, null);
                        cVar5 = cVar3;
                        iVar2.f37035a = fVar3;
                        iVar2.f37036b = nVar2;
                        iVar2.f37037c = gVar2;
                        iVar2.f37038d = cVar5;
                        iVar2.f37039e = null;
                        iVar2.f37042h = 3;
                        objD = zc.f.d(yVar4, jVar4, iVar2);
                        if (objD != aVar2) {
                            cVar4 = cVar5;
                            gVar3 = gVar2;
                            nVar3 = nVar2;
                            fVar4 = fVar3;
                            hVar = (h3.h) objD;
                            if (hVar instanceof h3.p) {
                                pVar = (h3.p) hVar;
                                bVar = gVar3.f23742c;
                                fVar4.getClass();
                                gVar4 = pVar.f23807b;
                                drawable = pVar.f23806a;
                                if (bVar instanceof j3.a) {
                                    cVarA = gVar4.f23747h.a((j3.a) bVar, pVar);
                                    if (cVarA instanceof l3.b) {
                                        bVar.d(drawable);
                                    } else {
                                        cVar4.getClass();
                                        cVarA.a();
                                    }
                                } else if (bVar != null) {
                                    bVar.d(drawable);
                                }
                                cVar4.onSuccess();
                                bVar2 = gVar4.f23743d;
                                if (bVar2 != null) {
                                    bVar2.onSuccess();
                                }
                            } else {
                                if (!(hVar instanceof h3.e)) {
                                    throw new cc.h();
                                }
                                j3.b bVar9 = gVar3.f23742c;
                                fVar4.getClass();
                                f((h3.e) hVar, bVar9, cVar4);
                            }
                            nVar3.a();
                            return hVar;
                        }
                    }
                }
                return aVar2;
            } catch (Throwable th7) {
                th = th7;
                r12 = fVar5;
                r10 = sVar;
                r13 = gVarA;
                r11 = aVar;
            }
        }
        try {
            if (th instanceof CancellationException) {
                r12.getClass();
                r11.getClass();
                h3.g.b bVar10 = r13.f23743d;
                throw th;
            }
            r12.f37020h.getClass();
            h3.e eVarA = h3.o.a(r13, th);
            f(eVarA, r13.f23742c, r11);
            r10.a();
            return eVarA;
        } catch (Throwable th8) {
            r10.a();
            throw th8;
        }
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0018  */
    public static void f(h3.e eVar, j3.b bVar, c cVar) {
        h3.g gVar = eVar.f23737b;
        Drawable drawable = eVar.f23736a;
        if (bVar instanceof j3.a) {
            l3.c cVarA = gVar.f23747h.a((j3.a) bVar, eVar);
            if (cVarA instanceof l3.b) {
                bVar.h(drawable);
            } else {
                cVar.getClass();
                cVarA.a();
            }
        } else if (bVar != null) {
            bVar.h(drawable);
        }
        cVar.a();
        h3.g.b bVar2 = gVar.f23743d;
        if (bVar2 != null) {
            bVar2.a();
        }
    }

    @Override // y2.d
    public final h3.d a(h3.g gVar) {
        k0 k0VarA = zc.f.a(this.f37019g, null, new a(null, gVar, this), 3);
        j3.b bVar = gVar.f23742c;
        return bVar instanceof j3.c ? m3.j.c(((j3.c) bVar).f()).b(k0VarA) : new h3.k();
    }

    @Override // y2.d
    public final a3.a b() {
        return (a3.a) this.f37016d.getValue();
    }

    @Override // y2.d
    public final Object c(h3.g gVar, ic.i iVar) {
        if (gVar.f23742c instanceof j3.c) {
            return d0.d(new g(null, gVar, this), iVar);
        }
        gd.c cVar = r0.f37554a;
        return zc.f.d(ed.r.f22573a.T(), new h(null, gVar, this), iVar);
    }

    @Override // y2.d
    public final MemoryCache d() {
        return (MemoryCache) this.f37015c.getValue();
    }
}
