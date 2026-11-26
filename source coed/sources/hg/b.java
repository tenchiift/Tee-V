package hg;

import ag.g0;
import ah.m0;
import ah.q0;
import android.annotation.SuppressLint;
import android.content.Context;
import android.widget.Toast;
import cc.j;
import cc.n;
import cc.r;
import com.huawei.openalliance.ad.ppskit.constant.et;
import fh.v;
import java.io.File;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.net.SocketAddress;
import java.util.ArrayList;
import java.util.Iterator;
import org.videolan.libvlc.LibVLC;
import pc.l;
import xa.h;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static v f24013b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static Proxy f24015d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static j<String, String> f24016e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    @SuppressLint({"StaticFieldLeak"})
    public static volatile LibVLC f24017f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static String f24019h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final n f24012a = new n(new m0(4));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final boolean f24014c = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final n f24018g = new n(new q0(3));

    public static ArrayList a(Context context, int i10, int i11) {
        String str;
        ArrayList arrayList = new ArrayList();
        String[] strArr = h.f36806a;
        arrayList.add(ah.a.f(493921239040L, strArr));
        arrayList.add(ah.a.f(562640715776L, strArr));
        arrayList.add(ah.a.f(652835028992L, strArr));
        arrayList.add(ah.a.f(725849473024L, strArr));
        if (i10 == 1) {
            n nVar = g0.f588c;
            h.a(824633720832L);
            arrayList.add(ah.a.f(841813590016L, strArr));
            arrayList.add(ah.a.f(953482739712L, strArr));
            arrayList.add(ah.a.f(1060856922112L, strArr));
            arrayList.add(ah.a.f(1069446856704L, strArr));
            arrayList.add(ah.a.f(1146756268032L, strArr));
        } else if (i10 == 2) {
            n nVar2 = g0.f588c;
            h.a(1168231104512L);
            arrayList.add(ah.a.f(1185410973696L, strArr));
            arrayList.add(ah.a.f(1297080123392L, strArr));
            arrayList.add(ah.a.f(1352914698240L, strArr));
            arrayList.add(ah.a.f(1361504632832L, strArr));
            arrayList.add(ah.a.f(1468878815232L, strArr));
            arrayList.add(ah.a.f(1477468749824L, strArr));
            arrayList.add(ah.a.f(1554778161152L, strArr));
        } else if (i10 != 3) {
            n nVar3 = g0.f588c;
            h.a(1864015806464L);
            arrayList.add(ah.a.f(1881195675648L, strArr));
            arrayList.add(ah.a.f(1988569858048L, strArr));
            arrayList.add(ah.a.f(1997159792640L, strArr));
            arrayList.add(ah.a.f(2074469203968L, strArr));
        } else {
            n nVar4 = g0.f588c;
            h.a(1576252997632L);
            arrayList.add(ah.a.f(1593432866816L, strArr));
            arrayList.add(ah.a.f(1700807049216L, strArr));
            arrayList.add(ah.a.f(1756641624064L, strArr));
            arrayList.add(ah.a.f(1765231558656L, strArr));
            arrayList.add(ah.a.f(1842540969984L, strArr));
        }
        arrayList.add(ah.a.f(2095944040448L, strArr));
        arrayList.add(ah.a.f(2143188680704L, strArr));
        arrayList.add(ah.a.f(2211908157440L, strArr));
        arrayList.add(new File(context.getDir(ah.a.f(2280627634176L, strArr), 0), ah.a.f(2319282339840L, strArr)).getAbsolutePath());
        arrayList.add("--network-caching=" + i11);
        Proxy proxy = f24015d;
        if (proxy != null) {
            j<String, String> jVar = f24016e;
            SocketAddress socketAddressAddress = proxy.address();
            InetSocketAddress inetSocketAddress = socketAddressAddress instanceof InetSocketAddress ? (InetSocketAddress) socketAddressAddress : null;
            if (inetSocketAddress != null) {
                String hostString = inetSocketAddress.getHostString();
                int port = inetSocketAddress.getPort();
                if (proxy.type() == Proxy.Type.SOCKS) {
                    arrayList.add("--socks=" + hostString + ":" + port);
                    if (jVar != null) {
                        arrayList.add("--socks-user=" + jVar.f5588a);
                        arrayList.add("--socks-pwd=" + jVar.f5589b);
                        return arrayList;
                    }
                } else {
                    if (jVar != null) {
                        str = et.f14871a + jVar.f5588a + ":" + jVar.f5589b + "@" + hostString + ":" + port;
                    } else {
                        str = et.f14871a + hostString + ":" + port;
                    }
                    arrayList.add("--http-proxy=" + str);
                }
            }
        }
        return arrayList;
    }

    public static boolean b() {
        return ((Boolean) f24018g.getValue()).booleanValue();
    }

    public static boolean c() {
        try {
            Iterator it = ((Iterable) f24012a.getValue()).iterator();
            while (it.hasNext()) {
                System.loadLibrary((String) it.next());
            }
            return true;
        } catch (UnsatisfiedLinkError unused) {
            n nVar = g0.f588c;
            h.a(2340757176320L);
            return false;
        }
    }

    public static void d(final Context context, final int i10, final int i11, final l lVar) {
        String[] strArr = h.f36806a;
        ah.a.f(0L, strArr);
        ah.a.f(34359738368L, strArr);
        if (!b()) {
            Toast.makeText(context, ah.a.f(47244640256L, strArr), 0).show();
            return;
        }
        LibVLC libVLC = f24017f;
        if (libVLC != null) {
            lVar.invoke(libVLC);
            return;
        }
        if (!c()) {
            v vVar = f24013b;
            if (vVar != null) {
                vVar.invoke(context, new pc.a() { // from class: hg.a
                    @Override // pc.a
                    public final Object invoke() {
                        Context context2 = context;
                        int i12 = i10;
                        int i13 = i11;
                        l lVar2 = lVar;
                        n nVar = g0.f588c;
                        h.a(2598455214080L);
                        LibVLC libVLC2 = new LibVLC(context2, b.a(context2, i12, i13));
                        if (libVLC2.loaded) {
                            b.f24017f = libVLC2;
                            lVar2.invoke(libVLC2);
                            return r.f5602a;
                        }
                        Toast.makeText(context2, ah.a.f(2615635083264L, h.f36806a), 1).show();
                        b.f24013b = null;
                        return r.f5602a;
                    }
                });
                return;
            }
            n nVar = g0.f588c;
            h.a(210453397504L);
            Toast.makeText(context, ah.a.f(227633266688L, strArr), 1).show();
            return;
        }
        n nVar2 = g0.f588c;
        h.a(352187318272L);
        LibVLC libVLC2 = new LibVLC(context, a(context, i10, i11));
        if (!libVLC2.loaded) {
            Toast.makeText(context, ah.a.f(369367187456L, strArr), 1).show();
        } else {
            f24017f = libVLC2;
            lVar.invoke(libVLC2);
        }
    }

    public static String e() {
        String str = f24019h;
        if (str != null) {
            return str;
        }
        if (f24017f == null) {
            return ah.a.f(2357937045504L, h.f36806a);
        }
        try {
            String strVersion = LibVLC.version();
            f24019h = strVersion;
            return strVersion;
        } catch (Exception unused) {
            n nVar = g0.f588c;
            h.a(2392296783872L);
            return null;
        }
    }
}
