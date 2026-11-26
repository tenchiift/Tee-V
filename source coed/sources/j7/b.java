package j7;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.os.RemoteException;
import android.text.TextUtils;
import android.util.Log;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import com.google.android.gms.cast.framework.CastOptions;
import com.google.android.gms.common.Feature;
import com.google.android.gms.internal.cast.a4;
import com.google.android.gms.internal.cast.s5;
import java.lang.reflect.InvocationTargetException;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final o7.b f25570h = new o7.b("CastContext");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Object f25571i = new Object();
    public static b j;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25572a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l0 f25573b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g f25574c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h0 f25575d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CastOptions f25576e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final List<i> f25577f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final s5 f25578g;

    public b(Context context, CastOptions castOptions, List<i> list, com.google.android.gms.internal.cast.g gVar) throws x {
        Context applicationContext = context.getApplicationContext();
        this.f25572a = applicationContext;
        this.f25576e = castOptions;
        this.f25577f = list;
        if (TextUtils.isEmpty(castOptions.f10514a)) {
            this.f25578g = null;
        } else {
            this.f25578g = new s5(applicationContext, castOptions, gVar);
        }
        HashMap map = new HashMap();
        s5 s5Var = this.f25578g;
        if (s5Var != null) {
            map.put(s5Var.f25605b, s5Var.f25606c);
        }
        if (list != null) {
            for (i iVar : list) {
                t7.g.g(iVar, "Additional SessionProvider must not be null.");
                String str = iVar.f25605b;
                t7.g.d(str, "Category for SessionProvider must not be null or empty string.");
                boolean zContainsKey = map.containsKey(str);
                String strB = a0.a.b("SessionProvider for category ", str, " already added");
                if (zContainsKey) {
                    throw new IllegalArgumentException(String.valueOf(strB));
                }
                map.put(str, iVar.f25606c);
            }
        }
        try {
            Context context2 = this.f25572a;
            l0 l0VarD = a4.a(context2).D(new z7.b(context2.getApplicationContext()), castOptions, gVar, map);
            this.f25573b = l0VarD;
            try {
                this.f25575d = new h0(l0VarD.i());
                try {
                    u uVarG = l0VarD.g();
                    Context context3 = this.f25572a;
                    g gVar2 = new g(uVarG, context3);
                    this.f25574c = gVar2;
                    new o7.z(context3);
                    t7.g.d("PrecacheManager", "The log tag cannot be null or empty.");
                    com.google.android.gms.internal.cast.i iVar2 = gVar.f11000c;
                    if (iVar2 != null) {
                        iVar2.f11019c = gVar2;
                    }
                    o7.z zVar = new o7.z(this.f25572a);
                    com.google.android.gms.common.api.internal.m.a aVarA = com.google.android.gms.common.api.internal.m.a();
                    aVarA.f10763a = new o7.t(zVar, new String[]{"com.google.android.gms.cast.FLAG_CLIENT_SESSION_ANALYTICS_ENABLED", "com.google.android.gms.cast.FLAG_FIRELOG_UPLOAD_MODE", "com.google.android.gms.cast.FLAG_CLIENT_FEATURE_USAGE_ANALYTICS_ENABLED"});
                    aVarA.f10765c = new Feature[]{i7.m.f24452b};
                    aVarA.f10764b = false;
                    aVarA.f10766d = 8425;
                    zVar.c(0, aVarA.a()).addOnSuccessListener(new androidx.appcompat.app.m(this));
                    o7.z zVar2 = new o7.z(this.f25572a);
                    com.google.android.gms.common.api.internal.m.a aVarA2 = com.google.android.gms.common.api.internal.m.a();
                    aVarA2.f10763a = new o7.u(zVar2, new String[]{"com.google.android.gms.cast.MAP_CAST_STATUS_CODES_TO_CAST_REASON_CODES"});
                    aVarA2.f10765c = new Feature[]{i7.m.f24454d};
                    aVarA2.f10764b = false;
                    aVarA2.f10766d = 8427;
                    zVar2.c(0, aVarA2.a()).addOnSuccessListener(new ed.z(this, 1));
                } catch (RemoteException e10) {
                    throw new IllegalStateException("Failed to call getSessionManagerImpl", e10);
                }
            } catch (RemoteException e11) {
                throw new IllegalStateException("Failed to call getDiscoveryManagerImpl", e11);
            }
        } catch (RemoteException e12) {
            throw new IllegalStateException("Failed to call newCastContextImpl", e12);
        }
    }

    @RecentlyNonNull
    public static b c(@RecentlyNonNull Context context) throws IllegalStateException {
        t7.g.b("Must be called from the main thread.");
        if (j == null) {
            synchronized (f25571i) {
                if (j == null) {
                    d dVarE = e(context.getApplicationContext());
                    CastOptions castOptions = dVarE.getCastOptions(context.getApplicationContext());
                    try {
                        j = new b(context, castOptions, dVarE.getAdditionalSessionProviders(context.getApplicationContext()), new com.google.android.gms.internal.cast.g(androidx.mediarouter.media.w.c(context), castOptions));
                    } catch (x e10) {
                        throw new RuntimeException(e10);
                    }
                }
            }
        }
        return j;
    }

    @RecentlyNullable
    public static b d(@RecentlyNonNull Context context) throws IllegalStateException {
        t7.g.b("Must be called from the main thread.");
        try {
            return c(context);
        } catch (RuntimeException e10) {
            Object[] objArr = {e10};
            o7.b bVar = f25570h;
            Log.e(bVar.f29671a, bVar.d("Failed to load module from Google Play services. Cast will not work properly. Might due to outdated Google Play services. Ignoring this failure silently.", objArr));
            return null;
        }
    }

    public static d e(Context context) throws IllegalStateException {
        try {
            y7.b bVarA = y7.c.a(context);
            try {
                Bundle bundle = bVarA.f37150a.getPackageManager().getApplicationInfo(context.getPackageName(), 128).metaData;
                if (bundle == null) {
                    f25570h.c(new Object[0]);
                }
                String string = bundle.getString("com.google.android.gms.cast.framework.OPTIONS_PROVIDER_CLASS_NAME");
                if (string != null) {
                    return (d) Class.forName(string).asSubclass(d.class).getDeclaredConstructor(null).newInstance(null);
                }
                throw new IllegalStateException("The fully qualified name of the implementation of OptionsProvider must be provided as a metadata in the AndroidManifest.xml with key com.google.android.gms.cast.framework.OPTIONS_PROVIDER_CLASS_NAME.");
            } catch (ClassNotFoundException e10) {
                e = e10;
                throw new IllegalStateException("Failed to initialize CastContext.", e);
            } catch (IllegalAccessException e11) {
                e = e11;
                throw new IllegalStateException("Failed to initialize CastContext.", e);
            } catch (InstantiationException e12) {
                e = e12;
                throw new IllegalStateException("Failed to initialize CastContext.", e);
            } catch (NoSuchMethodException e13) {
                e = e13;
                throw new IllegalStateException("Failed to initialize CastContext.", e);
            } catch (NullPointerException e14) {
                e = e14;
                throw new IllegalStateException("Failed to initialize CastContext.", e);
            } catch (InvocationTargetException e15) {
                e = e15;
                throw new IllegalStateException("Failed to initialize CastContext.", e);
            }
        } catch (PackageManager.NameNotFoundException | ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | NullPointerException | InvocationTargetException e16) {
            e = e16;
        }
    }

    public final void a(@RecentlyNonNull c5.o oVar) throws IllegalStateException, NullPointerException {
        t7.g.b("Must be called from the main thread.");
        g gVar = this.f25574c;
        gVar.getClass();
        try {
            gVar.f25599a.v0(new g0(oVar));
        } catch (RemoteException unused) {
            g.f25598c.b("Unable to call %s on %s.", "addCastStateListener", u.class.getSimpleName());
        }
    }

    @RecentlyNonNull
    public final g b() throws IllegalStateException {
        t7.g.b("Must be called from the main thread.");
        return this.f25574c;
    }
}
