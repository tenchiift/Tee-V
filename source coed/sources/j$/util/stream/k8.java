package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public final class k8 extends i5 implements s8 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f25180b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f25181c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ boolean f25182d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j8 f25183e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k8(j8 j8Var, m5 m5Var, boolean z10) {
        super(m5Var);
        this.f25183e = j8Var;
        this.f25182d = z10;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0015  */
    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        boolean z10;
        if (this.f25181c) {
            z10 = true;
        } else {
            boolean zTest = this.f25183e.f25162t.test(obj);
            this.f25181c = !zTest;
            if (zTest) {
                z10 = false;
            } else {
                z10 = true;
            }
        }
        boolean z11 = this.f25182d;
        if (z11 && !z10) {
            this.f25180b++;
        }
        if (z11 || z10) {
            this.f25141a.accept(obj);
        }
    }

    @Override // j$.util.stream.s8
    public final long h() {
        return this.f25180b;
    }
}
