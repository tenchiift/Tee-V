package com.applovin.impl;

import android.text.TextUtils;
import android.util.Base64;
import com.applovin.impl.sdk.utils.StringUtils;
import java.io.UnsupportedEncodingException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6979a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f6980b;

    public enum a {
        UNSPECIFIED("UNSPECIFIED"),
        REGULAR("REGULAR"),
        AD_RESPONSE_JSON("AD_RESPONSE_JSON");


        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f6985a;

        a(String str) {
            this.f6985a = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.f6985a;
        }
    }

    public k(String str, com.applovin.impl.sdk.l lVar) {
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("Identifier is empty");
        }
        if (lVar == null) {
            throw new IllegalArgumentException("No sdk specified");
        }
        this.f6980b = str;
        this.f6979a = lVar;
    }

    private String a(z4 z4Var) {
        for (String str : this.f6979a.c(z4Var)) {
            if (this.f6980b.startsWith(str)) {
                return str;
            }
        }
        return null;
    }

    public JSONObject a() {
        if (c() != a.AD_RESPONSE_JSON) {
            return null;
        }
        try {
            try {
                JSONObject jSONObject = new JSONObject(new String(Base64.decode(this.f6980b.substring(d().length()), 0), "UTF-8"));
                this.f6979a.Q();
                if (!com.applovin.impl.sdk.p.a()) {
                    return jSONObject;
                }
                this.f6979a.Q().a("AdToken", "Decoded token into ad response: " + jSONObject);
                return jSONObject;
            } catch (JSONException e10) {
                this.f6979a.Q();
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6979a.Q().a("AdToken", "Unable to decode token '" + this.f6980b + "' into JSON", e10);
                }
                this.f6979a.E().a("AdToken", "decodeFullAdResponseStr", e10);
                return null;
            }
        } catch (UnsupportedEncodingException e11) {
            this.f6979a.Q();
            if (com.applovin.impl.sdk.p.a()) {
                this.f6979a.Q().a("AdToken", a0.a.c(new StringBuilder("Unable to process ad response from token '"), this.f6980b, "'"), e11);
            }
            this.f6979a.E().a("AdToken", "decodeFullAdResponse", e11);
            return null;
        }
    }

    public String b() {
        return this.f6980b;
    }

    public a c() {
        if (a(z4.f9187x0) != null) {
            return a.REGULAR;
        }
        return a(z4.f9194y0) != null ? a.AD_RESPONSE_JSON : a.UNSPECIFIED;
    }

    public String d() {
        String strA = a(z4.f9187x0);
        if (!TextUtils.isEmpty(strA)) {
            return strA;
        }
        String strA2 = a(z4.f9194y0);
        if (TextUtils.isEmpty(strA2)) {
            return null;
        }
        return strA2;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof k)) {
            return false;
        }
        String str = this.f6980b;
        String str2 = ((k) obj).f6980b;
        if (str != null) {
            return str.equals(str2);
        }
        return str2 == null;
    }

    public int hashCode() {
        String str = this.f6980b;
        if (str != null) {
            return str.hashCode();
        }
        return 0;
    }

    public String toString() {
        StringBuilder sbB = androidx.appcompat.app.r.b("AdToken{id=", StringUtils.prefixToIndex(32, this.f6980b), ", type=");
        sbB.append(c());
        sbB.append('}');
        return sbB.toString();
    }
}
