package zc;

import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes3.dex */
public final class k1 extends CancellationException {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final transient p1 f37526a;

    public k1(String str, Throwable th2, p1 p1Var) {
        super(str);
        this.f37526a = p1Var;
        if (th2 != null) {
            initCause(th2);
        }
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof k1)) {
            return false;
        }
        k1 k1Var = (k1) obj;
        return kotlin.jvm.internal.l.a(k1Var.getMessage(), getMessage()) && kotlin.jvm.internal.l.a(k1Var.f37526a, this.f37526a) && kotlin.jvm.internal.l.a(k1Var.getCause(), getCause());
    }

    @Override // java.lang.Throwable
    public final Throwable fillInStackTrace() {
        setStackTrace(new StackTraceElement[0]);
        return this;
    }

    public final int hashCode() {
        int iHashCode = (this.f37526a.hashCode() + (getMessage().hashCode() * 31)) * 31;
        Throwable cause = getCause();
        return iHashCode + (cause != null ? cause.hashCode() : 0);
    }

    @Override // java.lang.Throwable
    public final String toString() {
        return super.toString() + "; job=" + this.f37526a;
    }
}
