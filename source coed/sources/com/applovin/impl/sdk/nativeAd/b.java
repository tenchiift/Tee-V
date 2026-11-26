package com.applovin.impl.sdk.nativeAd;

import a0.g;
import android.net.Uri;
import android.text.TextUtils;
import android.webkit.URLUtil;
import androidx.appcompat.app.q;
import androidx.mediarouter.media.x;
import com.applovin.impl.f6;
import com.applovin.impl.k5;
import com.applovin.impl.k6;
import com.applovin.impl.q7;
import com.applovin.impl.r7;
import com.applovin.impl.sdk.AppLovinError;
import com.applovin.impl.sdk.b0;
import com.applovin.impl.sdk.l;
import com.applovin.impl.sdk.p;
import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.impl.z4;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdLoadListener;
import com.applovin.sdk.AppLovinSdkUtils;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentTemplateRecord;
import com.unity3d.services.core.device.MimeTypes;
import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class b extends k5 implements a.InterfaceC0077a, AppLovinAdLoadListener {
    private final List A;
    private final List B;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final JSONObject f8429g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final JSONObject f8430h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final AppLovinNativeAdLoadListener f8431i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private String f8432k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private String f8433l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Double f8434m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f8435n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private Uri f8436o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Uri f8437p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private r7 f8438q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private Uri f8439r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private Uri f8440s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private Uri f8441t;
    private Uri u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private final List f8442v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private final List f8443w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private final List f8444x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private final List f8445y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private final List f8446z;

    public b(JSONObject jSONObject, JSONObject jSONObject2, AppLovinNativeAdLoadListener appLovinNativeAdLoadListener, l lVar) {
        super("TaskRenderNativeAd", lVar);
        this.j = "";
        this.f8432k = "";
        this.f8433l = "";
        this.f8434m = null;
        this.f8435n = "";
        this.f8436o = null;
        this.f8437p = null;
        this.f8439r = null;
        this.f8440s = null;
        this.f8441t = null;
        this.u = null;
        this.f8442v = new ArrayList();
        this.f8443w = new ArrayList();
        this.f8444x = new ArrayList();
        this.f8445y = new ArrayList();
        this.f8446z = new ArrayList();
        this.A = new ArrayList();
        this.B = new ArrayList();
        this.f8429g = jSONObject;
        this.f8430h = jSONObject2;
        this.f8431i = appLovinNativeAdLoadListener;
    }

    private void a(JSONObject jSONObject) {
        if (jSONObject == null) {
            return;
        }
        String string = JsonUtils.getString(jSONObject, "url", null);
        if (StringUtils.isValidString(string)) {
            this.f8441t = Uri.parse(string);
            if (p.a()) {
                this.f7031c.a(this.f7030b, "Processed click destination URL: " + this.f8441t);
            }
        }
        String string2 = JsonUtils.getString(jSONObject, "fallback", null);
        if (StringUtils.isValidString(string2)) {
            this.u = Uri.parse(string2);
            if (p.a()) {
                this.f7031c.a(this.f7030b, "Processed click destination backup URL: " + this.u);
            }
        }
        JSONArray jSONArray = JsonUtils.getJSONArray(jSONObject, "clicktrackers", null);
        if (jSONArray != null) {
            if (!JsonUtils.getBoolean(this.f8429g, "use_requests_for_native_ad_click_postbacks", (Boolean) this.f7029a.a(z4.S2)).booleanValue()) {
                try {
                    this.f8442v.addAll(JsonUtils.toList(jSONArray));
                    if (p.a()) {
                        this.f7031c.a(this.f7030b, "Processed click tracking URLs: " + this.f8442v);
                        return;
                    }
                    return;
                } catch (Throwable th2) {
                    if (p.a()) {
                        this.f7031c.a(this.f7030b, "Failed to render click tracking URLs", th2);
                        return;
                    }
                    return;
                }
            }
            for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                Object objectAtIndex = JsonUtils.getObjectAtIndex(jSONArray, i10, null);
                if (objectAtIndex instanceof String) {
                    String str = (String) objectAtIndex;
                    if (!TextUtils.isEmpty(str)) {
                        this.f8444x.add(new com.applovin.impl.sdk.network.e.a(this.f7029a).b(str).b(false).a(false).h(f()).a());
                    }
                }
            }
            if (p.a()) {
                this.f7031c.a(this.f7030b, "Processed click tracking requests: " + this.f8444x);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void b(AppLovinNativeAdImpl appLovinNativeAdImpl) {
        if (p.a()) {
            this.f7031c.a(this.f7030b, "Preparing native ad view components...");
        }
        if (p.a()) {
            this.f7031c.a(this.f7030b, "Successfully prepared native ad view components");
        }
        appLovinNativeAdImpl.getAdEventTracker().h();
        AppLovinNativeAdLoadListener appLovinNativeAdLoadListener = this.f8431i;
    }

    private void b(String str) {
        this.f8431i.onNativeAdLoadFailed(new AppLovinError(-6, str));
    }

    private void c(AppLovinNativeAdImpl appLovinNativeAdImpl) {
        AppLovinSdkUtils.runOnUiThread(new b0(1, this, appLovinNativeAdImpl));
    }

    private void e() {
        AppLovinNativeAdImpl appLovinNativeAdImplBuild = new AppLovinNativeAdImpl.Builder(JsonUtils.shallowCopy(this.f8429g), JsonUtils.shallowCopy(this.f8430h), this.f7029a).setTitle(this.j).setAdvertiser(this.f8432k).setBody(this.f8433l).setCallToAction(this.f8435n).setStarRating(this.f8434m).setIconUri(this.f8436o).setMainImageUri(this.f8437p).setPrivacyIconUri(this.f8439r).setVastAd(this.f8438q).setPrivacyDestinationUri(this.f8440s).setClickDestinationUri(this.f8441t).setClickDestinationBackupUri(this.u).setClickTrackingUrls(this.f8442v).setJsTrackers(this.f8443w).setClickTrackingRequests(this.f8444x).setImpressionRequests(this.f8445y).setViewableMRC50Requests(this.f8446z).setViewableMRC100Requests(this.A).setViewableVideo50Requests(this.B).build();
        appLovinNativeAdImplBuild.getAdEventTracker().e();
        if (p.a()) {
            this.f7031c.a(this.f7030b, "Starting cache task for type: " + appLovinNativeAdImplBuild.getType() + "...");
        }
        this.f7029a.s0().a((k5) new a(appLovinNativeAdImplBuild, this.f7029a, this), f6.b.CORE);
    }

    private boolean f() {
        return JsonUtils.getBoolean(this.f8429g, "fire_native_ad_postbacks_from_webview", (Boolean) this.f7029a.a(z4.R2)).booleanValue();
    }

    @Override // com.applovin.impl.sdk.nativeAd.a.InterfaceC0077a
    public void a(AppLovinNativeAdImpl appLovinNativeAdImpl) {
        if (p.a()) {
            this.f7031c.a(this.f7030b, "Successfully cached and loaded ad");
        }
        c(appLovinNativeAdImpl);
    }

    @Override // com.applovin.sdk.AppLovinAdLoadListener
    public void adReceived(AppLovinAd appLovinAd) {
        if (p.a()) {
            this.f7031c.a(this.f7030b, "VAST ad rendered successfully");
        }
        this.f8438q = (r7) appLovinAd;
        e();
    }

    @Override // com.applovin.sdk.AppLovinAdLoadListener
    public void failedToReceiveAd(int i10) {
        if (p.a()) {
            this.f7031c.b(this.f7030b, "VAST ad failed to render");
        }
        e();
    }

    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v7, types: [java.lang.String, org.json.JSONObject] */
    /* JADX WARN: Type inference failed for: r3v9 */
    @Override // java.lang.Runnable
    public void run() {
        ?? r10 = 0;
        String string = JsonUtils.getString(this.f8429g, "privacy_icon_url", null);
        if (URLUtil.isValidUrl(string)) {
            this.f8439r = Uri.parse(string);
        }
        String string2 = JsonUtils.getString(this.f8429g, "privacy_url", null);
        if (URLUtil.isValidUrl(string2)) {
            this.f8440s = Uri.parse(string2);
        }
        JSONObject jSONObject = JsonUtils.getJSONObject(this.f8429g, "ortb_response", (JSONObject) null);
        if (jSONObject == null || jSONObject.length() == 0) {
            if (p.a()) {
                this.f7031c.b(this.f7030b, "No oRtb response provided: " + this.f8429g);
            }
            b("No oRtb response provided");
            return;
        }
        String string3 = JsonUtils.getString(jSONObject, "version", null);
        JSONObject jSONObject2 = JsonUtils.getJSONObject(jSONObject, "value", (JSONObject) null);
        if (p.a()) {
            g.g("Rendering native ad for oRTB version: ", string3, this.f7031c, this.f7030b);
        }
        JSONObject jSONObject3 = JsonUtils.getJSONObject(jSONObject2, "native", jSONObject2);
        a(JsonUtils.getJSONObject(jSONObject3, "link", (JSONObject) null));
        JSONArray jSONArray = JsonUtils.getJSONArray(jSONObject3, ContentTemplateRecord.ASSETS, null);
        if (jSONArray == null || jSONArray.length() == 0) {
            if (p.a()) {
                this.f7031c.b(this.f7030b, "Unable to retrieve assets - failing ad load: " + this.f8429g);
            }
            b("Unable to retrieve assets");
            return;
        }
        String str = "";
        for (int i10 = 0; i10 < jSONArray.length(); i10++) {
            JSONObject jSONObject4 = JsonUtils.getJSONObject(jSONArray, i10, (JSONObject) null);
            if (jSONObject4.has(w.ck)) {
                this.j = JsonUtils.getString(JsonUtils.getJSONObject(jSONObject4, w.ck, (JSONObject) null), "text", null);
                if (p.a()) {
                    q.f(new StringBuilder("Processed title: "), this.j, this.f7031c, this.f7030b);
                }
            } else if (jSONObject4.has("link")) {
                a(JsonUtils.getJSONObject(jSONObject4, "link", (JSONObject) null));
            } else if (jSONObject4.has("img")) {
                int i11 = JsonUtils.getInt(jSONObject4, "id", -1);
                JSONObject jSONObject5 = JsonUtils.getJSONObject(jSONObject4, "img", (JSONObject) null);
                int i12 = JsonUtils.getInt(jSONObject5, "type", -1);
                String string4 = JsonUtils.getString(jSONObject5, "url", null);
                if (i12 == 1 || 3 == i11) {
                    this.f8436o = Uri.parse(string4);
                    if (p.a()) {
                        this.f7031c.a(this.f7030b, "Processed icon URL: " + this.f8436o);
                    }
                } else if (i12 == 3 || 2 == i11) {
                    this.f8437p = Uri.parse(string4);
                    if (p.a()) {
                        this.f7031c.a(this.f7030b, "Processed main image URL: " + this.f8437p);
                    }
                } else {
                    if (p.a()) {
                        this.f7031c.k(this.f7030b, "Unrecognized image: " + jSONObject4);
                    }
                    int i13 = JsonUtils.getInt(jSONObject5, "w", -1);
                    int i14 = JsonUtils.getInt(jSONObject5, "h", -1);
                    if (i13 <= 0 || i14 <= 0) {
                        if (p.a()) {
                            this.f7031c.k(this.f7030b, "Skipping...");
                        }
                    } else if (i13 / i14 > 1.0d) {
                        if (p.a()) {
                            this.f7031c.a(this.f7030b, x.c("Inferring main image from ", i13, "x", i14, "..."));
                        }
                        this.f8437p = Uri.parse(string4);
                    } else {
                        if (p.a()) {
                            this.f7031c.a(this.f7030b, x.c("Inferring icon image from ", i13, "x", i14, "..."));
                        }
                        this.f8436o = Uri.parse(string4);
                    }
                }
            } else if (jSONObject4.has(MimeTypes.BASE_TYPE_VIDEO)) {
                String string5 = JsonUtils.getString(JsonUtils.getJSONObject(jSONObject4, MimeTypes.BASE_TYPE_VIDEO, (JSONObject) null), "vasttag", null);
                if (StringUtils.isValidString(string5)) {
                    if (p.a()) {
                        this.f7031c.a(this.f7030b, "Processed VAST video");
                    }
                } else if (p.a()) {
                    this.f7031c.k(this.f7030b, "Ignoring invalid \"vasttag\" for video: " + jSONObject4);
                }
                str = string5;
            } else if (jSONObject4.has("data")) {
                int i15 = JsonUtils.getInt(jSONObject4, "id", -1);
                JSONObject jSONObject6 = JsonUtils.getJSONObject(jSONObject4, "data", (JSONObject) null);
                int i16 = JsonUtils.getInt(jSONObject6, "type", -1);
                String string6 = JsonUtils.getString(jSONObject6, "value", null);
                if (i16 == 1 || i15 == 8) {
                    this.f8432k = string6;
                    if (p.a()) {
                        q.f(new StringBuilder("Processed advertiser: "), this.f8432k, this.f7031c, this.f7030b);
                    }
                } else if (i16 == 2 || i15 == 4) {
                    this.f8433l = string6;
                    if (p.a()) {
                        q.f(new StringBuilder("Processed body: "), this.f8433l, this.f7031c, this.f7030b);
                    }
                } else if (i16 == 12 || i15 == 5) {
                    this.f8435n = string6;
                    if (p.a()) {
                        q.f(new StringBuilder("Processed cta: "), this.f8435n, this.f7031c, this.f7030b);
                    }
                } else if (i16 == 3 || i15 == 6) {
                    double dA = q7.a(string6, -1.0d);
                    if (dA != -1.0d) {
                        this.f8434m = Double.valueOf(dA);
                        if (p.a()) {
                            this.f7031c.a(this.f7030b, "Processed star rating: " + this.f8434m);
                        }
                    } else if (p.a()) {
                        g.g("Received invalid star rating: ", string6, this.f7031c, this.f7030b);
                    }
                } else if (p.a()) {
                    this.f7031c.k(this.f7030b, "Skipping unsupported data: " + jSONObject4);
                }
            } else if (p.a()) {
                this.f7031c.b(this.f7030b, "Unsupported asset object: " + jSONObject4);
            }
        }
        String string7 = JsonUtils.getString(jSONObject3, "jstracker", null);
        if (StringUtils.isValidString(string7)) {
            this.f8443w.add(string7);
            if (p.a()) {
                g.g("Processed jstracker: ", string7, this.f7031c, this.f7030b);
            }
        }
        JSONArray jSONArray2 = JsonUtils.getJSONArray(jSONObject3, "imptrackers", null);
        if (jSONArray2 != null) {
            for (int i17 = 0; i17 < jSONArray2.length(); i17++) {
                Object objectAtIndex = JsonUtils.getObjectAtIndex(jSONArray2, i17, null);
                if (objectAtIndex instanceof String) {
                    String str2 = (String) objectAtIndex;
                    if (!TextUtils.isEmpty(str2)) {
                        this.f8445y.add(new com.applovin.impl.sdk.network.e.a(this.f7029a).b(str2).b(false).a(false).h(f()).a());
                        if (p.a()) {
                            this.f7031c.a(this.f7030b, "Processed imptracker URL: ".concat(str2));
                        }
                    }
                }
            }
        }
        JSONArray jSONArray3 = JsonUtils.getJSONArray(jSONObject3, "eventtrackers", null);
        if (jSONArray3 != null) {
            int i18 = 0;
            while (i18 < jSONArray3.length()) {
                JSONObject jSONObject7 = JsonUtils.getJSONObject(jSONArray3, i18, (JSONObject) r10);
                int i19 = JsonUtils.getInt(jSONObject7, fv.j, -1);
                int i20 = JsonUtils.getInt(jSONObject7, "method", -1);
                String string8 = JsonUtils.getString(jSONObject7, "url", r10);
                if (!TextUtils.isEmpty(string8)) {
                    if (i20 == 1 || i20 == 2) {
                        if (i20 == 2 && string8.startsWith("<script")) {
                            this.f8443w.add(string8);
                        } else {
                            com.applovin.impl.sdk.network.e eVarB = new com.applovin.impl.sdk.network.e.a(this.f7029a).b(string8).b(false).a(false).h(f() || i20 == 2).a();
                            if (i19 == 1) {
                                this.f8445y.add(eVarB);
                                if (p.a()) {
                                    g.g("Processed impression URL: ", string8, this.f7031c, this.f7030b);
                                }
                            } else if (i19 == 2) {
                                this.f8446z.add(eVarB);
                                if (p.a()) {
                                    g.g("Processed viewable MRC50 URL: ", string8, this.f7031c, this.f7030b);
                                }
                            } else if (i19 == 3) {
                                this.A.add(eVarB);
                                if (p.a()) {
                                    g.g("Processed viewable MRC100 URL: ", string8, this.f7031c, this.f7030b);
                                }
                            } else if (i19 == 4) {
                                this.B.add(eVarB);
                                if (p.a()) {
                                    g.g("Processed viewable video 50 URL: ", string8, this.f7031c, this.f7030b);
                                }
                            } else if (i19 == 555) {
                                if (p.a()) {
                                    g.g("Ignoring processing of OMID URL: ", string8, this.f7031c, this.f7030b);
                                }
                            } else if (p.a()) {
                                this.f7031c.b(this.f7030b, "Unsupported event tracker: " + jSONObject7);
                            }
                        }
                    } else if (p.a()) {
                        this.f7031c.b(this.f7030b, "Unsupported method for event tracker: " + jSONObject7);
                    }
                }
                i18++;
                r10 = 0;
            }
        }
        if (!StringUtils.isValidString(str)) {
            e();
            return;
        }
        if (p.a()) {
            this.f7031c.a(this.f7030b, "Processing VAST video...");
        }
        this.f7029a.s0().a(k6.a(str, JsonUtils.shallowCopy(this.f8429g), JsonUtils.shallowCopy(this.f8430h), this, this.f7029a));
    }
}
