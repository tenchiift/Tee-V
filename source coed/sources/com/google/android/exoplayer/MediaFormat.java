package com.google.android.exoplayer;

import a0.g;
import android.annotation.TargetApi;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import b5.r;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class MediaFormat implements Parcelable {
    public static final Parcelable.Creator<MediaFormat> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9385a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9386b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f9387c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9388d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f9389e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final List<byte[]> f9390f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f9391g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f9392h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f9393i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f9394k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f9395l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f9396m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f9397n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final byte[] f9398o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ColorInfo f9399p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f9400q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f9401r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f9402s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f9403t;
    public final int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final String f9404v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final long f9405w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f9406x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public android.media.MediaFormat f9407y;

    public static class a implements Parcelable.Creator<MediaFormat> {
        @Override // android.os.Parcelable.Creator
        public final MediaFormat createFromParcel(Parcel parcel) {
            return new MediaFormat(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final MediaFormat[] newArray(int i10) {
            return new MediaFormat[i10];
        }
    }

    public MediaFormat(Parcel parcel) {
        this.f9385a = parcel.readString();
        this.f9386b = parcel.readString();
        this.f9387c = parcel.readInt();
        this.f9388d = parcel.readInt();
        this.f9389e = parcel.readLong();
        this.f9392h = parcel.readInt();
        this.f9393i = parcel.readInt();
        this.f9395l = parcel.readInt();
        this.f9396m = parcel.readFloat();
        this.f9400q = parcel.readInt();
        this.f9401r = parcel.readInt();
        this.f9404v = parcel.readString();
        this.f9405w = parcel.readLong();
        ArrayList arrayList = new ArrayList();
        this.f9390f = arrayList;
        parcel.readList(arrayList, null);
        this.f9391g = parcel.readInt() == 1;
        this.j = parcel.readInt();
        this.f9394k = parcel.readInt();
        this.f9402s = parcel.readInt();
        this.f9403t = parcel.readInt();
        this.u = parcel.readInt();
        this.f9398o = parcel.readInt() != 0 ? parcel.createByteArray() : null;
        this.f9397n = parcel.readInt();
        this.f9399p = (ColorInfo) parcel.readParcelable(ColorInfo.class.getClassLoader());
    }

    public MediaFormat(String str, String str2, int i10, int i11, long j, int i12, int i13, int i14, float f10, int i15, int i16, String str3, long j10, List<byte[]> list, boolean z10, int i17, int i18, int i19, int i20, int i21, byte[] bArr, int i22, ColorInfo colorInfo) {
        this.f9385a = str;
        if (TextUtils.isEmpty(str2)) {
            throw new IllegalArgumentException();
        }
        this.f9386b = str2;
        this.f9387c = i10;
        this.f9388d = i11;
        this.f9389e = j;
        this.f9392h = i12;
        this.f9393i = i13;
        this.f9395l = i14;
        this.f9396m = f10;
        this.f9400q = i15;
        this.f9401r = i16;
        this.f9404v = str3;
        this.f9405w = j10;
        this.f9390f = list == null ? Collections.EMPTY_LIST : list;
        this.f9391g = z10;
        this.j = i17;
        this.f9394k = i18;
        this.f9402s = i19;
        this.f9403t = i20;
        this.u = i21;
        this.f9398o = bArr;
        this.f9397n = i22;
        this.f9399p = colorInfo;
    }

    public static MediaFormat f(String str, String str2, int i10, int i11, long j, int i12, int i13, List<byte[]> list, String str3, int i14) {
        return new MediaFormat(str, str2, i10, i11, j, -1, -1, -1, -1.0f, i12, i13, str3, Long.MAX_VALUE, list, false, -1, -1, i14, -1, -1, null, -1, null);
    }

    public static MediaFormat g(int i10, long j, long j10, String str, String str2, String str3) {
        return new MediaFormat(str, str2, i10, -1, j, -1, -1, -1, -1.0f, -1, -1, str3, j10, null, false, -1, -1, -1, -1, -1, null, -1, null);
    }

    public static MediaFormat h(String str, long j, int i10, int i11, List list, float f10) {
        return new MediaFormat(null, str, -1, -1, j, i10, i11, -1, f10, -1, -1, null, Long.MAX_VALUE, list, false, -1, -1, -1, -1, -1, null, -1, null);
    }

    public static MediaFormat i(String str, String str2, int i10, int i11, long j, int i12, int i13, List<byte[]> list, int i14, float f10, byte[] bArr, int i15, ColorInfo colorInfo) {
        return new MediaFormat(str, str2, i10, i11, j, i12, i13, i14, f10, -1, -1, null, Long.MAX_VALUE, list, false, -1, -1, -1, -1, -1, bArr, i15, colorInfo);
    }

    @TargetApi(16)
    public static final void j(android.media.MediaFormat mediaFormat, String str, int i10) {
        if (i10 != -1) {
            mediaFormat.setInteger(str, i10);
        }
    }

    public final MediaFormat a() {
        return new MediaFormat(null, this.f9386b, -1, -1, this.f9389e, -1, -1, -1, -1.0f, -1, -1, null, Long.MAX_VALUE, null, true, this.j, this.f9394k, -1, -1, -1, null, this.f9397n, this.f9399p);
    }

    public final MediaFormat c(int i10, int i11) {
        return new MediaFormat(this.f9385a, this.f9386b, this.f9387c, this.f9388d, this.f9389e, this.f9392h, this.f9393i, this.f9395l, this.f9396m, this.f9400q, this.f9401r, this.f9404v, this.f9405w, this.f9390f, this.f9391g, this.j, this.f9394k, this.f9402s, i10, i11, this.f9398o, this.f9397n, this.f9399p);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final MediaFormat e(int i10, int i11) {
        return new MediaFormat(this.f9385a, this.f9386b, this.f9387c, this.f9388d, this.f9389e, this.f9392h, this.f9393i, this.f9395l, this.f9396m, this.f9400q, this.f9401r, this.f9404v, this.f9405w, this.f9390f, this.f9391g, i10, i11, this.f9402s, this.f9403t, this.u, this.f9398o, this.f9397n, this.f9399p);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && MediaFormat.class == obj.getClass()) {
            MediaFormat mediaFormat = (MediaFormat) obj;
            List<byte[]> list = mediaFormat.f9390f;
            if (this.f9391g == mediaFormat.f9391g && this.f9387c == mediaFormat.f9387c && this.f9388d == mediaFormat.f9388d && this.f9389e == mediaFormat.f9389e && this.f9392h == mediaFormat.f9392h && this.f9393i == mediaFormat.f9393i && this.f9395l == mediaFormat.f9395l && this.f9396m == mediaFormat.f9396m && this.j == mediaFormat.j && this.f9394k == mediaFormat.f9394k && this.f9400q == mediaFormat.f9400q && this.f9401r == mediaFormat.f9401r && this.f9402s == mediaFormat.f9402s && this.f9403t == mediaFormat.f9403t && this.u == mediaFormat.u && this.f9405w == mediaFormat.f9405w && r.a(this.f9385a, mediaFormat.f9385a) && r.a(this.f9404v, mediaFormat.f9404v) && r.a(this.f9386b, mediaFormat.f9386b)) {
                List<byte[]> list2 = this.f9390f;
                if (list2.size() == list.size() && r.a(this.f9399p, mediaFormat.f9399p) && Arrays.equals(this.f9398o, mediaFormat.f9398o) && this.f9397n == mediaFormat.f9397n) {
                    for (int i10 = 0; i10 < list2.size(); i10++) {
                        if (!Arrays.equals(list2.get(i10), list.get(i10))) {
                            return false;
                        }
                    }
                    return true;
                }
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f9406x == 0) {
            int i10 = 0;
            String str = this.f9385a;
            int iHashCode = (527 + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.f9386b;
            int iFloatToRawIntBits = (((((((((((((((((((Float.floatToRawIntBits(this.f9396m) + ((((((((((((iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31) + this.f9387c) * 31) + this.f9388d) * 31) + this.f9392h) * 31) + this.f9393i) * 31) + this.f9395l) * 31)) * 31) + ((int) this.f9389e)) * 31) + (this.f9391g ? 1231 : 1237)) * 31) + this.j) * 31) + this.f9394k) * 31) + this.f9400q) * 31) + this.f9401r) * 31) + this.f9402s) * 31) + this.f9403t) * 31) + this.u) * 31;
            String str3 = this.f9404v;
            int iHashCode2 = ((iFloatToRawIntBits + (str3 == null ? 0 : str3.hashCode())) * 31) + ((int) this.f9405w);
            while (true) {
                List<byte[]> list = this.f9390f;
                if (i10 >= list.size()) {
                    break;
                }
                iHashCode2 = (iHashCode2 * 31) + Arrays.hashCode(list.get(i10));
                i10++;
            }
            this.f9406x = ((Arrays.hashCode(this.f9398o) + (iHashCode2 * 31)) * 31) + this.f9397n;
        }
        return this.f9406x;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("MediaFormat(");
        sb2.append(this.f9385a);
        sb2.append(", ");
        sb2.append(this.f9386b);
        sb2.append(", ");
        sb2.append(this.f9387c);
        sb2.append(", ");
        sb2.append(this.f9388d);
        sb2.append(", ");
        sb2.append(this.f9392h);
        sb2.append(", ");
        sb2.append(this.f9393i);
        sb2.append(", ");
        sb2.append(this.f9395l);
        sb2.append(", ");
        sb2.append(this.f9396m);
        sb2.append(", ");
        sb2.append(this.f9400q);
        sb2.append(", ");
        sb2.append(this.f9401r);
        sb2.append(", ");
        sb2.append(this.f9404v);
        sb2.append(", ");
        sb2.append(this.f9389e);
        sb2.append(", ");
        sb2.append(this.f9391g);
        sb2.append(", ");
        sb2.append(this.j);
        sb2.append(", ");
        sb2.append(this.f9394k);
        sb2.append(", ");
        sb2.append(this.f9402s);
        sb2.append(", ");
        sb2.append(this.f9403t);
        sb2.append(", ");
        return g.c(sb2, this.u, ")");
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9385a);
        parcel.writeString(this.f9386b);
        parcel.writeInt(this.f9387c);
        parcel.writeInt(this.f9388d);
        parcel.writeLong(this.f9389e);
        parcel.writeInt(this.f9392h);
        parcel.writeInt(this.f9393i);
        parcel.writeInt(this.f9395l);
        parcel.writeFloat(this.f9396m);
        parcel.writeInt(this.f9400q);
        parcel.writeInt(this.f9401r);
        parcel.writeString(this.f9404v);
        parcel.writeLong(this.f9405w);
        parcel.writeList(this.f9390f);
        parcel.writeInt(this.f9391g ? 1 : 0);
        parcel.writeInt(this.j);
        parcel.writeInt(this.f9394k);
        parcel.writeInt(this.f9402s);
        parcel.writeInt(this.f9403t);
        parcel.writeInt(this.u);
        byte[] bArr = this.f9398o;
        parcel.writeInt(bArr != null ? 1 : 0);
        if (bArr != null) {
            parcel.writeByteArray(bArr);
        }
        parcel.writeInt(this.f9397n);
        parcel.writeParcelable(this.f9399p, i10);
    }
}
