package vh;

import ah.s3;
import android.net.ConnectivityManager;
import android.net.NetworkCapabilities;
import android.os.Build;

/* JADX INFO: loaded from: classes4.dex */
public final class q1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f35979a = new cc.n(new s3(16));

    public static boolean a() {
        if (Build.VERSION.SDK_INT < 23) {
            return false;
        }
        cc.n nVar = f35979a;
        NetworkCapabilities networkCapabilities = ((ConnectivityManager) nVar.getValue()).getNetworkCapabilities(((ConnectivityManager) nVar.getValue()).getActiveNetwork());
        if (networkCapabilities == null) {
            return false;
        }
        return networkCapabilities.hasTransport(4);
    }
}
