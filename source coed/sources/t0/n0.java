package t0;

import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
@ic.e(c = "androidx.core.view.ViewKt$allViews$1", f = "View.kt", l = {410, 412}, m = "invokeSuspend")
public final class n0 extends ic.h implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f33938a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public /* synthetic */ Object f33939b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ View f33940c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(View view, gc.d<? super n0> dVar) {
        super(2, dVar);
        this.f33940c = view;
    }

    @Override // ic.a
    public final gc.d<cc.r> create(Object obj, gc.d<?> dVar) {
        n0 n0Var = new n0(this.f33940c, dVar);
        n0Var.f33939b = obj;
        return n0Var;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        return ((n0) create((wc.j) obj, (gc.d) obj2)).invokeSuspend(cc.r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.f33938a;
        View view = this.f33940c;
        hc.a aVar = hc.a.f23978a;
        if (i10 == 0) {
            cc.l.a(obj);
            wc.j jVar = (wc.j) this.f33939b;
            this.f33939b = jVar;
            this.f33938a = 1;
            jVar.a(view, this);
            return aVar;
        }
        if (i10 == 1) {
            wc.j jVar2 = (wc.j) this.f33939b;
            cc.l.a(obj);
            if (view instanceof ViewGroup) {
                this.f33939b = null;
                this.f33938a = 2;
                jVar2.getClass();
                Object objB = jVar2.b(new a0(new m0((ViewGroup) view)), this);
                if (objB != aVar) {
                    objB = cc.r.f5602a;
                }
                if (objB == aVar) {
                    return aVar;
                }
            }
        } else {
            if (i10 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
        }
        return cc.r.f5602a;
    }
}
