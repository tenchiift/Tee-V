package o7;

import android.os.Looper;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b f29716f = new b("RequestTracker");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Object f29717g = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f29718a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public o f29721d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public p f29722e;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f29720c = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final com.google.android.gms.internal.cast.i0 f29719b = new com.google.android.gms.internal.cast.i0(Looper.getMainLooper());

    public q(long j) {
        this.f29718a = j;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v4, types: [java.lang.Runnable, o7.p] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void a(long j, o oVar) {
        o oVar2;
        long j10;
        Object obj = f29717g;
        synchronized (obj) {
            oVar2 = this.f29721d;
            j10 = this.f29720c;
            this.f29720c = j;
            this.f29721d = oVar;
        }
        if (oVar2 != null) {
            oVar2.a(j10);
        }
        synchronized (obj) {
            try {
                p pVar = this.f29722e;
                if (pVar != null) {
                    this.f29719b.removeCallbacks(pVar);
                }
                ?? r10 = new Runnable() { // from class: o7.p
                    @Override // java.lang.Runnable
                    public final void run() {
                        q qVar = this.f29715a;
                        synchronized (q.f29717g) {
                            try {
                                if (qVar.f29720c == -1) {
                                    return;
                                }
                                qVar.f(15);
                            } catch (Throwable th2) {
                                throw th2;
                            }
                        }
                    }
                };
                this.f29722e = r10;
                this.f29719b.postDelayed(r10, this.f29718a);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final void b(long j, int i10, m mVar) {
        synchronized (f29717g) {
            try {
                long j10 = this.f29720c;
                if (j10 == -1 || j10 != j) {
                    return;
                }
                Locale locale = Locale.ROOT;
                e(i10, "request " + j + " completed", mVar);
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final boolean c() {
        boolean z10;
        synchronized (f29717g) {
            z10 = this.f29720c != -1;
        }
        return z10;
    }

    public final boolean d(long j) {
        boolean z10;
        synchronized (f29717g) {
            long j10 = this.f29720c;
            z10 = false;
            if (j10 != -1 && j10 == j) {
                z10 = true;
            }
        }
        return z10;
    }

    public final void e(int i10, String str, Object obj) {
        f29716f.a(str, new Object[0]);
        Object obj2 = f29717g;
        synchronized (obj2) {
            try {
                o oVar = this.f29721d;
                if (oVar != null) {
                    oVar.e(obj, this.f29720c, i10);
                }
                this.f29720c = -1L;
                this.f29721d = null;
                synchronized (obj2) {
                    try {
                        p pVar = this.f29722e;
                        if (pVar != null) {
                            this.f29719b.removeCallbacks(pVar);
                            this.f29722e = null;
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
    }

    public final boolean f(int i10) {
        synchronized (f29717g) {
            try {
                long j = this.f29720c;
                if (j == -1) {
                    return false;
                }
                Locale locale = Locale.ROOT;
                e(i10, "clearing request " + j, null);
                return true;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
