package com.applovin.impl;

import com.applovin.impl.sdk.utils.JsonUtils;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class s7 implements s4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final String f8100a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final List f8101b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f8102c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Set f8103d;

    private s7(String str, List list, String str2, Set set) {
        this.f8100a = str;
        this.f8101b = list;
        this.f8102c = str2;
        this.f8103d = set;
    }

    public static s7 a(q8 q8Var, v7 v7Var, com.applovin.impl.sdk.l lVar) {
        try {
            String str = (String) q8Var.a().get("vendor");
            q8 q8VarB = q8Var.b("VerificationParameters");
            String strD = q8VarB != null ? q8VarB.d() : null;
            List listA = q8Var.a("JavaScriptResource");
            ArrayList arrayList = new ArrayList(listA.size());
            Iterator it = listA.iterator();
            while (it.hasNext()) {
                y7 y7VarA = y7.a((q8) it.next(), lVar);
                if (y7VarA != null) {
                    arrayList.add(y7VarA);
                }
            }
            HashMap map = new HashMap();
            d8.a(q8Var, map, v7Var, lVar);
            return new s7(str, arrayList, strD, (Set) map.get("verificationNotExecuted"));
        } catch (Throwable th2) {
            lVar.Q();
            if (com.applovin.impl.sdk.p.a()) {
                lVar.Q().a("VastAdVerification", "Error occurred while initializing", th2);
            }
            lVar.E().a("VastAdVerification", th2);
            return null;
        }
    }

    public static s7 a(JSONObject jSONObject, com.applovin.impl.sdk.l lVar) {
        if (jSONObject == null) {
            return null;
        }
        String string = JsonUtils.getString(jSONObject, "vendor_id", null);
        JSONArray jSONArrayG = androidx.appcompat.widget.y.g(jSONObject, "javascript_resources");
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < jSONArrayG.length(); i10++) {
            y7 y7VarA = y7.a(JsonUtils.getJSONObject(jSONArrayG, i10, (JSONObject) null), lVar);
            if (y7VarA != null) {
                arrayList.add(y7VarA);
            }
        }
        String string2 = JsonUtils.getString(jSONObject, "verification_parameters", null);
        JSONArray jSONArrayG2 = androidx.appcompat.widget.y.g(jSONObject, "error_event_trackers");
        HashSet hashSet = new HashSet();
        for (int i11 = 0; i11 < jSONArrayG2.length(); i11++) {
            b8 b8VarA = b8.a(JsonUtils.getJSONObject(jSONArrayG2, i11, (JSONObject) null), lVar);
            if (b8VarA != null) {
                hashSet.add(b8VarA);
            }
        }
        return new s7(string, arrayList, string2, hashSet);
    }

    @Override // com.applovin.impl.s4
    public JSONObject a() {
        JSONObject jSONObject = new JSONObject();
        JsonUtils.putString(jSONObject, "vendor_id", this.f8100a);
        if (this.f8101b != null) {
            JSONArray jSONArray = new JSONArray();
            Iterator it = this.f8101b.iterator();
            while (it.hasNext()) {
                jSONArray.put(((y7) it.next()).a());
            }
            JsonUtils.putJsonArray(jSONObject, "javascript_resources", jSONArray);
        }
        JsonUtils.putString(jSONObject, "verification_parameters", this.f8102c);
        if (this.f8103d != null) {
            JSONArray jSONArray2 = new JSONArray();
            Iterator it2 = this.f8103d.iterator();
            while (it2.hasNext()) {
                jSONArray2.put(((b8) it2.next()).a());
            }
            JsonUtils.putJsonArray(jSONObject, "error_event_trackers", jSONArray2);
        }
        return jSONObject;
    }

    public Set b() {
        return this.f8103d;
    }

    public List c() {
        return this.f8101b;
    }

    public String d() {
        return this.f8100a;
    }

    public String e() {
        return this.f8102c;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            s7 s7Var = (s7) obj;
            String str = this.f8100a;
            if (str == null ? s7Var.f8100a != null : !str.equals(s7Var.f8100a)) {
                return false;
            }
            List list = this.f8101b;
            if (list == null ? s7Var.f8101b != null : !list.equals(s7Var.f8101b)) {
                return false;
            }
            String str2 = this.f8102c;
            if (str2 == null ? s7Var.f8102c != null : !str2.equals(s7Var.f8102c)) {
                return false;
            }
            Set set = this.f8103d;
            Set set2 = s7Var.f8103d;
            if (set != null) {
                return set.equals(set2);
            }
            if (set2 == null) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        String str = this.f8100a;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        List list = this.f8101b;
        int iHashCode2 = (iHashCode + (list != null ? list.hashCode() : 0)) * 31;
        String str2 = this.f8102c;
        int iHashCode3 = (iHashCode2 + (str2 != null ? str2.hashCode() : 0)) * 31;
        Set set = this.f8103d;
        return iHashCode3 + (set != null ? set.hashCode() : 0);
    }

    public String toString() {
        return "VastAdVerification{vendorId='" + this.f8100a + "'javascriptResources='" + this.f8101b + "'verificationParameters='" + this.f8102c + "'errorEventTrackers='" + this.f8103d + "'}";
    }
}
