package xg;

import ag.g0;
import ag.h0;
import cc.n;
import cc.r;
import com.applovin.sdk.AppLovinEventParameters;
import dc.m;
import dc.s;
import dc.u;
import java.io.IOException;
import java.net.Proxy;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kg.f3;
import okhttp3.HttpUrl;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes4.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static String f36878a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static Integer f36879b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final OkHttpClient f36880c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static a f36881d;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f36882a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f36883b;

        public a(int i10, long j) {
            this.f36882a = i10;
            this.f36883b = j;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36884a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final List<String> f36885b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f36886c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f36887d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Integer f36888e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final Integer f36889f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final Map<String, String> f36890g;

        public b(String str, List list, String str2, String str3, Integer num, Integer num2, Map map, int i10) {
            str2 = (i10 & 4) != 0 ? null : str2;
            str3 = (i10 & 8) != 0 ? null : str3;
            num = (i10 & 16) != 0 ? null : num;
            num2 = (i10 & 32) != 0 ? null : num2;
            map = (i10 & 512) != 0 ? null : map;
            this.f36884a = str;
            this.f36885b = list;
            this.f36886c = str2;
            this.f36887d = str3;
            this.f36888e = num;
            this.f36889f = num2;
            this.f36890g = map;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36891a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36892b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Integer f36893c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f36894d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final Boolean f36895e;

        public static final class a {
            public static c a(JSONObject jSONObject) {
                if (jSONObject == null) {
                    return new c(null, null, null, null, null);
                }
                String strE = h0.E(jSONObject.optString("language"));
                String strE2 = h0.E(jSONObject.optString("filename"));
                int iOptInt = jSONObject.optInt("download_count", -1);
                Integer numValueOf = Integer.valueOf(iOptInt);
                if (iOptInt < 0) {
                    numValueOf = null;
                }
                String strE3 = h0.E(jSONObject.optString("release"));
                h0.E(jSONObject.optString("imdb_id"));
                jSONObject.optInt("season_number", -1);
                jSONObject.optInt("episode_number", -1);
                return new c(strE, strE2, numValueOf, strE3, jSONObject.has("ai_translated") ? Boolean.valueOf(jSONObject.optBoolean("ai_translated")) : null);
            }
        }

        public c(String str, String str2, Integer num, String str3, Boolean bool) {
            this.f36891a = str;
            this.f36892b = str2;
            this.f36893c = num;
            this.f36894d = str3;
            this.f36895e = bool;
        }
    }

    /* JADX INFO: renamed from: xg.d$d, reason: collision with other inner class name */
    public static final class C0392d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f36896a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f36897b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final c f36898c;

        public C0392d(String str, String str2, c cVar) {
            this.f36896a = str;
            this.f36897b = str2;
            this.f36898c = cVar;
        }
    }

    static {
        OkHttpClient.Builder builder = new OkHttpClient.Builder();
        Proxy proxy = bg.f.f4687i;
        if (proxy != null) {
            builder.proxy(proxy);
        }
        f36880c = builder.build();
    }

    public static boolean a() throws JSONException, IOException {
        String strC;
        String strC2;
        String strString;
        if (f36878a != null && f36879b != null) {
            n nVar = g0.f588c;
            if (((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000))) - f36879b.intValue() < ((int) (h0.r(1) / 1000))) {
                return true;
            }
        }
        if (!kg.a.f26504l || (strC = f3.f26620k0.c()) == null || (strC2 = f3.f26622l0.c()) == null) {
            return false;
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put(AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER, strC);
        jSONObject.put("password", strC2);
        Request requestBuild = new Request.Builder().url("https://api.opensubtitles.com/api/v1/login").addHeader("Api-Key", "Jm6YYJE5mDtcEPL1fGpsZTZfOYJG44gI").addHeader("User-Agent", "OttNav TV").post(RequestBody.Companion.create(jSONObject.toString(), MediaType.Companion.parse("application/json"))).build();
        n nVar2 = g0.f588c;
        Response responseExecute = f36880c.newCall(requestBuild).execute();
        try {
            ResponseBody responseBodyBody = responseExecute.body();
            if (responseBodyBody == null || (strString = responseBodyBody.string()) == null) {
                strString = "";
            }
            if (!responseExecute.isSuccessful()) {
                f36878a = null;
                f36879b = null;
                responseExecute.close();
                return false;
            }
            f36878a = new JSONObject(strString).optString("token");
            f36879b = Integer.valueOf((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000)));
            boolean z10 = f36878a != null;
            responseExecute.close();
            return z10;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(responseExecute, th2);
                throw th3;
            }
        }
    }

    public static boolean b() {
        return (!kg.a.f26504l || h0.E(f3.f26620k0.c()) == null || h0.E(f3.f26622l0.c()) == null) ? false : true;
    }

    /* JADX WARN: Code duplicated, block: B:74:0x019c  */
    public static List c(b bVar) throws IOException {
        String strString;
        String string;
        JSONArray jSONArrayOptJSONArray;
        JSONObject jSONObjectOptJSONObject;
        boolean z10 = kg.a.f26504l;
        u uVar = u.f21755a;
        if (!z10) {
            return uVar;
        }
        if (!a()) {
            n nVar = g0.f588c;
            return uVar;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String str = bVar.f36884a;
        if (str != null) {
            linkedHashMap.put("query", str);
        }
        List<String> list = bVar.f36885b;
        if (list != null) {
            if (list.isEmpty()) {
                list = null;
            }
            if (list != null) {
                linkedHashMap.put("languages", s.h0(list, ",", null, null, null, 62));
            }
        }
        String str2 = bVar.f36886c;
        if (str2 != null) {
            linkedHashMap.put("imdb_id", str2);
        }
        String str3 = bVar.f36887d;
        if (str3 != null) {
            linkedHashMap.put("tmdb_id", str3);
        }
        Integer num = bVar.f36888e;
        if (num != null) {
            linkedHashMap.put("season_number", String.valueOf(num.intValue()));
        }
        Integer num2 = bVar.f36889f;
        if (num2 != null) {
            linkedHashMap.put("episode_number", String.valueOf(num2.intValue()));
        }
        Map<String, String> map = bVar.f36890g;
        if (map != null) {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                linkedHashMap.put(entry.getKey(), entry.getValue());
            }
        }
        n nVar2 = g0.f588c;
        HttpUrl.Builder builderNewBuilder = HttpUrl.Companion.parse("https://api.opensubtitles.com/api/v1/subtitles").newBuilder();
        for (Map.Entry entry2 : linkedHashMap.entrySet()) {
            String str4 = (String) entry2.getKey();
            String str5 = (String) entry2.getValue();
            if (str5.length() > 0) {
                builderNewBuilder.addQueryParameter(str4, str5);
            }
        }
        Request requestBuild = new Request.Builder().url(builderNewBuilder.build()).addHeader("Api-Key", "Jm6YYJE5mDtcEPL1fGpsZTZfOYJG44gI").addHeader("User-Agent", "OttNav TV").addHeader("Authorization", "Bearer " + f36878a).get().build();
        n nVar3 = g0.f588c;
        Response responseExecute = f36880c.newCall(requestBuild).execute();
        try {
            ResponseBody responseBodyBody = responseExecute.body();
            if (responseBodyBody == null || (strString = responseBodyBody.string()) == null) {
                strString = "";
            }
            if (!responseExecute.isSuccessful()) {
                r rVar = r.f5602a;
                responseExecute.close();
                return uVar;
            }
            JSONArray jSONArrayOptJSONArray2 = new JSONObject(strString).optJSONArray("data");
            if (jSONArrayOptJSONArray2 == null) {
                responseExecute.close();
                return uVar;
            }
            uc.f fVarW = uc.j.w(0, jSONArrayOptJSONArray2.length());
            ArrayList arrayList = new ArrayList(m.O(fVarW));
            Iterator it = fVarW.iterator();
            while (((uc.e) it).f34761c) {
                JSONObject jSONObject = jSONArrayOptJSONArray2.getJSONObject(((uc.e) it).nextInt());
                JSONObject jSONObjectOptJSONObject2 = jSONObject.optJSONObject("attributes");
                if (jSONObjectOptJSONObject2 == null || (jSONArrayOptJSONArray = jSONObjectOptJSONObject2.optJSONArray("files")) == null || (jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(0)) == null) {
                    string = null;
                } else {
                    int iOptInt = jSONObjectOptJSONObject.optInt("file_id", -1);
                    Integer numValueOf = Integer.valueOf(iOptInt);
                    if (iOptInt <= 0) {
                        numValueOf = null;
                    }
                    if (numValueOf != null) {
                        string = numValueOf.toString();
                    } else {
                        string = null;
                    }
                }
                arrayList.add(new C0392d(jSONObject.optString("id"), string, c.a.a(jSONObjectOptJSONObject2)));
            }
            responseExecute.close();
            return arrayList;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(responseExecute, th2);
                throw th3;
            }
        }
    }
}
