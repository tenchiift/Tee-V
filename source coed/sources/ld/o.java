package ld;

import java.util.Iterator;

/* JADX INFO: loaded from: classes3.dex */
public final class o extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ m f27716a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ v f27717b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(m mVar, v vVar) {
        super(0);
        this.f27716a = mVar;
        this.f27717b = vVar;
    }

    @Override // pc.a
    public final Object invoke() {
        Iterator it = this.f27716a.f27699a.iterator();
        while (it.hasNext()) {
            ((kd.c) it.next()).a(this.f27717b);
        }
        return cc.r.f5602a;
    }
}
