package com.unity3d.services.store.gpbl.bridges.billingclient.v8;

import cc.j;
import com.unity3d.services.core.reflection.GenericBridge;
import com.unity3d.services.store.gpbl.BillingOriginalJsonResponse;
import dc.b0;
import kotlin.jvm.internal.g;
import org.json.JSONException;
import org.json.JSONObject;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes3.dex */
public final class ProductDetailsBridge extends GenericBridge implements BillingOriginalJsonResponse {
    public static final Companion Companion = new Companion(null);
    private static final String TO_STRING_METHOD = "toString";
    private final Object internalRef;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }
    }

    public ProductDetailsBridge(Object obj) {
        super(b0.e(new j(TO_STRING_METHOD, new Class[0])));
        this.internalRef = obj;
    }

    private final String parseOriginalJson(String str) {
        try {
            int iH = n.H(str, "jsonString='", 0, false, 6) + 12;
            int iH2 = n.H(str, "', parsedJson=", 0, false, 6);
            if (1 > iH || iH >= iH2) {
                return null;
            }
            return l.t(str.substring(iH, iH2), "\\/", "/", false);
        } catch (Exception unused) {
            return null;
        }
    }

    @Override // com.unity3d.services.core.reflection.GenericBridge
    public String getClassName() {
        return "com.android.billingclient.api.ProductDetails";
    }

    @Override // com.unity3d.services.store.gpbl.BillingOriginalJsonResponse
    public JSONObject getOriginalJson() {
        try {
            String originalJson = parseOriginalJson(toString());
            return originalJson != null ? new JSONObject(originalJson) : new JSONObject();
        } catch (JSONException unused) {
            return new JSONObject();
        }
    }

    public String toString() {
        return (String) callNonVoidMethod(TO_STRING_METHOD, this.internalRef, new Object[0]);
    }
}
