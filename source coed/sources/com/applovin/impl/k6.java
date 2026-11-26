package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import com.applovin.impl.sdk.utils.StringUtils;
import com.applovin.sdk.AppLovinAdLoadListener;
import java.util.Iterator;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class k6 extends k5 {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final AppLovinAdLoadListener f7035g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final a f7036h;

    public static final class a extends v7 {
        public a(JSONObject jSONObject, JSONObject jSONObject2, com.applovin.impl.sdk.l lVar) {
            super(jSONObject, jSONObject2, lVar);
        }

        public void a(q8 q8Var) {
            if (q8Var == null) {
                throw new IllegalArgumentException("No aggregated vast response specified");
            }
            this.f8773b.add(q8Var);
        }
    }

    public static final class b extends k6 {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private final String f7037i;

        public b(String str, v7 v7Var, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
            super(v7Var, appLovinAdLoadListener, lVar);
            this.f7037i = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            q8 q8VarB = b(this.f7037i);
            if (q8VarB != null) {
                a(q8VarB);
                return;
            }
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.b(this.f7030b, "Unable to process XML: " + this.f7037i);
            }
            c(this.f7037i);
            a(w7.XML_PARSING);
        }
    }

    public static final class c extends k6 {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private final JSONObject f7038i;

        public c(v7 v7Var, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
            super(v7Var, appLovinAdLoadListener, lVar);
            this.f7038i = v7Var.b();
        }

        @Override // java.lang.Runnable
        public void run() {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Processing SDK JSON response...");
            }
            String string = JsonUtils.getString(this.f7038i, "xml", null);
            if (!StringUtils.isValidString(string)) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "No VAST response received.");
                }
                a(w7.NO_WRAPPER_RESPONSE);
            } else {
                if (string.length() >= ((Integer) this.f7029a.a(z4.U4)).intValue()) {
                    if (com.applovin.impl.sdk.p.a()) {
                        this.f7031c.b(this.f7030b, "VAST response is over max length");
                    }
                    a(w7.XML_PARSING);
                    return;
                }
                q8 q8VarB = b(string);
                if (q8VarB != null) {
                    a(q8VarB);
                    return;
                }
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "Unable to process XML: ".concat(string));
                }
                c(string);
                a(w7.XML_PARSING);
            }
        }
    }

    public static final class d extends k6 {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private final q8 f7039i;

        public d(q8 q8Var, v7 v7Var, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
            super(v7Var, appLovinAdLoadListener, lVar);
            if (q8Var == null) {
                throw new IllegalArgumentException("No response specified.");
            }
            if (v7Var == null) {
                throw new IllegalArgumentException("No context specified.");
            }
            if (appLovinAdLoadListener == null) {
                throw new IllegalArgumentException("No callback specified.");
            }
            this.f7039i = q8Var;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Processing VAST Wrapper response...");
            }
            a(this.f7039i);
        }
    }

    public k6(v7 v7Var, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        super("TaskProcessVastResponse", lVar);
        if (v7Var == null) {
            throw new IllegalArgumentException("No context specified.");
        }
        this.f7035g = appLovinAdLoadListener;
        this.f7036h = (a) v7Var;
    }

    public static k6 a(q8 q8Var, v7 v7Var, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        return new d(q8Var, v7Var, appLovinAdLoadListener, lVar);
    }

    public static k6 a(String str, JSONObject jSONObject, JSONObject jSONObject2, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        return new b(str, new a(jSONObject, jSONObject2, lVar), appLovinAdLoadListener, lVar);
    }

    public static k6 a(JSONObject jSONObject, JSONObject jSONObject2, AppLovinAdLoadListener appLovinAdLoadListener, com.applovin.impl.sdk.l lVar) {
        return new c(new a(jSONObject, jSONObject2, lVar), appLovinAdLoadListener, lVar);
    }

    public void a(q8 q8Var) {
        int iD = this.f7036h.d();
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.a(this.f7030b, "Finished parsing XML at depth " + iD);
        }
        this.f7036h.a(q8Var);
        if (!d8.b(q8Var)) {
            if (!d8.a(q8Var)) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.b(this.f7030b, "VAST response is an error");
                }
                a(w7.NO_WRAPPER_RESPONSE);
                return;
            } else {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f7031c.a(this.f7030b, "VAST response is inline. Rendering ad...");
                }
                this.f7029a.s0().a(new n6(this.f7036h, this.f7035g, this.f7029a));
                return;
            }
        }
        int iIntValue = ((Integer) this.f7029a.a(z4.V4)).intValue();
        if (iD < iIntValue) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "VAST response is wrapper. Resolving...");
            }
            this.f7029a.s0().a(new s6(this.f7036h, this.f7035g, this.f7029a));
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "Reached beyond max wrapper depth of " + iIntValue);
        }
        a(w7.WRAPPER_LIMIT_REACHED);
    }

    public void a(w7 w7Var) {
        if (com.applovin.impl.sdk.p.a()) {
            this.f7031c.b(this.f7030b, "Failed to process VAST response due to VAST error code " + w7Var);
        }
        d8.a(this.f7036h, this.f7035g, w7Var, -6, this.f7029a);
    }

    public q8 b(String str) {
        try {
            return r8.a(str, this.f7029a);
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f7031c.a(this.f7030b, "Failed to process VAST response", th2);
            }
            a(w7.XML_PARSING);
            this.f7029a.E().a(this.f7030b, th2);
            return null;
        }
    }

    public void c(String str) {
        if (str == null) {
            return;
        }
        Iterator<String> it = StringUtils.getRegexMatches(StringUtils.match(str, (String) this.f7029a.a(z4.f9106n5)), 1).iterator();
        while (it.hasNext()) {
            q8 q8VarB = b("<VAST>" + it.next() + "</VAST>");
            if (q8VarB != null) {
                this.f7036h.a(q8VarB);
            }
        }
    }
}
