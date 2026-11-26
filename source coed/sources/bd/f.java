package bd;

import ed.z;

/* JADX INFO: loaded from: classes3.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final l<Object> f4624a = new l(-1, null, null, 0);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f4625b = com.google.android.gms.common.api.internal.n.i(32, 12, "kotlinx.coroutines.bufferedChannel.segmentSize");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f4626c = com.google.android.gms.common.api.internal.n.i(10000, 12, "kotlinx.coroutines.bufferedChannel.expandBufferCompletionWaitIterations");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final z f4627d = new z("BUFFERED", 0);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final z f4628e = new z("SHOULD_BUFFER", 0);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final z f4629f = new z("S_RESUMING_BY_RCV", 0);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final z f4630g = new z("RESUMING_BY_EB", 0);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final z f4631h = new z("POISONED", 0);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final z f4632i = new z("DONE_RCV", 0);
    public static final z j = new z("INTERRUPTED_SEND", 0);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final z f4633k = new z("INTERRUPTED_RCV", 0);

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final z f4634l = new z("CHANNEL_CLOSED", 0);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final z f4635m = new z("SUSPEND", 0);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final z f4636n = new z("SUSPEND_NO_WAITER", 0);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final z f4637o = new z("FAILED", 0);

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final z f4638p = new z("NO_RECEIVE_RESULT", 0);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final z f4639q = new z("CLOSE_HANDLER_CLOSED", 0);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final z f4640r = new z("CLOSE_HANDLER_INVOKED", 0);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final z f4641s = new z("NO_CLOSE_CAUSE", 0);

    public static final boolean a(zc.h hVar, Object obj, ed.s sVar) {
        z zVarL = hVar.l(sVar, obj);
        if (zVarL == null) {
            return false;
        }
        hVar.o(zVarL);
        return true;
    }
}
