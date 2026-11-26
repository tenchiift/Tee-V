package id;

import pc.q;

/* JADX INFO: loaded from: classes3.dex */
public final class f extends kotlin.jvm.internal.m implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f24536a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(d dVar) {
        super(3);
        this.f24536a = dVar;
    }

    @Override // pc.q
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        return new e(this.f24536a, obj2);
    }
}
