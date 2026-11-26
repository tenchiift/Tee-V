package ld;

import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes3.dex */
public final class b extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27676a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27677b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(Object obj, int i10) {
        super(0);
        this.f27676a = i10;
        this.f27677b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        switch (this.f27676a) {
            case 0:
                return "action result:\n" + ((LinkedHashMap) this.f27677b);
            default:
                return dc.s.x0(((x) this.f27677b).f27766a.values());
        }
    }
}
