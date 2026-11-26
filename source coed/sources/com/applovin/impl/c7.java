package com.applovin.impl;

import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import com.applovin.impl.sdk.utils.StringUtils;

/* JADX INFO: loaded from: classes.dex */
public class c7 implements SharedPreferences.OnSharedPreferenceChangeListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6368a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final SharedPreferences f6369b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Integer f6370c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Integer f6371d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Integer f6372e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f6373f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f6374g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f6375h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f6376i;
    private String j;

    public c7(com.applovin.impl.sdk.l lVar) {
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(com.applovin.impl.sdk.l.p());
        this.f6369b = defaultSharedPreferences;
        this.f6368a = lVar;
        defaultSharedPreferences.registerOnSharedPreferenceChangeListener(this);
        this.f6370c = a(b5.u.a());
        this.f6371d = a(b5.f6266v.a());
        this.f6372e = h();
        this.f6373f = (String) c5.a(b5.f6268x, (Object) null, defaultSharedPreferences, false);
        this.f6374g = (String) c5.a(b5.f6269y, (Object) null, defaultSharedPreferences, false);
        this.f6375h = (String) c5.a(b5.f6270z, (Object) null, defaultSharedPreferences, false);
        this.f6376i = (String) c5.a(b5.B, (Object) null, defaultSharedPreferences, false);
        this.j = (String) c5.a(b5.D, (Object) null, defaultSharedPreferences, false);
        b(this.f6374g);
    }

    private Integer a(String str) {
        if (this.f6369b.contains(str)) {
            Integer num = (Integer) c5.a(str, null, Integer.class, this.f6369b, false);
            if (num != null) {
                return num;
            }
            Long l10 = (Long) c5.a(str, null, Long.class, this.f6369b, false);
            if (l10 != null && l10.longValue() >= -2147483648L && l10.longValue() <= 2147483647L) {
                return Integer.valueOf(l10.intValue());
            }
            String str2 = (String) c5.a(str, null, String.class, this.f6369b, false);
            if (str2 != null) {
                if (StringUtils.isNumeric(str2)) {
                    return Integer.valueOf(Integer.parseInt(str2));
                }
                this.f6368a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6368a.Q().b("TcfManager", androidx.mediarouter.media.x.d("String value (", str2, ") for ", str, " is not numeric - storing value as null"));
                }
            }
        }
        return null;
    }

    private String a(String str, Object obj) {
        StringBuilder sbB = androidx.appcompat.app.r.b("\n", str, " - ");
        sbB.append(obj != null ? obj.toString() : "No value set");
        return sbB.toString();
    }

    private void a() {
        this.f6370c = null;
        this.f6372e = null;
        this.f6373f = null;
        this.f6374g = null;
        this.f6375h = null;
    }

    private void b(String str) {
        this.f6368a.Q();
        if (com.applovin.impl.sdk.p.a()) {
            a0.g.g("Attempting to update consent from Additional Consent string: ", str, this.f6368a.Q(), "TcfManager");
        }
        Boolean boolA = f7.a(1301, str);
        if (boolA == null) {
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6368a.Q().a("TcfManager", "AC string is not valid or AppLovin was not listed on the CMP flow - no consent update");
                return;
            }
            return;
        }
        if (boolA.booleanValue()) {
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6368a.Q().a("TcfManager", "Found AppLovin ID in the list of consented ATP IDs - setting user consent to true");
            }
            q0.b(true, com.applovin.impl.sdk.l.p());
        } else {
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6368a.Q().a("TcfManager", "Could not find AppLovin ID in the list of consented ATP IDs - setting user consent to false");
            }
            q0.b(false, com.applovin.impl.sdk.l.p());
        }
        this.f6368a.S0();
    }

    private Integer h() {
        String strA = b5.f6267w.a();
        if (this.f6369b.contains(strA)) {
            Integer num = (Integer) c5.a(strA, null, Integer.class, this.f6369b, false);
            if (num != null) {
                if (num.intValue() == 1 || num.intValue() == 0) {
                    return num;
                }
                this.f6368a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6368a.Q().b("TcfManager", "Integer value (" + num + ") for " + strA + " is invalid - setting GDPR Applies to null");
                }
                return null;
            }
            Long l10 = (Long) c5.a(strA, null, Long.class, this.f6369b, false);
            if (l10 != null) {
                if (l10.longValue() == 1 || l10.longValue() == 0) {
                    return Integer.valueOf(l10.intValue());
                }
                this.f6368a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6368a.Q().b("TcfManager", "Long value (" + l10 + ") for " + strA + " is invalid - setting GDPR Applies to null");
                }
                return null;
            }
            Boolean bool = (Boolean) c5.a(strA, null, Boolean.class, this.f6369b, false);
            if (bool != null) {
                return Integer.valueOf(bool.booleanValue() ? 1 : 0);
            }
            String str = (String) c5.a(strA, null, String.class, this.f6369b, false);
            if (str != null) {
                if ("1".equals(str) || "true".equals(str)) {
                    return 1;
                }
                if ("0".equals(str) || "false".equals(str)) {
                    return 0;
                }
                this.f6368a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6368a.Q().b("TcfManager", androidx.mediarouter.media.x.d("String value (", str, ") for ", strA, " is invalid - setting GDPR Applies to null"));
                }
                return null;
            }
        }
        return null;
    }

    public Boolean a(int i10) {
        return f7.a(i10, this.f6374g);
    }

    public Boolean b(int i10) {
        String str = this.f6376i;
        if (str == null) {
            return null;
        }
        return Boolean.valueOf(f7.a(str, i10 - 1));
    }

    public boolean b() {
        return f7.a(this.f6374g);
    }

    public Boolean c(int i10) {
        String str = this.j;
        if (str == null) {
            return null;
        }
        return Boolean.valueOf(f7.a(str, i10 - 1));
    }

    public String c() {
        return this.f6374g;
    }

    public Boolean d(int i10) {
        String str = this.f6375h;
        if (str == null) {
            return null;
        }
        return Boolean.valueOf(f7.a(str, i10 - 1));
    }

    public String d() {
        return a7.a(this.f6370c);
    }

    public Integer e() {
        return this.f6370c;
    }

    public Integer f() {
        return this.f6371d;
    }

    public Integer g() {
        return this.f6372e;
    }

    public String i() {
        return a("CMP Name", d()) + a("CMP SDK ID", this.f6370c) + a("CMP SDK Version", this.f6371d) + a(b5.f6267w.a(), this.f6372e) + a(b5.f6268x.a(), this.f6373f) + a(b5.f6269y.a(), this.f6374g);
    }

    public String j() {
        return this.f6373f;
    }

    public String k() {
        return this.f6375h;
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        if (str == null) {
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6368a.Q().a("TcfManager", "SharedPreferences are cleared - setting all stored TC data to null");
            }
            a();
            return;
        }
        if (str.equals(b5.u.a())) {
            this.f6370c = a(str);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVarQ = this.f6368a.Q();
                StringBuilder sbB = androidx.appcompat.app.r.b("SharedPreferences entry updated - key: ", str, ", value: ");
                sbB.append(this.f6370c);
                pVarQ.a("TcfManager", sbB.toString());
            }
            this.f6368a.S0();
            return;
        }
        if (str.equals(b5.f6266v.a())) {
            this.f6371d = a(str);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVarQ2 = this.f6368a.Q();
                StringBuilder sbB2 = androidx.appcompat.app.r.b("SharedPreferences entry updated - key: ", str, ", value: ");
                sbB2.append(this.f6371d);
                pVarQ2.a("TcfManager", sbB2.toString());
                return;
            }
            return;
        }
        if (str.equals(b5.f6267w.a())) {
            this.f6372e = h();
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                com.applovin.impl.sdk.p pVarQ3 = this.f6368a.Q();
                StringBuilder sbB3 = androidx.appcompat.app.r.b("SharedPreferences entry updated - key: ", str, ", value: ");
                sbB3.append(this.f6372e);
                pVarQ3.a("TcfManager", sbB3.toString());
                return;
            }
            return;
        }
        if (str.equals(b5.f6268x.a())) {
            this.f6373f = (String) c5.a(str, (Object) null, String.class, sharedPreferences);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                androidx.appcompat.app.q.f(androidx.appcompat.app.r.b("SharedPreferences entry updated - key: ", str, ", value: "), this.f6373f, this.f6368a.Q(), "TcfManager");
            }
            this.f6368a.S0();
            return;
        }
        if (str.equals(b5.f6269y.a())) {
            this.f6374g = (String) c5.a(str, (Object) null, String.class, sharedPreferences);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                androidx.appcompat.app.q.f(androidx.appcompat.app.r.b("SharedPreferences entry updated - key: ", str, ", value: "), this.f6374g, this.f6368a.Q(), "TcfManager");
            }
            b(this.f6374g);
            return;
        }
        if (str.equals(b5.f6270z.a())) {
            this.f6375h = (String) c5.a(str, (Object) null, String.class, sharedPreferences);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                androidx.appcompat.app.q.f(androidx.appcompat.app.r.b("SharedPreferences entry updated - key: ", str, ", value: "), this.f6375h, this.f6368a.Q(), "TcfManager");
                return;
            }
            return;
        }
        if (str.equals(b5.A.a())) {
            String str2 = (String) c5.a(str, (Object) null, String.class, sharedPreferences);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6368a.Q().a("TcfManager", a9.a.e("SharedPreferences entry updated - key: ", str, ", value: ", str2));
                return;
            }
            return;
        }
        if (str.equals(b5.B.a())) {
            this.f6376i = (String) c5.a(str, (Object) null, String.class, sharedPreferences);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                androidx.appcompat.app.q.f(androidx.appcompat.app.r.b("SharedPreferences entry updated - key: ", str, ", value: "), this.f6376i, this.f6368a.Q(), "TcfManager");
                return;
            }
            return;
        }
        if (str.equals(b5.C.a())) {
            String str3 = (String) c5.a(str, (Object) null, String.class, sharedPreferences);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6368a.Q().a("TcfManager", a9.a.e("SharedPreferences entry updated - key: ", str, ", value: ", str3));
                return;
            }
            return;
        }
        if (str.equals(b5.D.a())) {
            this.j = (String) c5.a(str, (Object) null, String.class, sharedPreferences);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                androidx.appcompat.app.q.f(androidx.appcompat.app.r.b("SharedPreferences entry updated - key: ", str, ", value: "), this.j, this.f6368a.Q(), "TcfManager");
                return;
            }
            return;
        }
        if (str.contains("IABTCF_PublisherRestrictions")) {
            String str4 = (String) c5.a(str, (Object) null, String.class, sharedPreferences);
            this.f6368a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6368a.Q().a("TcfManager", a9.a.e("SharedPreferences entry updated - key: ", str, ", value: ", str4));
            }
        }
    }
}
