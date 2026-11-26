package ad;

import cc.r;
import kotlin.jvm.internal.m;
import pc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class e extends m implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ f f536a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ d f537b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(f fVar, d dVar) {
        super(1);
        this.f536a = fVar;
        this.f537b = dVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        this.f536a.f538a.removeCallbacks(this.f537b);
        return r.f5602a;
    }
}
