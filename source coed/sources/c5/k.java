package c5;

/* JADX INFO: loaded from: classes.dex */
public final class k implements d7.r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d7.c0 f5078a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m0 f5079b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public j1 f5080c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public d7.r f5081d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f5082e = true;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f5083f;

    public k(m0 m0Var, d7.b bVar) {
        this.f5079b = m0Var;
        this.f5078a = new d7.c0(bVar);
    }

    @Override // d7.r
    public final f1 getPlaybackParameters() {
        d7.r rVar = this.f5081d;
        return rVar != null ? rVar.getPlaybackParameters() : this.f5078a.f21477e;
    }

    @Override // d7.r
    public final long getPositionUs() {
        if (this.f5082e) {
            return this.f5078a.getPositionUs();
        }
        d7.r rVar = this.f5081d;
        rVar.getClass();
        return rVar.getPositionUs();
    }

    @Override // d7.r
    public final void setPlaybackParameters(f1 f1Var) {
        d7.r rVar = this.f5081d;
        if (rVar != null) {
            rVar.setPlaybackParameters(f1Var);
            f1Var = this.f5081d.getPlaybackParameters();
        }
        this.f5078a.setPlaybackParameters(f1Var);
    }
}
