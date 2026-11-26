package vh;

import ah.a3;
import ah.e2;
import ah.q2;
import ah.s3;
import ah.x1;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.LinkAddress;
import android.net.LinkProperties;
import android.net.NetworkCapabilities;
import android.os.Build;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f35950a = new cc.n(new ah.z(18));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f35951b = new cc.n(new ah.l(18));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final cc.n f35952c = new cc.n(new ah.m0(21));

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final cc.n f35953d = new cc.n(new ah.q0(21));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final cc.n f35954e = new cc.n(new a3(19));

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final cc.n f35955f = new cc.n(new ah.s(18));

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final cc.n f35956g = new cc.n(new q2(17));

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final cc.n f35957h = new cc.n(new x1(16));

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final cc.n f35958i = new cc.n(new s3(14));
    public static final cc.n j = new cc.n(new ah.e(19));

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final cc.n f35959k = new cc.n(new bg.c(15));

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final cc.n f35960l = new cc.n(new dh.c(14));

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final cc.n f35961m = new cc.n(new gh.j(16));

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final cc.n f35962n = new cc.n(new ag.d(21));

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f35963a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f35964b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f35965c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f35966d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f35967e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f35968f;

        public a(String str, int i10, String str2, int i11, String str3) {
            String str4 = (i11 & 16) != 0 ? null : "android.intent.category.HOME";
            String str5 = (i11 & 32) == 0 ? "com.amazon.tv.launcher/.deeplink.activity.RecentDeepLinkActivityDI" : null;
            this.f35963a = str;
            this.f35964b = str2;
            this.f35965c = i10;
            this.f35966d = str3;
            this.f35967e = str4;
            this.f35968f = str5;
        }
    }

    public static final class b extends NullPointerException {
        @Override // java.lang.Throwable
        public final Throwable fillInStackTrace() {
            return this;
        }
    }

    public static final class c implements Comparator<String> {
        @Override // java.util.Comparator
        public final int compare(String str, String str2) {
            String str3 = str;
            String str4 = str2;
            if (xc.n.y(str3, ":", false) && !xc.n.y(str4, ":", false)) {
                return 1;
            }
            if (xc.n.y(str3, ":", false) || !xc.n.y(str4, ":", false)) {
                return str3.compareTo(str4);
            }
            return -1;
        }
    }

    public static void a() {
        e2.i(e2.f761a);
        new Thread(new o(0)).start();
    }

    public static studio.scillarium.ottnavigator.b b() {
        return (studio.scillarium.ottnavigator.b) f35950a.getValue();
    }

    public static String c() {
        if (Build.VERSION.SDK_INT >= 23) {
            cc.n nVar = f35952c;
            LinkProperties linkProperties = ((ConnectivityManager) nVar.getValue()).getLinkProperties(((ConnectivityManager) nVar.getValue()).getActiveNetwork());
            if (linkProperties != null) {
                List<LinkAddress> linkAddresses = linkProperties.getLinkAddresses();
                if (linkAddresses.isEmpty()) {
                    linkAddresses = null;
                }
                if (linkAddresses != null) {
                    ArrayList arrayList = new ArrayList();
                    Iterator<T> it = linkAddresses.iterator();
                    while (it.hasNext()) {
                        String hostAddress = ((LinkAddress) it.next()).getAddress().getHostAddress();
                        if (hostAddress != null) {
                            arrayList.add(hostAddress);
                        }
                    }
                    String str = (String) dc.s.c0(dc.s.r0(arrayList, new c()));
                    return ag.h0.E(str != null ? xc.n.h0(str, '/') : null);
                }
            }
        }
        return null;
    }

    public static PackageManager d() {
        return (PackageManager) f35951b.getValue();
    }

    public static boolean e() {
        return ((Boolean) f35960l.getValue()).booleanValue();
    }

    public static boolean f() {
        return ((Boolean) f35954e.getValue()).booleanValue();
    }

    public static boolean g() {
        return ((Boolean) f35953d.getValue()).booleanValue();
    }

    public static boolean h() {
        if (Build.VERSION.SDK_INT < 23) {
            return true;
        }
        cc.n nVar = f35952c;
        NetworkCapabilities networkCapabilities = ((ConnectivityManager) nVar.getValue()).getNetworkCapabilities(((ConnectivityManager) nVar.getValue()).getActiveNetwork());
        return networkCapabilities != null && networkCapabilities.hasCapability(16) && networkCapabilities.hasCapability(12);
    }

    public static boolean i() {
        return ((Boolean) f35958i.getValue()).booleanValue();
    }

    public static boolean j() {
        return ((Boolean) f35956g.getValue()).booleanValue();
    }

    public static boolean k() {
        return ((Boolean) f35957h.getValue()).booleanValue();
    }
}
