package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes3.dex */
public abstract class t extends v implements vc.j {
    public t() {
    }

    public t(Object obj) {
        super(obj);
    }

    public t(Object obj, Class cls, String str, String str2, int i10) {
        super(obj, cls, str, str2, i10);
    }

    @Override // kotlin.jvm.internal.c
    public vc.b computeReflected() {
        b0.f27021a.getClass();
        return this;
    }

    @Override // vc.j
    public Object getDelegate(Object obj) {
        return ((vc.j) getReflected()).getDelegate(obj);
    }

    public /* bridge */ /* synthetic */ vc.h.a getGetter() {
        mo333getGetter();
        return null;
    }

    @Override // vc.j
    /* JADX INFO: renamed from: getGetter, reason: collision with other method in class */
    public vc.j.a mo333getGetter() {
        ((vc.j) getReflected()).mo333getGetter();
        return null;
    }

    @Override // pc.l
    public Object invoke(Object obj) {
        return get(obj);
    }
}
