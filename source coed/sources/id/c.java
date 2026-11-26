package id;

import cc.r;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d f24530a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(d dVar, d.a aVar) {
        super(1);
        this.f24530a = dVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        AtomicReferenceFieldUpdater atomicReferenceFieldUpdater = d.f24531h;
        d dVar = this.f24530a;
        atomicReferenceFieldUpdater.set(dVar, null);
        dVar.b(null);
        return r.f5602a;
    }
}
