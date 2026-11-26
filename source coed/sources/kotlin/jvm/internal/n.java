package kotlin.jvm.internal;

/* JADX INFO: loaded from: classes3.dex */
public abstract class n extends p implements vc.g {
    public n() {
    }

    public n(Object obj) {
        super(obj);
    }

    public n(Object obj, Class cls, String str, String str2, int i10) {
        super(obj, cls, str, str2, i10);
    }

    @Override // kotlin.jvm.internal.c
    public vc.b computeReflected() {
        b0.f27021a.getClass();
        return this;
    }

    @Override // vc.i
    public Object getDelegate() {
        return ((vc.g) getReflected()).getDelegate();
    }

    public /* bridge */ /* synthetic */ vc.h.a getGetter() {
        mo331getGetter();
        return null;
    }

    @Override // vc.i
    /* JADX INFO: renamed from: getGetter, reason: collision with other method in class */
    public vc.i.a mo331getGetter() {
        ((vc.g) getReflected()).mo331getGetter();
        return null;
    }

    public /* bridge */ /* synthetic */ vc.f getSetter() {
        mo332getSetter();
        return null;
    }

    @Override // vc.g
    /* JADX INFO: renamed from: getSetter, reason: collision with other method in class */
    public vc.g.a mo332getSetter() {
        ((vc.g) getReflected()).mo332getSetter();
        return null;
    }

    @Override // pc.a
    public Object invoke() {
        return get();
    }
}
