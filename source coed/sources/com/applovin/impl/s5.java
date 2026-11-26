package com.applovin.impl;

import android.text.TextUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinErrorCodes;
import com.applovin.sdk.AppLovinPostbackListener;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class s5 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final com.applovin.impl.sdk.network.e f8091g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final AppLovinPostbackListener f8092h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final f6.b f8093i;

    public class a implements AppLovinPostbackListener {
        public a() {
        }

        @Override // com.applovin.sdk.AppLovinPostbackListener
        public void onPostbackFailure(String str, int i10) {
            s5.this.e();
        }

        @Override // com.applovin.sdk.AppLovinPostbackListener
        public void onPostbackSuccess(String str) {
            if (s5.this.f8092h != null) {
                s5.this.f8092h.onPostbackSuccess(s5.this.f8091g.f());
            }
        }
    }

    public class b extends o6 {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        final String f8095n;

        public b(com.applovin.impl.sdk.network.a aVar, com.applovin.impl.sdk.l lVar) {
            super(aVar, lVar);
            this.f8095n = s5.this.f8091g.f();
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, int i10, String str2, Object obj) {
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVar = this.f7031c;
                String str3 = this.f7030b;
                StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Failed to dispatch postback. Error code: ", " URL: ");
                sbB.append(this.f8095n);
                pVar.b(str3, sbB.toString());
            }
            if (s5.this.f8092h != null) {
                s5.this.f8092h.onPostbackFailure(this.f8095n, i10);
            }
            if (s5.this.f8091g.t()) {
                this.f7029a.u().a(s5.this.f8091g.s(), this.f8095n, i10, obj, str2, false);
            }
        }

        @Override // com.applovin.impl.o6, com.applovin.impl.r0.e
        public void a(String str, Object obj, int i10) {
            if (obj instanceof String) {
                for (String str2 : this.f7029a.c(z4.f9057i0)) {
                    if (str2.startsWith(str2)) {
                        String str3 = (String) obj;
                        if (TextUtils.isEmpty(str3)) {
                            continue;
                        } else {
                            try {
                                JSONObject jSONObject = new JSONObject(str3);
                                s0.c(jSONObject, this.f7029a);
                                s0.b(jSONObject, this.f7029a);
                                s0.a(jSONObject, this.f7029a);
                                break;
                            } catch (JSONException unused) {
                            }
                        }
                    }
                }
            }
            if (s5.this.f8092h != null) {
                s5.this.f8092h.onPostbackSuccess(this.f8095n);
            }
            if (s5.this.f8091g.t()) {
                this.f7029a.u().a(s5.this.f8091g.s(), this.f8095n, i10, obj, null, true);
            }
        }
    }

    public s5(com.applovin.impl.sdk.network.e eVar, f6.b bVar, com.applovin.impl.sdk.l lVar, AppLovinPostbackListener appLovinPostbackListener) {
        super("TaskDispatchPostback", lVar);
        if (eVar == null) {
            throw new IllegalArgumentException("No request specified");
        }
        this.f8091g = eVar;
        this.f8092h = appLovinPostbackListener;
        this.f8093i = bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        b bVar = new b(this.f8091g, b());
        bVar.a(this.f8093i);
        b().s0().a(bVar);
    }

    @Override // java.lang.Runnable
    public void run() {
        if (StringUtils.isValidString(this.f8091g.f())) {
            if (this.f8091g.u()) {
                b().z0().a(this.f8091g, new a());
                return;
            } else {
                e();
                return;
            }
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.d(this.f7030b, "Requested URL is not valid; nothing to do...");
        }
        AppLovinPostbackListener appLovinPostbackListener = this.f8092h;
        if (appLovinPostbackListener != null) {
            appLovinPostbackListener.onPostbackFailure(this.f8091g.f(), AppLovinErrorCodes.INVALID_URL);
        }
    }
}
