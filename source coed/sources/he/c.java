package he;

import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import zc.g0;

/* JADX INFO: loaded from: classes.dex */
public final class c extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final c f24001e = new c();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Method f24002d;

    public c() {
        Method method;
        super(c.class.getSimpleName(), 1000);
        if (g0.c()) {
            try {
                method = Class.forName("android.os.SystemProperties").getMethod("get", String.class);
            } catch (ClassNotFoundException | NoSuchMethodException | SecurityException e10) {
                a.f23997c.log(Level.FINE, "Can not get method handle for android.os.SystemProperties.get(String).", e10);
                method = null;
            }
        } else {
            method = null;
        }
        this.f24002d = method;
    }

    @Override // he.d
    public final List<String> c0() {
        String hostAddress;
        Logger logger = a.f23997c;
        ArrayList arrayList = new ArrayList(5);
        String[] strArr = {"net.dns1", "net.dns2", "net.dns3", "net.dns4"};
        for (int i10 = 0; i10 < 4; i10++) {
            try {
                String str = (String) this.f24002d.invoke(null, strArr[i10]);
                if (str != null && str.length() != 0 && !arrayList.contains(str)) {
                    try {
                        InetAddress byName = InetAddress.getByName(str);
                        if (byName != null && (hostAddress = byName.getHostAddress()) != null && hostAddress.length() != 0 && !arrayList.contains(hostAddress)) {
                            arrayList.add(hostAddress);
                        }
                    } catch (UnknownHostException e10) {
                        logger.log(Level.WARNING, "Exception in findDNSByReflection", (Throwable) e10);
                    }
                }
            } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException e11) {
                logger.log(Level.WARNING, "Exception in findDNSByReflection", e11);
                return null;
            }
        }
        if (arrayList.size() > 0) {
            return arrayList;
        }
        return null;
    }

    @Override // he.d
    public final boolean d0() {
        return this.f24002d != null;
    }
}
