package d7;

import c5.f1;

/* JADX INFO: loaded from: classes.dex */
public final class c0 implements r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f21473a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f21474b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f21475c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f21476d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f1 f21477e = f1.f4992d;

    public c0(b bVar) {
        this.f21473a = bVar;
    }

    public final void a(long j) {
        this.f21475c = j;
        if (this.f21474b) {
            this.f21476d = this.f21473a.c();
        }
    }

    @Override // d7.r
    public final f1 getPlaybackParameters() {
        return this.f21477e;
    }

    @Override // d7.r
    public final long getPositionUs() {
        long j = this.f21475c;
        if (!this.f21474b) {
            return j;
        }
        long jC = this.f21473a.c() - this.f21476d;
        f1 f1Var = this.f21477e;
        return (f1Var.f4993a == 1.0f ? c5.f.b(jC) : jC * ((long) f1Var.f4995c)) + j;
    }

    @Override // d7.r
    public final void setPlaybackParameters(f1 f1Var) {
        if (this.f21474b) {
            a(getPositionUs());
        }
        this.f21477e = f1Var;
    }
}
