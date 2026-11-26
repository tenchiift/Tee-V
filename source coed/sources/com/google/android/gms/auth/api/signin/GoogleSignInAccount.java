package com.google.android.gms.auth.api.signin;

import a1.h;
import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.google.android.gms.common.api.Scope;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import g7.a;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import t7.g;

/* JADX INFO: loaded from: classes.dex */
public class GoogleSignInAccount extends AbstractSafeParcelable implements ReflectedParcelable {
    public static final Parcelable.Creator<GoogleSignInAccount> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10319a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10320b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10321c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10322d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10323e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Uri f10324f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f10325g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f10326h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f10327i;
    public final List<Scope> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f10328k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f10329l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HashSet f10330m = new HashSet();

    public GoogleSignInAccount(int i10, String str, String str2, String str3, String str4, Uri uri, String str5, long j, String str6, ArrayList arrayList, String str7, String str8) {
        this.f10319a = i10;
        this.f10320b = str;
        this.f10321c = str2;
        this.f10322d = str3;
        this.f10323e = str4;
        this.f10324f = uri;
        this.f10325g = str5;
        this.f10326h = j;
        this.f10327i = str6;
        this.j = arrayList;
        this.f10328k = str7;
        this.f10329l = str8;
    }

    public static GoogleSignInAccount g(String str) throws JSONException {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        JSONObject jSONObject = new JSONObject(str);
        String strOptString = jSONObject.optString("photoUrl");
        Uri uri = !TextUtils.isEmpty(strOptString) ? Uri.parse(strOptString) : null;
        long j = Long.parseLong(jSONObject.getString("expirationTime"));
        HashSet hashSet = new HashSet();
        JSONArray jSONArray = jSONObject.getJSONArray("grantedScopes");
        int length = jSONArray.length();
        for (int i10 = 0; i10 < length; i10++) {
            hashSet.add(new Scope(1, jSONArray.getString(i10)));
        }
        String strOptString2 = jSONObject.optString("id");
        String strOptString3 = jSONObject.has("tokenId") ? jSONObject.optString("tokenId") : null;
        String strOptString4 = jSONObject.has("email") ? jSONObject.optString("email") : null;
        String strOptString5 = jSONObject.has("displayName") ? jSONObject.optString("displayName") : null;
        String strOptString6 = jSONObject.has("givenName") ? jSONObject.optString("givenName") : null;
        String strOptString7 = jSONObject.has("familyName") ? jSONObject.optString("familyName") : null;
        String string = jSONObject.getString("obfuscatedIdentifier");
        g.c(string);
        GoogleSignInAccount googleSignInAccount = new GoogleSignInAccount(3, strOptString2, strOptString3, strOptString4, strOptString5, uri, null, j, string, new ArrayList(hashSet), strOptString6, strOptString7);
        googleSignInAccount.f10325g = jSONObject.has("serverAuthCode") ? jSONObject.optString("serverAuthCode") : null;
        return googleSignInAccount;
    }

    public final boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof GoogleSignInAccount)) {
            return false;
        }
        GoogleSignInAccount googleSignInAccount = (GoogleSignInAccount) obj;
        return googleSignInAccount.f10327i.equals(this.f10327i) && googleSignInAccount.f().equals(f());
    }

    public final HashSet f() {
        HashSet hashSet = new HashSet(this.j);
        hashSet.addAll(this.f10330m);
        return hashSet;
    }

    public final int hashCode() {
        return f().hashCode() + a0.a.a(527, 31, this.f10327i);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10319a);
        h.w(parcel, 2, this.f10320b);
        h.w(parcel, 3, this.f10321c);
        h.w(parcel, 4, this.f10322d);
        h.w(parcel, 5, this.f10323e);
        h.v(parcel, 6, this.f10324f, i10);
        h.w(parcel, 7, this.f10325g);
        h.C(parcel, 8, 8);
        parcel.writeLong(this.f10326h);
        h.w(parcel, 9, this.f10327i);
        h.z(parcel, 10, this.j);
        h.w(parcel, 11, this.f10328k);
        h.w(parcel, 12, this.f10329l);
        h.B(parcel, iA);
    }
}
