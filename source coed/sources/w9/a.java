package w9;

import android.content.Context;
import android.provider.Settings;
import android.util.Log;
import ea.d;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class a implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f36178a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f36179b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f36180c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d f36181d;

    public a(d dVar, Context context, String str, boolean z10) {
        this.f36178a = context;
        this.f36179b = str;
        this.f36180c = z10;
        this.f36181d = dVar;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0069  */
    /* JADX WARN: Code duplicated, block: B:26:0x008d  */
    /* JADX WARN: Code duplicated, block: B:28:0x009c  */
    /* JADX WARN: Code duplicated, block: B:36:0x00ca  */
    /* JADX WARN: Code duplicated, block: B:48:0x0058 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // java.util.concurrent.Callable
    public final Object call() throws Throwable {
        String string;
        long jCurrentTimeMillis;
        long j;
        long j10;
        boolean z10 = this.f36180c;
        String str = this.f36179b;
        d dVar = this.f36181d;
        Context context = this.f36178a;
        if (z10) {
            Log.i("HomeCountryImpl", "force homeCountry");
            a4.b.c(dVar, context, str);
            return null;
        }
        String string2 = z9.a.a(context).f37389a;
        long j11 = 47839000;
        if (string2 != null) {
            Log.i("HomeCountryImpl", "homeCountry from cache");
            long jCurrentTimeMillis2 = System.currentTimeMillis();
            long j12 = z9.a.a(context).f37390b;
            z9.a aVarA = z9.a.a(context);
            aVarA.getClass();
            try {
                j10 = aVarA.f37391c.getLong("effectiveduration", 47839000L);
            } catch (Exception unused) {
                j10 = 47839000;
            }
            if (jCurrentTimeMillis2 - j12 < j10) {
                Log.i("HomeCountryImpl", "current homeCountry is valid");
            } else {
                try {
                    string2 = Settings.Secure.getString(context.getContentResolver(), "appgallery_service_homecountry");
                } catch (Exception unused2) {
                    Log.e("HomeCountryImpl", "getHomeCountryBySettings exception");
                    string2 = null;
                }
                if (string2 != null) {
                    string = z9.a.a(context).f37391c.getString("homeCountryInProvider", null);
                    if (string != null) {
                        Log.i("HomeCountryImpl", "homeCountry from sp");
                        jCurrentTimeMillis = System.currentTimeMillis();
                        z9.a aVarA2 = z9.a.a(context);
                        aVarA2.getClass();
                        j = 0;
                        try {
                            j = aVarA2.f37391c.getLong("providerUpdateTime", 0L);
                        } catch (Exception unused3) {
                        }
                        z9.a aVarA3 = z9.a.a(context);
                        aVarA3.getClass();
                        try {
                            j11 = aVarA3.f37391c.getLong("effectiveduration", 47839000L);
                        } catch (Exception unused4) {
                        }
                        if (jCurrentTimeMillis - j < j11) {
                            Log.i("HomeCountryImpl", "current homeCountry is valid");
                            dVar.b(string);
                            return null;
                        }
                    }
                    a4.b.c(dVar, context, str);
                    return null;
                }
                Log.i("HomeCountryImpl", "homeCountry from settings");
                try {
                    context.getContentResolver().registerContentObserver(Settings.Secure.getUriFor("appgallery_service_homecountry"), false, new b(context));
                } catch (Exception unused5) {
                    Log.e("HomeCountryImpl", "registerHomeCountryObserver exception");
                }
                z9.a.a(context).d(string2);
            }
        } else {
            string2 = Settings.Secure.getString(context.getContentResolver(), "appgallery_service_homecountry");
            if (string2 != null) {
                string = z9.a.a(context).f37391c.getString("homeCountryInProvider", null);
                if (string != null) {
                    Log.i("HomeCountryImpl", "homeCountry from sp");
                    jCurrentTimeMillis = System.currentTimeMillis();
                    z9.a aVarA4 = z9.a.a(context);
                    aVarA4.getClass();
                    j = 0;
                    j = aVarA4.f37391c.getLong("providerUpdateTime", 0L);
                    z9.a aVarA5 = z9.a.a(context);
                    aVarA5.getClass();
                    j11 = aVarA5.f37391c.getLong("effectiveduration", 47839000L);
                    if (jCurrentTimeMillis - j < j11) {
                        Log.i("HomeCountryImpl", "current homeCountry is valid");
                        dVar.b(string);
                        return null;
                    }
                }
                a4.b.c(dVar, context, str);
                return null;
            }
            Log.i("HomeCountryImpl", "homeCountry from settings");
            context.getContentResolver().registerContentObserver(Settings.Secure.getUriFor("appgallery_service_homecountry"), false, new b(context));
            z9.a.a(context).d(string2);
        }
        dVar.b(string2);
        return null;
    }
}
