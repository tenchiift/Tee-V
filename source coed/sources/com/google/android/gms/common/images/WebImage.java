package com.google.android.gms.common.images;

import a1.h;
import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.appcompat.widget.z;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import java.util.Arrays;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;
import s7.a;
import t7.f;

/* JADX INFO: loaded from: classes.dex */
public final class WebImage extends AbstractSafeParcelable {
    public static final Parcelable.Creator<WebImage> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10804a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Uri f10805b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10806c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f10807d;

    public WebImage(int i10, Uri uri, int i11, int i12) {
        this.f10804a = i10;
        this.f10805b = uri;
        this.f10806c = i11;
        this.f10807d = i12;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public WebImage(JSONObject jSONObject) throws IllegalArgumentException {
        Uri uri = Uri.EMPTY;
        if (jSONObject.has("url")) {
            try {
                uri = Uri.parse(jSONObject.getString("url"));
            } catch (JSONException unused) {
            }
        }
        int iOptInt = jSONObject.optInt("width", 0);
        int iOptInt2 = jSONObject.optInt("height", 0);
        this(1, uri, iOptInt, iOptInt2);
        if (uri == null) {
            throw new IllegalArgumentException("url cannot be null");
        }
        if (iOptInt < 0 || iOptInt2 < 0) {
            throw new IllegalArgumentException("width and height must not be negative");
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && (obj instanceof WebImage)) {
            WebImage webImage = (WebImage) obj;
            if (f.a(this.f10805b, webImage.f10805b) && this.f10806c == webImage.f10806c && this.f10807d == webImage.f10807d) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f10805b, Integer.valueOf(this.f10806c), Integer.valueOf(this.f10807d)});
    }

    public final String toString() {
        Locale locale = Locale.US;
        String string = this.f10805b.toString();
        StringBuilder sbF = z.f("Image ", this.f10806c, "x", this.f10807d, " ");
        sbF.append(string);
        return sbF.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int iA = h.A(parcel, 20293);
        h.C(parcel, 1, 4);
        parcel.writeInt(this.f10804a);
        h.v(parcel, 2, this.f10805b, i10);
        h.C(parcel, 3, 4);
        parcel.writeInt(this.f10806c);
        h.C(parcel, 4, 4);
        parcel.writeInt(this.f10807d);
        h.B(parcel, iA);
    }
}
