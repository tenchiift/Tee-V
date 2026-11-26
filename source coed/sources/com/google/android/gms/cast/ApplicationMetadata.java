package com.google.android.gms.cast;

import a0.f;
import a1.h;
import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import i7.q0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Arrays;
import o7.a;

/* JADX INFO: loaded from: classes.dex */
public class ApplicationMetadata extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<ApplicationMetadata> CREATOR = new q0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f10356a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f10357b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ArrayList f10358c = new ArrayList();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f10359d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Uri f10360e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String f10361f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f10362g;

    private ApplicationMetadata() {
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof ApplicationMetadata)) {
            return false;
        }
        ApplicationMetadata applicationMetadata = (ApplicationMetadata) obj;
        return a.d(this.f10356a, applicationMetadata.f10356a) && a.d(this.f10357b, applicationMetadata.f10357b) && a.d(this.f10358c, applicationMetadata.f10358c) && a.d(this.f10359d, applicationMetadata.f10359d) && a.d(this.f10360e, applicationMetadata.f10360e) && a.d(this.f10361f, applicationMetadata.f10361f) && a.d(this.f10362g, applicationMetadata.f10362g);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10356a, this.f10357b, this.f10358c, this.f10359d, this.f10360e, this.f10361f});
    }

    @RecentlyNonNull
    public final String toString() {
        String str = this.f10356a;
        String str2 = this.f10357b;
        ArrayList arrayList = this.f10358c;
        int size = arrayList == null ? 0 : arrayList.size();
        String str3 = this.f10359d;
        String strValueOf = String.valueOf(this.f10360e);
        String str4 = this.f10361f;
        String str5 = this.f10362g;
        int length = String.valueOf(str).length();
        int length2 = String.valueOf(str2).length();
        int length3 = String.valueOf(str3).length();
        StringBuilder sb2 = new StringBuilder(length + 118 + length2 + length3 + strValueOf.length() + String.valueOf(str4).length() + String.valueOf(str5).length());
        f.d(sb2, "applicationId: ", str, ", name: ", str2);
        sb2.append(", namespaces.count: ");
        sb2.append(size);
        sb2.append(", senderAppIdentifier: ");
        sb2.append(str3);
        f.d(sb2, ", senderAppLaunchUrl: ", strValueOf, ", iconUrl: ", str4);
        return a0.a.c(sb2, ", type: ", str5);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.w(parcel, 2, this.f10356a);
        h.w(parcel, 3, this.f10357b);
        h.x(parcel, 5, DesugarCollections.unmodifiableList(this.f10358c));
        h.w(parcel, 6, this.f10359d);
        h.v(parcel, 7, this.f10360e, i10);
        h.w(parcel, 8, this.f10361f);
        h.w(parcel, 9, this.f10362g);
        h.B(parcel, iA);
    }
}
