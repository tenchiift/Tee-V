package bd;

/* JADX INFO: loaded from: classes3.dex */
public final class r extends kotlin.jvm.internal.m implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ zc.i f4659a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(zc.i iVar) {
        super(1);
        this.f4659a = iVar;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        cc.r rVar = cc.r.f5602a;
        this.f4659a.resumeWith(rVar);
        return rVar;
    }
}
