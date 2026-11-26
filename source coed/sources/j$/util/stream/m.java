package j$.util.stream;

import j$.util.Spliterator;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends i5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f25202b = 2;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f25203c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f25204d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(j8 j8Var, m5 m5Var) {
        super(m5Var);
        this.f25204d = j8Var;
        this.f25203c = true;
    }

    public /* synthetic */ m(m5 m5Var) {
        super(m5Var);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(s sVar, m5 m5Var) {
        super(m5Var);
        this.f25204d = sVar;
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) throws Exception {
        switch (this.f25202b) {
            case 0:
                m5 m5Var = this.f25141a;
                if (obj == null) {
                    if (this.f25203c) {
                        return;
                    }
                    this.f25203c = true;
                    this.f25204d = null;
                    m5Var.n((Object) null);
                    return;
                }
                Object obj2 = this.f25204d;
                if (obj2 == null || !obj.equals(obj2)) {
                    this.f25204d = obj;
                    m5Var.n(obj);
                    return;
                }
                return;
            case 1:
                Stream stream = (Stream) ((j$.util.q) ((s) this.f25204d).f25272t).apply(obj);
                if (stream != null) {
                    try {
                        boolean z10 = this.f25203c;
                        m5 m5Var2 = this.f25141a;
                        if (z10) {
                            Spliterator spliterator = ((Stream) stream.sequential()).spliterator();
                            while (!m5Var2.e() && spliterator.tryAdvance(m5Var2)) {
                            }
                        } else {
                            ((Stream) stream.sequential()).forEach(m5Var2);
                        }
                    } catch (Throwable th2) {
                        try {
                            stream.close();
                            break;
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                        }
                        throw th2;
                    }
                    break;
                }
                if (stream != null) {
                    stream.close();
                    return;
                }
                return;
            default:
                if (this.f25203c) {
                    boolean zTest = ((j8) this.f25204d).f25162t.test(obj);
                    this.f25203c = zTest;
                    if (zTest) {
                        this.f25141a.n(obj);
                        return;
                    }
                    return;
                }
                return;
        }
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final void c(long j) {
        switch (this.f25202b) {
            case 0:
                this.f25203c = false;
                this.f25204d = null;
                this.f25141a.c(-1L);
                break;
            case 1:
                this.f25141a.c(-1L);
                break;
            default:
                this.f25141a.c(-1L);
                break;
        }
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public boolean e() {
        switch (this.f25202b) {
            case 1:
                this.f25203c = true;
                return this.f25141a.e();
            case 2:
                return !this.f25203c || this.f25141a.e();
            default:
                return super.e();
        }
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public void end() {
        switch (this.f25202b) {
            case 0:
                this.f25203c = false;
                this.f25204d = null;
                this.f25141a.end();
                break;
            default:
                super.end();
                break;
        }
    }
}
