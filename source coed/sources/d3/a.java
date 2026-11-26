package d3;

import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import cc.l;
import coil.memory.MemoryCache;
import h3.o;
import java.util.List;
import java.util.concurrent.CancellationException;
import m3.r;
import zc.y;

/* JADX INFO: loaded from: classes.dex */
public final class a implements i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y2.f f21301a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r f21302b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final o f21303c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final coil.memory.c f21304d;

    /* JADX INFO: renamed from: d3.a$a, reason: collision with other inner class name */
    public static final class C0210a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Drawable f21305a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f21306b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final z2.d f21307c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f21308d;

        public C0210a(Drawable drawable, boolean z10, z2.d dVar, String str) {
            this.f21305a = drawable;
            this.f21306b = z10;
            this.f21307c = dVar;
            this.f21308d = str;
        }
    }

    public a(y2.f fVar, r rVar, o oVar) {
        this.f21301a = fVar;
        this.f21302b = rVar;
        this.f21303c = oVar;
        this.f21304d = new coil.memory.c(fVar, oVar);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x005b  */
    /* JADX WARN: Code duplicated, block: B:20:0x0071 A[LOOP:0: B:16:0x0059->B:20:0x0071, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:39:0x0074 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x0067 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x00a1 -> B:26:0x00a4). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object b(d3.a r7, c3.m r8, y2.b r9, h3.g r10, java.lang.Object r11, h3.l r12, y2.c r13, ic.c r14) {
        /*
            Method dump skipped, instruction units count: 223
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: d3.a.b(d3.a, c3.m, y2.b, h3.g, java.lang.Object, h3.l, y2.c, ic.c):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:50:0x0143  */
    /* JADX WARN: Code duplicated, block: B:51:0x0146  */
    /* JADX WARN: Code duplicated, block: B:53:0x0149  */
    /* JADX WARN: Code duplicated, block: B:59:0x0174  */
    /* JADX WARN: Code duplicated, block: B:81:0x01bd  */
    /* JADX WARN: Code duplicated, block: B:8:0x0018  */
    /* JADX WARN: Code restructure failed: missing block: B:65:0x0195, code lost:
    
        r1 = r1;
        if (r1 == r10) goto L66;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v6, types: [T, y2.b] */
    /* JADX WARN: Type inference failed for: r1v8, types: [T, h3.l] */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v3, types: [int] */
    /* JADX WARN: Type inference failed for: r2v6 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public static final java.lang.Object c(d3.a r24, h3.g r25, java.lang.Object r26, h3.l r27, y2.c r28, ic.c r29) {
        /*
            Method dump skipped, instruction units count: 458
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: d3.a.c(d3.a, h3.g, java.lang.Object, h3.l, y2.c, ic.c):java.lang.Object");
    }

    /* JADX WARN: Code duplicated, block: B:8:0x001c  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // d3.i
    public final Object a(k kVar, gc.d dVar) throws Throwable {
        f fVar;
        a aVar;
        Object objA;
        k kVar2 = kVar;
        coil.memory.c cVar = this.f21304d;
        if (dVar instanceof f) {
            fVar = (f) dVar;
            int i10 = fVar.f21352e;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                fVar.f21352e = i10 - Integer.MIN_VALUE;
            } else {
                fVar = new f(this, (ic.c) dVar);
            }
        } else {
            fVar = new f(this, (ic.c) dVar);
        }
        f fVar2 = fVar;
        Object obj = fVar2.f21350c;
        int i11 = fVar2.f21352e;
        if (i11 == 0) {
            l.a(obj);
            try {
                h3.g gVar = kVar2.f21380d;
                Object obj2 = gVar.f23741b;
                i3.g gVar2 = kVar2.f21381e;
                Bitmap.Config[] configArr = m3.j.f28036a;
                y2.c cVar2 = kVar2.f21382f;
                h3.l lVarC = this.f21303c.c(gVar, gVar2);
                i3.f fVar3 = lVarC.f23790e;
                List<cc.j<f3.d<? extends Object, ? extends Object>, Class<? extends Object>>> list = this.f21301a.f37021i.f36996b;
                int size = list.size();
                for (int i12 = 0; i12 < size; i12++) {
                    cc.j<f3.d<? extends Object, ? extends Object>, Class<? extends Object>> jVar = list.get(i12);
                    f3.d dVar2 = (f3.d) jVar.f5588a;
                    if (((Class) jVar.f5589b).isAssignableFrom(obj2.getClass()) && (objA = dVar2.a(obj2, lVarC)) != null) {
                        obj2 = objA;
                    }
                }
                MemoryCache.Key keyB = cVar.b(gVar, obj2, lVarC, cVar2);
                MemoryCache.b bVarA = keyB != null ? cVar.a(gVar, keyB, gVar2, fVar3) : null;
                if (bVarA != null) {
                    return coil.memory.c.c(kVar2, gVar, keyB, bVarA);
                }
                y yVar = gVar.f23754p;
                g gVar3 = new g(this, gVar, obj2, lVarC, cVar2, keyB, kVar2, null);
                fVar2.f21348a = this;
                fVar2.f21349b = kVar2;
                fVar2.f21352e = 1;
                Object objD = zc.f.d(yVar, gVar3, fVar2);
                hc.a aVar2 = hc.a.f23978a;
                return objD == aVar2 ? aVar2 : objD;
            } catch (Throwable th2) {
                th = th2;
                aVar = this;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            k kVar3 = fVar2.f21349b;
            aVar = fVar2.f21348a;
            try {
                l.a(obj);
                return obj;
            } catch (Throwable th3) {
                th = th3;
                kVar2 = kVar3;
            }
        }
        if (th instanceof CancellationException) {
            throw th;
        }
        o oVar = aVar.f21303c;
        return o.a(kVar2.a(), th);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x006d  */
    /* JADX WARN: Code duplicated, block: B:19:0x0085  */
    /* JADX WARN: Code duplicated, block: B:25:0x009b  */
    /* JADX WARN: Code duplicated, block: B:27:0x00c5 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:28:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:32:0x00d4 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:33:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:47:0x0098 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x0095 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:28:0x00c6 -> B:29:0x00cc). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object d(y2.b r18, h3.g r19, java.lang.Object r20, h3.l r21, y2.c r22, ic.c r23) {
        /*
            Method dump skipped, instruction units count: 257
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: d3.a.d(y2.b, h3.g, java.lang.Object, h3.l, y2.c, ic.c):java.lang.Object");
    }
}
