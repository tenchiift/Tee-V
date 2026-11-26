package com.google.android.gms.cast;

import a1.h;
import android.graphics.Color;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.annotation.RecentlyNonNull;
import com.google.android.gms.common.internal.safeparcel.AbstractSafeParcelable;
import com.huawei.openalliance.ad.constant.av;
import i7.s0;
import java.util.Arrays;
import o7.a;
import org.json.JSONException;
import org.json.JSONObject;
import x7.b;

/* JADX INFO: loaded from: classes.dex */
public final class TextTrackStyle extends AbstractSafeParcelable {

    @RecentlyNonNull
    public static final Parcelable.Creator<TextTrackStyle> CREATOR = new s0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f10496a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f10497b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f10498c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f10499d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10500e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f10501f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f10502g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10503h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f10504i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f10505k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public String f10506l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public JSONObject f10507m;

    public TextTrackStyle() {
        this(1.0f, 0, 0, -1, 0, -1, 0, 0, null, -1, -1, null);
    }

    public TextTrackStyle(float f10, int i10, int i11, int i12, int i13, int i14, int i15, int i16, String str, int i17, int i18, String str2) {
        this.f10496a = f10;
        this.f10497b = i10;
        this.f10498c = i11;
        this.f10499d = i12;
        this.f10500e = i13;
        this.f10501f = i14;
        this.f10502g = i15;
        this.f10503h = i16;
        this.f10504i = str;
        this.j = i17;
        this.f10505k = i18;
        this.f10506l = str2;
        if (str2 == null) {
            this.f10507m = null;
            return;
        }
        try {
            this.f10507m = new JSONObject(str2);
        } catch (JSONException unused) {
            this.f10507m = null;
            this.f10506l = null;
        }
    }

    public static final int g(String str) {
        if (str != null && str.length() == 9 && str.charAt(0) == '#') {
            try {
                return Color.argb(Integer.parseInt(str.substring(7, 9), 16), Integer.parseInt(str.substring(1, 3), 16), Integer.parseInt(str.substring(3, 5), 16), Integer.parseInt(str.substring(5, 7), 16));
            } catch (NumberFormatException unused) {
            }
        }
        return 0;
    }

