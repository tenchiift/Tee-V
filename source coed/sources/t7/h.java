package t7;

import com.google.android.gms.common.internal.RootTelemetryConfiguration;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static h f34346b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final RootTelemetryConfiguration f34347c = new RootTelemetryConfiguration(0, false, false, 0, 0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public RootTelemetryConfiguration f34348a;

    public static synchronized h a() {
        try {
            if (f34346b == null) {
                f34346b = new h();
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return f34346b;
    }
}
