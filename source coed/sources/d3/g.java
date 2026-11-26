package d3;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import cc.r;
import coil.memory.MemoryCache;
import h3.l;
import java.util.LinkedHashMap;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "coil.intercept.EngineInterceptor$intercept$2", f = "EngineInterceptor.kt", l = {77}, m = "invokeSuspend")
public final class g extends ic.i implements p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21353a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a f21354b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ h3.g f21355c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f21356d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l f21357e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ y2.c f21358f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final /* synthetic */ MemoryCache.Key f21359g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i.a f21360h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(a aVar, h3.g gVar, Object obj, l lVar, y2.c cVar, MemoryCache.Key key, i.a aVar2, gc.d<? super g> dVar) {
        super(2, dVar);
        this.f21354b = aVar;
        this.f21355c = gVar;
        this.f21356d = obj;
        this.f21357e = lVar;
        this.f21358f = cVar;
        this.f21359g = key;
        this.f21360h = aVar2;
    }

    @Override // ic.a
    public final gc.d<r> create(Object obj, gc.d<?> dVar) {
        return new g(this.f21354b, this.f21355c, this.f21356d, this.f21357e, this.f21358f, this.f21359g, this.f21360h, dVar);
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((c0) obj, (gc.d) obj2)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0065  */
    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object objC;
        MemoryCache memoryCacheD;
        Bitmap bitmap;
        boolean z10;
        hc.a aVar = hc.a.f23978a;
        int i10 = this.f21353a;
        if (i10 == 0) {
            cc.l.a(obj);
            a aVar2 = this.f21354b;
            h3.g gVar = this.f21355c;
            Object obj2 = this.f21356d;
            l lVar = this.f21357e;
            y2.c cVar = this.f21358f;
            this.f21353a = 1;
            objC = a.c(aVar2, gVar, obj2, lVar, cVar, this);
            if (objC == aVar) {
                return aVar;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
            objC = obj;
        }
        a.C0210a c0210a = (a.C0210a) objC;
        m3.r rVar = this.f21354b.f21302b;
        synchronized (rVar) {
            try {
                y2.f fVar = rVar.f28055a.get();
                if (fVar == null) {
                    rVar.b();
                } else if (rVar.f28056b == null) {
                    Context context = fVar.f37013a;
                    rVar.f28056b = context;
                    context.registerComponentCallbacks(rVar);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        coil.memory.c cVar2 = this.f21354b.f21304d;
        MemoryCache.Key key = this.f21359g;
        if (!androidx.appcompat.view.menu.r.c(this.f21355c.A) || (memoryCacheD = cVar2.f5976a.d()) == null || key == null) {
            z10 = false;
        } else {
            Drawable drawable = c0210a.f21305a;
            BitmapDrawable bitmapDrawable = drawable instanceof BitmapDrawable ? (BitmapDrawable) drawable : null;
            if (bitmapDrawable == null || (bitmap = bitmapDrawable.getBitmap()) == null) {
                z10 = false;
            } else {
                LinkedHashMap linkedHashMap = new LinkedHashMap();
                linkedHashMap.put("coil#is_sampled", Boolean.valueOf(c0210a.f21306b));
                String str = c0210a.f21308d;
                if (str != null) {
                    linkedHashMap.put("coil#disk_cache_key", str);
                }
                memoryCacheD.c(key, new MemoryCache.b(bitmap, linkedHashMap));
                z10 = true;
            }
        }
        Drawable drawable2 = c0210a.f21305a;
        h3.g gVar2 = this.f21355c;
        z2.d dVar = c0210a.f21307c;
        MemoryCache.Key key2 = z10 ? this.f21359g : null;
        String str2 = c0210a.f21308d;
        boolean z11 = c0210a.f21306b;
        i.a aVar3 = this.f21360h;
        Bitmap.Config[] configArr = m3.j.f28036a;
        return new h3.p(drawable2, gVar2, dVar, key2, str2, z11, (aVar3 instanceof k) && ((k) aVar3).f21383g);
    }
}
