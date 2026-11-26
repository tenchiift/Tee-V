package com.google.android.gms.cast;

import a1.h;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.Log;
import androidx.annotation.RecentlyNonNull;
import androidx.annotation.RecentlyNullable;
import androidx.mediarouter.media.x;
import androidx.transition.j;
import com.google.android.gms.common.images.WebImage;
import com.google.android.gms.common.internal.ReflectedParcelable;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.y0;
import j$.util.DesugarCollections;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import o7.a;

/* JADX INFO: loaded from: classes.dex */
public class CastDevice extends AbstractSafeParcelable implements ReflectedParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<CastDevice> CREATOR = new y0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10363a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10364b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final InetAddress f10365c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10366d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10367e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f10368f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f10369g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List<WebImage> f10370h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f10371i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f10372k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f10373l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f10374m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f10375n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final byte[] f10376o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f10377p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final boolean f10378q;

    public CastDevice(String str, String str2, String str3, String str4, String str5, int i10, ArrayList arrayList, int i11, int i12, String str6, String str7, int i13, String str8, byte[] bArr, String str9, boolean z10) {
        this.f10363a = str == null ? "" : str;
        str2 = str2 == null ? "" : str2;
        this.f10364b = str2;
        if (!TextUtils.isEmpty(str2)) {
            try {
                this.f10365c = InetAddress.getByName(str2);
            } catch (UnknownHostException e10) {
                String str10 = this.f10364b;
                String message = e10.getMessage();
                Log.i("CastDevice", j.g(new StringBuilder(String.valueOf(str10).length() + 48 + String.valueOf(message).length()), "Unable to convert host address (", str10, ") to ipaddress: ", message));
            }
        }
        this.f10366d = str3 == null ? "" : str3;
        this.f10367e = str4 == null ? "" : str4;
        this.f10368f = str5 == null ? "" : str5;
        this.f10369g = i10;
        this.f10370h = arrayList == null ? new ArrayList() : arrayList;
        this.f10371i = i11;
        this.j = i12;
        this.f10372k = str6 != null ? str6 : "";
        this.f10373l = str7;
        this.f10374m = i13;
        this.f10375n = str8;
        this.f10376o = bArr;
        this.f10377p = str9;
        this.f10378q = z10;
    }

    @RecentlyNullable
    public static CastDevice f(Bundle bundle) {
        ClassLoader classLoader;
        if (bundle == null || (classLoader = CastDevice.class.getClassLoader()) == null) {
            return null;
        }
        bundle.setClassLoader(classLoader);
        return (CastDevice) bundle.getParcelable("com.google.android.gms.cast.EXTRA_CAST_DEVICE");
    }

    public final boolean equals(Object obj) {
        int i10;
        byte[] bArr;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof CastDevice)) {
            return false;
        }
        CastDevice castDevice = (CastDevice) obj;
        byte[] bArr2 = castDevice.f10376o;
        int i11 = castDevice.f10369g;
        String str = castDevice.f10368f;
        String str2 = castDevice.f10363a;
        String str3 = this.f10363a;
        if (str3 == null) {
            return str2 == null;
        }
        if (a.d(str3, str2) && a.d(this.f10365c, castDevice.f10365c) && a.d(this.f10367e, castDevice.f10367e) && a.d(this.f10366d, castDevice.f10366d)) {
            String str4 = this.f10368f;
            if (a.d(str4, str) && (i10 = this.f10369g) == i11 && a.d(this.f10370h, castDevice.f10370h) && this.f10371i == castDevice.f10371i && this.j == castDevice.j && a.d(this.f10372k, castDevice.f10372k) && a.d(Integer.valueOf(this.f10374m), Integer.valueOf(castDevice.f10374m)) && a.d(this.f10375n, castDevice.f10375n) && a.d(this.f10373l, castDevice.f10373l) && a.d(str4, str) && i10 == i11 && ((((bArr = this.f10376o) == null && bArr2 == null) || Arrays.equals(bArr, bArr2)) && a.d(this.f10377p, castDevice.f10377p) && this.f10378q == castDevice.f10378q)) {
                return true;
            }
        }
        return false;
    }

    public final boolean g(int i10) {
        return (this.f10371i & i10) == i10;
    }

    public final int hashCode() {
        String str = this.f10363a;
        if (str == null) {
            return 0;
        }
        return str.hashCode();
    }

    @RecentlyNonNull
    public final String toString() {
        return x.d("\"", this.f10366d, "\" (", this.f10363a, ")");
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10363a);
        h.w(parcel, 3, this.f10364b);
        h.w(parcel, 4, this.f10366d);
        h.w(parcel, 5, this.f10367e);
        h.w(parcel, 6, this.f10368f);
        h.C(parcel, 7, 4);
        parcel.writeInt(this.f10369g);
        h.z(parcel, 8, DesugarCollections.unmodifiableList(this.f10370h));
        h.C(parcel, 9, 4);
        parcel.writeInt(this.f10371i);
        h.C(parcel, 10, 4);
        parcel.writeInt(this.j);
        h.w(parcel, 11, this.f10372k);
        h.w(parcel, 12, this.f10373l);
        h.C(parcel, 13, 4);
        parcel.writeInt(this.f10374m);
        h.w(parcel, 14, this.f10375n);
        byte[] bArr = this.f10376o;
        if (bArr != null) {
            int iA2 = h.A(parcel, 15);
            parcel.writeByteArray(bArr);
            h.B(parcel, iA2);
        }
        h.w(parcel, 16, this.f10377p);
        h.C(parcel, 17, 4);
        parcel.writeInt(this.f10378q ? 1 : 0);
        h.B(parcel, iA);
    }
}
