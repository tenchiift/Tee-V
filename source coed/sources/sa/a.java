package sa;

import android.app.UiModeManager;
import android.os.Build;
import android.webkit.WebView;
import b5.i;
import com.huawei.openalliance.ad.constant.av;
import com.unity3d.ads.core.domain.HandleInvocationsFromAdViewer;
import com.unity3d.services.UnityAdsConstants;
import j$.util.DesugarCollections;
import java.util.Date;
import java.util.Iterator;
import oa.k;
import oa.l;
import org.json.JSONArray;
import org.json.JSONObject;
import qa.f;
import qa.g;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f32634a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public wa.b f32635b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public oa.a f32636c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public EnumC0342a f32637d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f32638e;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: renamed from: sa.a$a, reason: collision with other inner class name */
    public static final class EnumC0342a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final EnumC0342a f32639a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final EnumC0342a f32640b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final EnumC0342a f32641c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final /* synthetic */ EnumC0342a[] f32642d;

        static {
            EnumC0342a enumC0342a = new EnumC0342a("AD_STATE_IDLE", 0);
            f32639a = enumC0342a;
            EnumC0342a enumC0342a2 = new EnumC0342a("AD_STATE_VISIBLE", 1);
            f32640b = enumC0342a2;
            EnumC0342a enumC0342a3 = new EnumC0342a("AD_STATE_NOTVISIBLE", 2);
            f32641c = enumC0342a3;
            f32642d = new EnumC0342a[]{enumC0342a, enumC0342a2, enumC0342a3};
        }

        public EnumC0342a() {
            throw null;
        }

        public static EnumC0342a valueOf(String str) {
            return (EnumC0342a) Enum.valueOf(EnumC0342a.class, str);
        }

        public static EnumC0342a[] values() {
            return (EnumC0342a[]) f32642d.clone();
        }
    }

    public a(String str) {
        d();
        this.f32634a = str;
        this.f32635b = new wa.b(null);
    }

    public final void a(Date date) {
        if (date == null) {
            return;
        }
        JSONObject jSONObject = new JSONObject();
        ta.a.b(jSONObject, "timestamp", Long.valueOf(date.getTime()));
        g.f31619a.a(f(), "setLastActivity", jSONObject);
    }

    public void b(l lVar, oa.d dVar) {
        c(lVar, dVar, null);
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0063  */
    public final void c(l lVar, oa.d dVar, JSONObject jSONObject) {
        char c10;
        String str;
        String str2 = lVar.f29794h;
        JSONObject jSONObject2 = new JSONObject();
        ta.a.b(jSONObject2, "environment", "app");
        ta.a.b(jSONObject2, "adSessionType", dVar.f29758g);
        JSONObject jSONObject3 = new JSONObject();
        ta.a.b(jSONObject3, av.f13202e, Build.MANUFACTURER + "; " + Build.MODEL);
        ta.a.b(jSONObject3, "osVersion", Integer.toString(Build.VERSION.SDK_INT));
        ta.a.b(jSONObject3, "os", "Android");
        ta.a.b(jSONObject2, "deviceInfo", jSONObject3);
        UiModeManager uiModeManager = i.f4488b;
        if (uiModeManager == null) {
            c10 = 3;
        } else {
            int currentModeType = uiModeManager.getCurrentModeType();
            if (currentModeType == 1) {
                c10 = 2;
            } else if (currentModeType != 4) {
                c10 = 3;
            } else {
                c10 = 1;
            }
        }
        if (c10 == 1) {
            str = "ctv";
        } else if (c10 == 2) {
            str = "mobile";
        } else {
            if (c10 != 3) {
                throw null;
            }
            str = "other";
        }
        ta.a.b(jSONObject2, "deviceCategory", str);
        JSONArray jSONArray = new JSONArray();
        jSONArray.put("clid");
        jSONArray.put("vlid");
        ta.a.b(jSONObject2, "supports", jSONArray);
        JSONObject jSONObject4 = new JSONObject();
        dVar.f29752a.getClass();
        ta.a.b(jSONObject4, HandleInvocationsFromAdViewer.KEY_OM_PARTNER, UnityAdsConstants.OpenMeasurement.OM_PARTNER_NAME);
        ta.a.b(jSONObject4, HandleInvocationsFromAdViewer.KEY_OM_PARTNER_VERSION, "4.17.0");
        ta.a.b(jSONObject2, "omidNativeInfo", jSONObject4);
        JSONObject jSONObject5 = new JSONObject();
        ta.a.b(jSONObject5, "libraryVersion", "1.4.9-Unity3d");
        ta.a.b(jSONObject5, "appId", f.f31617b.f31618a.getApplicationContext().getPackageName());
        ta.a.b(jSONObject2, "app", jSONObject5);
        String str3 = dVar.f29757f;
        if (str3 != null) {
            ta.a.b(jSONObject2, "contentUrl", str3);
        }
        String str4 = dVar.f29756e;
        if (str4 != null) {
            ta.a.b(jSONObject2, "customReferenceData", str4);
        }
        JSONObject jSONObject6 = new JSONObject();
        Iterator it = DesugarCollections.unmodifiableList(dVar.f29754c).iterator();
        while (it.hasNext()) {
            ((k) it.next()).getClass();
            ta.a.b(jSONObject6, null, null);
        }
        g.f31619a.a(f(), "startSession", str2, jSONObject2, jSONObject6, jSONObject);
    }

    public final void d() {
        this.f32638e = System.nanoTime();
        this.f32637d = EnumC0342a.f32639a;
    }

    public void e() {
        this.f32635b.clear();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final WebView f() {
        return (WebView) this.f32635b.get();
    }

    public void g() {
    }
}
