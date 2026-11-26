package com.applovin.impl.sdk;

import android.os.SystemClock;
import android.text.TextUtils;
import com.applovin.impl.f2;
import com.applovin.impl.f6;
import com.applovin.impl.h2;
import com.applovin.impl.i9;
import com.applovin.impl.j9;
import com.applovin.impl.k5;
import com.applovin.impl.r7;
import com.applovin.impl.s4;
import com.applovin.impl.sdk.ad.AppLovinAdImpl;
import com.applovin.impl.sdk.utils.CollectionUtils;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.u6;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinAdType;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.InputStream;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final File f8271b = new File(l.p().getFilesDir(), "al/persisted-ads");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final l f8272a;

    public static class a implements s4 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f8273a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final AppLovinAdType f8274b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final boolean f8275c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final long f8276d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final long f8277e;

        public a(String str, AppLovinAdType appLovinAdType, boolean z10, long j, long j10) {
            this.f8273a = str;
            this.f8274b = appLovinAdType;
            this.f8275c = z10;
            this.f8276d = j;
            this.f8277e = j10;
        }

        public static a a(com.applovin.impl.sdk.ad.b bVar) {
            return a(bVar, 0L, 0L);
        }

        public static a a(com.applovin.impl.sdk.ad.b bVar, long j, long j10) {
            if (bVar == null) {
                return null;
            }
            return new a(StringUtils.isValidString(bVar.getMediationServeId()) ? bVar.getMediationServeId() : UUID.randomUUID().toString(), bVar.getType(), bVar instanceof com.applovin.impl.sdk.ad.a, SystemClock.elapsedRealtime() + j, j10);
        }

        public static a a(JSONObject jSONObject, l lVar) {
            String string = JsonUtils.getString(jSONObject, "id", "");
            String string2 = JsonUtils.getString(jSONObject, "type", "");
            Boolean bool = JsonUtils.getBoolean(jSONObject, "is_ad_server_ad", null);
            long j = JsonUtils.getLong(jSONObject, "expiry_time_millis", 0L);
            long j10 = JsonUtils.getLong(jSONObject, "app_launch_timestamp", 0L);
            if (TextUtils.isEmpty(string) || TextUtils.isEmpty(string2) || bool == null) {
                return null;
            }
            return new a(string, AppLovinAdType.fromString(string2), bool.booleanValue(), j, j10);
        }

        @Override // com.applovin.impl.s4
        public JSONObject a() {
            JSONObject jSONObject = new JSONObject();
            JsonUtils.putString(jSONObject, "id", this.f8273a);
            JsonUtils.putString(jSONObject, "type", this.f8274b.toString());
            JsonUtils.putBoolean(jSONObject, "is_ad_server_ad", this.f8275c);
            JsonUtils.putLong(jSONObject, "expiry_time_millis", this.f8276d);
            JsonUtils.putLong(jSONObject, "app_launch_timestamp", this.f8277e);
            return jSONObject;
        }

        public boolean a(Object obj) {
            return obj instanceof a;
        }

        public long b() {
            return this.f8277e;
        }

        public long c() {
            return this.f8276d;
        }

        public String d() {
            return this.f8273a + "_" + this.f8274b;
        }

        public String e() {
            return this.f8273a;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            if (!aVar.a(this)) {
                return false;
            }
            String strE = e();
            String strE2 = aVar.e();
            if (strE != null ? !strE.equals(strE2) : strE2 != null) {
                return false;
            }
            AppLovinAdType appLovinAdTypeF = f();
            AppLovinAdType appLovinAdTypeF2 = aVar.f();
            return appLovinAdTypeF != null ? appLovinAdTypeF.equals(appLovinAdTypeF2) : appLovinAdTypeF2 == null;
        }

        public AppLovinAdType f() {
            return this.f8274b;
        }

        public boolean g() {
            return this.f8275c;
        }

        public int hashCode() {
            String strE = e();
            int iHashCode = strE == null ? 43 : strE.hashCode();
            AppLovinAdType appLovinAdTypeF = f();
            return ((iHashCode + 59) * 59) + (appLovinAdTypeF != null ? appLovinAdTypeF.hashCode() : 43);
        }

        public String toString() {
            return "AdPersistenceFileService.PersistedAdFilePath(id=" + e() + ", type=" + f() + ", isAdServerAd=" + g() + ", expiryTimeMillis=" + c() + ", appLaunchTimestamp=" + b() + ")";
        }
    }

    public interface b {
        void a(a aVar);
    }

    public interface c {
        void a(com.applovin.impl.sdk.ad.b bVar, String str);
    }

    public d(l lVar) {
        this.f8272a = lVar;
    }

    private File a(a aVar) {
        if (aVar == null) {
            return null;
        }
        return new File(f8271b.getAbsolutePath() + "/" + aVar.d());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(com.applovin.impl.sdk.ad.b bVar, b bVar2) {
        a aVarA = a.a(bVar, ((Long) this.f8272a.a(z4.f9013d1)).longValue(), l.o());
        File fileA = a(aVarA);
        if (fileA == null) {
            a("Could not persist incompatible ad", bVar, bVar2);
            return;
        }
        try {
            JSONObject jSONObjectA = bVar.a();
            if (jSONObjectA == null) {
                a("Could not serialize ad for persistence", bVar, bVar2);
                return;
            }
            if (this.f8272a.I().a((InputStream) new ByteArrayInputStream(jSONObjectA.toString().getBytes("UTF-8")), fileA, true)) {
                a(aVarA, bVar, bVar2);
            } else {
                a("Failed to write persisted ad to disk", bVar, bVar2);
            }
        } catch (Throwable th2) {
            a("Ad could not be persisted", bVar, bVar2);
            this.f8272a.E().a("AdPersistenceFileService", th2, CollectionUtils.map("error_message", "Ad could not be persisted"));
        }
    }

    private void a(a aVar, com.applovin.impl.sdk.ad.b bVar, b bVar2) {
        if (bVar2 == null) {
            return;
        }
        this.f8272a.Q();
        if (p.a()) {
            this.f8272a.Q().a("AdPersistenceFileService", "Ad was persisted successfully");
        }
        bVar2.a(aVar);
        this.f8272a.g().a(f2.V, bVar);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(File file, c cVar, a aVar) {
        String strF = this.f8272a.I().f(file);
        if (strF == null) {
            cVar.a(null, "Persisted ad could not be retrieved: Read failed");
            return;
        }
        try {
            JSONObject jSONObjectJsonObjectFromJsonString = JsonUtils.jsonObjectFromJsonString(strF, new JSONObject());
            JsonUtils.putBoolean(JsonUtils.getJSONObject(jSONObjectJsonObjectFromJsonString, "full_response", new JSONObject()), "is_persisted_ad", true);
            com.applovin.impl.sdk.ad.b bVarA = aVar.g() ? com.applovin.impl.sdk.ad.a.a(jSONObjectJsonObjectFromJsonString, this.f8272a) : r7.a(jSONObjectJsonObjectFromJsonString, this.f8272a);
            if (bVarA == null) {
                cVar.a(null, "Persisted ad could not be retrieved: Deserialization failed");
            } else {
                cVar.a(bVarA, null);
            }
        } catch (Throwable th2) {
            cVar.a(null, "Persisted ad could not be retrieved: Deserialization failed");
            this.f8272a.E().a("AdPersistenceFileService", th2, CollectionUtils.map("error_message", "Persisted ad could not be retrieved: Deserialization failed"));
        }
    }

    private void a(String str, com.applovin.impl.sdk.ad.b bVar, b bVar2) {
        if (bVar2 == null) {
            return;
        }
        this.f8272a.Q();
        if (p.a()) {
            this.f8272a.Q().a("AdPersistenceFileService", str);
        }
        bVar2.a(null);
        Map mapA = h2.a((AppLovinAdImpl) bVar);
        CollectionUtils.putStringIfValid("error_message", str, mapA);
        this.f8272a.g().d(f2.W, mapA);
    }

    private boolean b() {
        File file = f8271b;
        if (file.exists()) {
            return true;
        }
        return file.mkdir();
    }

    public void a() {
        File[] fileArrListFiles;
        File file = f8271b;
        if (file.exists() && (fileArrListFiles = file.listFiles()) != null) {
            for (File file2 : fileArrListFiles) {
                file2.delete();
            }
        }
    }

    public void a(a aVar, c cVar) {
        File fileA = a(aVar);
        if (fileA == null || !fileA.exists()) {
            cVar.a(null, "Persisted ad could not be retrieved: Retrieval failed");
        } else {
            this.f8272a.s0().a((k5) new u6(this.f8272a, "retrievePersistedAd", new i9(this, fileA, cVar, aVar, 2)), f6.b.OTHER);
        }
    }

    public void a(List list) {
        File[] fileArrListFiles = f8271b.listFiles();
        if (fileArrListFiles == null) {
            return;
        }
        boolean z10 = false;
        for (File file : fileArrListFiles) {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                if (((a) it.next()).d().equals(file.getName())) {
                    z10 = true;
                    break;
                }
            }
            if (!z10) {
                file.delete();
            }
        }
    }

    public void b(com.applovin.impl.sdk.ad.b bVar, b bVar2) {
        if (b()) {
            this.f8272a.s0().a((k5) new u6(this.f8272a, "persistAd", new j9(this, bVar, bVar2, 1)), f6.b.CACHING);
        } else {
            a("Ad Persistence directory could not be created", bVar, bVar2);
        }
    }

    public void b(a aVar) {
        File fileA = a(aVar);
        if (fileA != null) {
            fileA.delete();
        }
    }
}
