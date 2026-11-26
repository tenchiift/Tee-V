package t3;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.pm.ServiceInfo;
import android.os.Bundle;
import android.util.Log;
import com.google.android.datatransport.runtime.backends.TransportBackendDiscovery;
import java.lang.reflect.InvocationTargetException;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class i implements e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f34109a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final h f34110b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f34111c;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f34112a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Map<String, String> f34113b = null;

        public a(Context context) {
            this.f34112a = context;
        }

        /* JADX WARN: Code duplicated, block: B:16:0x003a  */
        /* JADX WARN: Code duplicated, block: B:17:0x0042  */
        /* JADX WARN: Code duplicated, block: B:20:0x0055  */
        public final d a(String str) {
            Bundle bundle;
            Map<String, String> map;
            Object obj;
            if (this.f34113b == null) {
                Context context = this.f34112a;
                try {
                    PackageManager packageManager = context.getPackageManager();
                    if (packageManager == null) {
                        Log.w("BackendRegistry", "Context has no PackageManager.");
                    } else {
                        ServiceInfo serviceInfo = packageManager.getServiceInfo(new ComponentName(context, (Class<?>) TransportBackendDiscovery.class), 128);
                        if (serviceInfo == null) {
                            Log.w("BackendRegistry", "TransportBackendDiscovery has no service info.");
                        } else {
                            bundle = serviceInfo.metaData;
                        }
                        if (bundle == null) {
                            Log.w("BackendRegistry", "Could not retrieve metadata, returning empty list of transport backends.");
                            map = Collections.EMPTY_MAP;
                        } else {
                            HashMap map2 = new HashMap();
                            for (String str2 : bundle.keySet()) {
                                obj = bundle.get(str2);
                                if (!(obj instanceof String) && str2.startsWith("backend:")) {
                                    for (String str3 : ((String) obj).split(",", -1)) {
                                        String strTrim = str3.trim();
                                        if (!strTrim.isEmpty()) {
                                            map2.put(strTrim, str2.substring(8));
                                        }
                                    }
                                }
                            }
                            map = map2;
                        }
                        this.f34113b = map;
                    }
                } catch (PackageManager.NameNotFoundException unused) {
                    Log.w("BackendRegistry", "Application info not found.");
                }
                bundle = null;
                if (bundle == null) {
                    Log.w("BackendRegistry", "Could not retrieve metadata, returning empty list of transport backends.");
                    map = Collections.EMPTY_MAP;
                } else {
                    HashMap map3 = new HashMap();
                    while (r6.hasNext()) {
                        obj = bundle.get(str2);
                        if (!(obj instanceof String)) {
                        }
                    }
                    map = map3;
                }
                this.f34113b = map;
            }
            String str4 = this.f34113b.get(str);
            if (str4 == null) {
                return null;
            }
            try {
                return (d) Class.forName(str4).asSubclass(d.class).getDeclaredConstructor(null).newInstance(null);
            } catch (ClassNotFoundException e10) {
                Log.w("BackendRegistry", "Class " + str4 + " is not found.", e10);
                return null;
            } catch (IllegalAccessException e11) {
                Log.w("BackendRegistry", "Could not instantiate " + str4 + ".", e11);
                return null;
            } catch (InstantiationException e12) {
                Log.w("BackendRegistry", "Could not instantiate " + str4 + ".", e12);
                return null;
            } catch (NoSuchMethodException e13) {
                Log.w("BackendRegistry", "Could not instantiate ".concat(str4), e13);
                return null;
            } catch (InvocationTargetException e14) {
                Log.w("BackendRegistry", "Could not instantiate ".concat(str4), e14);
                return null;
            }
        }
    }

    public i(Context context, h hVar) {
        a aVar = new a(context);
        this.f34111c = new HashMap();
        this.f34109a = aVar;
        this.f34110b = hVar;
    }

    @Override // t3.e
    public final synchronized k get(String str) {
        if (this.f34111c.containsKey(str)) {
            return (k) this.f34111c.get(str);
        }
        d dVarA = this.f34109a.a(str);
        if (dVarA == null) {
            return null;
        }
        h hVar = this.f34110b;
        k kVarCreate = dVarA.create(new c((Context) hVar.f34106a, (a4.a) hVar.f34107b, (a4.a) hVar.f34108c, str));
        this.f34111c.put(str, kVarCreate);
        return kVarCreate;
    }
}
