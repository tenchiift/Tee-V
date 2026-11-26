package x9;

import android.content.Context;
import android.util.Log;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f36796a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static e f36797b;

    static {
        HashMap map = new HashMap();
        f36796a = map;
        map.put(3, a.class);
        map.put(1, g.class);
        map.put(2, h.class);
        map.put(0, f.class);
        map.put(4, f.class);
        map.put(7, b.class);
    }

    public static synchronized e a(Context context) {
        e eVar = f36797b;
        if (eVar != null) {
            return eVar;
        }
        Log.i("DeviceImplFactory", "deviceType: " + d.a(context));
        Class cls = (Class) f36796a.get(Integer.valueOf(d.a(context)));
        if (cls == null) {
            f fVar = new f();
            f36797b = fVar;
            return fVar;
        }
        try {
            f36797b = (e) cls.newInstance();
        } catch (Throwable unused) {
            f36797b = new f();
            Log.e("DeviceImplFactory", "createDeviceInfo error and create default phone deviceinfo");
        }
        return f36797b;
    }
}