    public static final String h(int i10) {
        return String.format("#%02X%02X%02X%02X", Integer.valueOf(Color.red(i10)), Integer.valueOf(Color.green(i10)), Integer.valueOf(Color.blue(i10)), Integer.valueOf(Color.alpha(i10)));
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof TextTrackStyle)) {
            return false;
        }
        TextTrackStyle textTrackStyle = (TextTrackStyle) obj;
        JSONObject jSONObject = this.f10507m;
        boolean z10 = jSONObject == null;
        JSONObject jSONObject2 = textTrackStyle.f10507m;
        if (z10 != (jSONObject2 == null)) {
            return false;
        }
        return (jSONObject == null || jSONObject2 == null || b.a(jSONObject, jSONObject2)) && this.f10496a == textTrackStyle.f10496a && this.f10497b == textTrackStyle.f10497b && this.f10498c == textTrackStyle.f10498c && this.f10499d == textTrackStyle.f10499d && this.f10500e == textTrackStyle.f10500e && this.f10501f == textTrackStyle.f10501f && this.f10502g == textTrackStyle.f10502g && this.f10503h == textTrackStyle.f10503h && a.d(this.f10504i, textTrackStyle.f10504i) && this.j == textTrackStyle.j && this.f10505k == textTrackStyle.f10505k;
    }

    @RecentlyNonNull
    public final JSONObject f() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("fontScale", this.f10496a);
            int i10 = this.f10497b;
            if (i10 != 0) {
                jSONObject.put("foregroundColor", h(i10));
            }
            int i11 = this.f10498c;
            if (i11 != 0) {
                jSONObject.put("backgroundColor", h(i11));
            }
            int i12 = this.f10499d;
            if (i12 == 0) {
                jSONObject.put("edgeType", "NONE");
            } else if (i12 == 1) {
                jSONObject.put("edgeType", "OUTLINE");
            } else if (i12 == 2) {
                jSONObject.put("edgeType", "DROP_SHADOW");
            } else if (i12 == 3) {
                jSONObject.put("edgeType", "RAISED");
            } else if (i12 == 4) {
                jSONObject.put("edgeType", "DEPRESSED");
            }
            int i13 = this.f10500e;
            if (i13 != 0) {
                jSONObject.put("edgeColor", h(i13));
            }
            int i14 = this.f10501f;
            if (i14 == 0) {
                jSONObject.put("windowType", "NONE");
            } else if (i14 == 1) {
                jSONObject.put("windowType", "NORMAL");
            } else if (i14 == 2) {
                jSONObject.put("windowType", "ROUNDED_CORNERS");
            }
            int i15 = this.f10502g;
            if (i15 != 0) {
                jSONObject.put("windowColor", h(i15));
            }
            if (this.f10501f == 2) {
                jSONObject.put("windowRoundedCornerRadius", this.f10503h);
            }
            String str = this.f10504i;
            if (str != null) {
                jSONObject.put("fontFamily", str);
            }
            switch (this.j) {
                case 0:
                    jSONObject.put("fontGenericFamily", "SANS_SERIF");
                    break;
                case 1:
                    jSONObject.put("fontGenericFamily", "MONOSPACED_SANS_SERIF");
                    break;
                case 2:
                    jSONObject.put("fontGenericFamily", "SERIF");
                    break;
                case 3:
                    jSONObject.put("fontGenericFamily", "MONOSPACED_SERIF");
                    break;
                case 4:
                    jSONObject.put("fontGenericFamily", "CASUAL");
                    break;
                case 5:
                    jSONObject.put("fontGenericFamily", "CURSIVE");
                    break;
                case 6:
                    jSONObject.put("fontGenericFamily", "SMALL_CAPITALS");
                    break;
            }
            int i16 = this.f10505k;
            if (i16 == 0) {
                jSONObject.put("fontStyle", "NORMAL");
            } else if (i16 == 1) {
                jSONObject.put("fontStyle", "BOLD");
            } else if (i16 == 2) {
                jSONObject.put("fontStyle", "ITALIC");
            } else if (i16 == 3) {
                jSONObject.put("fontStyle", "BOLD_ITALIC");
            }
            JSONObject jSONObject2 = this.f10507m;
            if (jSONObject2 != null) {
                jSONObject.put(av.f13216t, jSONObject2);
            }
        } catch (JSONException unused) {
        }
        return jSONObject;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.f10496a), Integer.valueOf(this.f10497b), Integer.valueOf(this.f10498c), Integer.valueOf(this.f10499d), Integer.valueOf(this.f10500e), Integer.valueOf(this.f10501f), Integer.valueOf(this.f10502g), Integer.valueOf(this.f10503h), this.f10504i, Integer.valueOf(this.j), Integer.valueOf(this.f10505k), String.valueOf(this.f10507m)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(@RecentlyNonNull Parcel parcel, int i10) {
        JSONObject jSONObject = this.f10507m;
        this.f10506l = jSONObject == null ? null : jSONObject.toString();
        int iA = h.A(parcel, 20293);
        float f10 = this.f10496a;
        h.C(parcel, 2, 4);
        parcel.writeFloat(f10);
        int i11 = this.f10497b;
        h.C(parcel, 3, 4);
        parcel.writeInt(i11);
        int i12 = this.f10498c;
        h.C(parcel, 4, 4);
        parcel.writeInt(i12);
        int i13 = this.f10499d;
        h.C(parcel, 5, 4);
        parcel.writeInt(i13);
        int i14 = this.f10500e;
        h.C(parcel, 6, 4);
        parcel.writeInt(i14);
        int i15 = this.f10501f;
        h.C(parcel, 7, 4);
        parcel.writeInt(i15);
        int i16 = this.f10502g;
        h.C(parcel, 8, 4);
        parcel.writeInt(i16);
        int i17 = this.f10503h;
        h.C(parcel, 9, 4);
        parcel.writeInt(i17);
        h.w(parcel, 10, this.f10504i);
        int i18 = this.j;
        h.C(parcel, 11, 4);
        parcel.writeInt(i18);
        int i19 = this.f10505k;
        h.C(parcel, 12, 4);
        parcel.writeInt(i19);
        h.w(parcel, 13, this.f10506l);
        h.B(parcel, iA);
    }
}
