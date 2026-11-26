package ed;

/* JADX INFO: loaded from: classes3.dex */
public final class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f22578a = 0;

    static {
        Object aVar;
        Object aVar2;
        Exception exc = new Exception();
        String simpleName = a.a.class.getSimpleName();
        StackTraceElement stackTraceElement = exc.getStackTrace()[0];
        new StackTraceElement("_COROUTINE.".concat(simpleName), "_", stackTraceElement.getFileName(), stackTraceElement.getLineNumber());
        try {
            aVar = ic.a.class.getCanonicalName();
        } catch (Throwable th2) {
            aVar = new cc.k.a(th2);
        }
        if (cc.k.a(aVar) != null) {
            aVar = "kotlin.coroutines.jvm.internal.BaseContinuationImpl";
        }
        try {
            aVar2 = y.class.getCanonicalName();
        } catch (Throwable th3) {
            aVar2 = new cc.k.a(th3);
        }
        if (cc.k.a(aVar2) != null) {
            aVar2 = "kotlinx.coroutines.internal.StackTraceRecoveryKt";
        }
    }
}
