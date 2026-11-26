package j$.util.stream;

import java.util.concurrent.CountedCompleter;

/* JADX INFO: loaded from: classes2.dex */
public class v3 extends CountedCompleter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h2 f25334a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f25335b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f25336c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f25337d;

    public v3(h2 h2Var, Object obj, int i10) {
        this.f25336c = i10;
        this.f25334a = h2Var;
        this.f25335b = 0;
        this.f25337d = obj;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public v3(v3 v3Var, g2 g2Var, int i10) {
        this(v3Var, g2Var, i10, (byte) 0);
        this.f25336c = 0;
        this.f25337d = v3Var.f25337d;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public v3(v3 v3Var, h2 h2Var, int i10) {
        this(v3Var, h2Var, i10, (byte) 0);
        this.f25336c = 1;
        this.f25337d = (Object[]) v3Var.f25337d;
    }

    public v3(v3 v3Var, h2 h2Var, int i10, byte b10) {
        super(v3Var);
        this.f25334a = h2Var;
        this.f25335b = i10;
    }

    public final v3 a(int i10, int i11) {
        switch (this.f25336c) {
            case 0:
                return new v3(this, ((g2) this.f25334a).a(i10), i11);
            default:
                return new v3(this, this.f25334a.a(i10), i11);
        }
    }

    @Override // java.util.concurrent.CountedCompleter
    public final void compute() {
        v3 v3VarA = this;
        while (v3VarA.f25334a.o() != 0) {
            v3VarA.setPendingCount(v3VarA.f25334a.o() - 1);
            int i10 = 0;
            int iCount = 0;
            while (i10 < v3VarA.f25334a.o() - 1) {
                v3 v3VarA2 = v3VarA.a(i10, v3VarA.f25335b + iCount);
                iCount = (int) (v3VarA2.f25334a.count() + ((long) iCount));
                v3VarA2.fork();
                i10++;
            }
            v3VarA = v3VarA.a(i10, v3VarA.f25335b + iCount);
        }
        switch (v3VarA.f25336c) {
            case 0:
                ((g2) v3VarA.f25334a).f(v3VarA.f25335b, v3VarA.f25337d);
                break;
            default:
                v3VarA.f25334a.k((Object[]) v3VarA.f25337d, v3VarA.f25335b);
                break;
        }
        v3VarA.propagateCompletion();
    }
}
