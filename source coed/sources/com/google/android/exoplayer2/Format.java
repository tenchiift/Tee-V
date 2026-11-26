package com.google.android.exoplayer2;

import a0.g;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.video.ColorInfo;
import d7.j0;
import d7.s;
import h5.i;
import h5.o;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class Format implements Parcelable {
    public static final Parcelable.Creator<Format> CREATOR = new a();
    public final int A;
    public final int B;
    public final int C;
    public final int D;
    public final Class<? extends i> E;
    public int F;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9415a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9416b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9417c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9418d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f9419e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f9420f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f9421g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f9422h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f9423i;
    public final Metadata j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f9424k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f9425l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f9426m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final List<byte[]> f9427n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final DrmInitData f9428o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final long f9429p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f9430q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f9431r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final float f9432s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f9433t;
    public final float u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final byte[] f9434v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final int f9435w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final ColorInfo f9436x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f9437y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f9438z;

    public class a implements Parcelable.Creator<Format> {
        @Override // android.os.Parcelable.Creator
        public final Format createFromParcel(Parcel parcel) {
            return new Format(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final Format[] newArray(int i10) {
            return new Format[i10];
        }
    }

    public static final class b {
        public int A;
        public int B;
        public Class<? extends i> D;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f9439a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f9440b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f9441c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f9442d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f9443e;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public String f9446h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Metadata f9447i;
        public String j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public String f9448k;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public List<byte[]> f9450m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public DrmInitData f9451n;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public int f9456s;
        public byte[] u;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public ColorInfo f9459w;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f9444f = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f9445g = -1;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f9449l = -1;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public long f9452o = Long.MAX_VALUE;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f9453p = -1;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f9454q = -1;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public float f9455r = -1.0f;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public float f9457t = 1.0f;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public int f9458v = -1;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public int f9460x = -1;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public int f9461y = -1;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public int f9462z = -1;
        public int C = -1;
    }

    public Format(Parcel parcel) {
        this.f9415a = parcel.readString();
        this.f9416b = parcel.readString();
        this.f9417c = parcel.readString();
        this.f9418d = parcel.readInt();
        this.f9419e = parcel.readInt();
        int i10 = parcel.readInt();
        this.f9420f = i10;
        int i11 = parcel.readInt();
        this.f9421g = i11;
        this.f9422h = i11 != -1 ? i11 : i10;
        this.f9423i = parcel.readString();
        this.j = (Metadata) parcel.readParcelable(Metadata.class.getClassLoader());
        this.f9424k = parcel.readString();
        this.f9425l = parcel.readString();
        this.f9426m = parcel.readInt();
        int i12 = parcel.readInt();
        this.f9427n = new ArrayList(i12);
        for (int i13 = 0; i13 < i12; i13++) {
            List<byte[]> list = this.f9427n;
            byte[] bArrCreateByteArray = parcel.createByteArray();
            bArrCreateByteArray.getClass();
            list.add(bArrCreateByteArray);
        }
        DrmInitData drmInitData = (DrmInitData) parcel.readParcelable(DrmInitData.class.getClassLoader());
        this.f9428o = drmInitData;
        this.f9429p = parcel.readLong();
        this.f9430q = parcel.readInt();
        this.f9431r = parcel.readInt();
        this.f9432s = parcel.readFloat();
        this.f9433t = parcel.readInt();
        this.u = parcel.readFloat();
        int i14 = j0.f21513a;
        this.f9434v = parcel.readInt() != 0 ? parcel.createByteArray() : null;
        this.f9435w = parcel.readInt();
        this.f9436x = (ColorInfo) parcel.readParcelable(ColorInfo.class.getClassLoader());
        this.f9437y = parcel.readInt();
        this.f9438z = parcel.readInt();
        this.A = parcel.readInt();
        this.B = parcel.readInt();
        this.C = parcel.readInt();
        this.D = parcel.readInt();
        this.E = drmInitData != null ? o.class : null;
    }

    public Format(b bVar) {
        this.f9415a = bVar.f9439a;
        this.f9416b = bVar.f9440b;
        this.f9417c = j0.F(bVar.f9441c);
        this.f9418d = bVar.f9442d;
        this.f9419e = bVar.f9443e;
        int i10 = bVar.f9444f;
        this.f9420f = i10;
        int i11 = bVar.f9445g;
        this.f9421g = i11;
        this.f9422h = i11 != -1 ? i11 : i10;
        this.f9423i = bVar.f9446h;
        this.j = bVar.f9447i;
        this.f9424k = bVar.j;
        this.f9425l = bVar.f9448k;
        this.f9426m = bVar.f9449l;
        List<byte[]> list = bVar.f9450m;
        this.f9427n = list == null ? Collections.EMPTY_LIST : list;
        DrmInitData drmInitData = bVar.f9451n;
        this.f9428o = drmInitData;
        this.f9429p = bVar.f9452o;
        this.f9430q = bVar.f9453p;
        this.f9431r = bVar.f9454q;
        this.f9432s = bVar.f9455r;
        int i12 = bVar.f9456s;
        this.f9433t = i12 == -1 ? 0 : i12;
        float f10 = bVar.f9457t;
        this.u = f10 == -1.0f ? 1.0f : f10;
        this.f9434v = bVar.u;
        this.f9435w = bVar.f9458v;
        this.f9436x = bVar.f9459w;
        this.f9437y = bVar.f9460x;
        this.f9438z = bVar.f9461y;
        this.A = bVar.f9462z;
        int i13 = bVar.A;
        this.B = i13 == -1 ? 0 : i13;
        int i14 = bVar.B;
        this.C = i14 != -1 ? i14 : 0;
        this.D = bVar.C;
        Class<? extends i> cls = bVar.D;
        if (cls != null || drmInitData == null) {
            this.E = cls;
        } else {
            this.E = o.class;
        }
    }

    public final b a() {
        b bVar = new b();
        bVar.f9439a = this.f9415a;
        bVar.f9440b = this.f9416b;
        bVar.f9441c = this.f9417c;
        bVar.f9442d = this.f9418d;
        bVar.f9443e = this.f9419e;
        bVar.f9444f = this.f9420f;
        bVar.f9445g = this.f9421g;
        bVar.f9446h = this.f9423i;
        bVar.f9447i = this.j;
        bVar.j = this.f9424k;
        bVar.f9448k = this.f9425l;
        bVar.f9449l = this.f9426m;
        bVar.f9450m = this.f9427n;
        bVar.f9451n = this.f9428o;
        bVar.f9452o = this.f9429p;
        bVar.f9453p = this.f9430q;
        bVar.f9454q = this.f9431r;
        bVar.f9455r = this.f9432s;
        bVar.f9456s = this.f9433t;
        bVar.f9457t = this.u;
        bVar.u = this.f9434v;
        bVar.f9458v = this.f9435w;
        bVar.f9459w = this.f9436x;
        bVar.f9460x = this.f9437y;
        bVar.f9461y = this.f9438z;
        bVar.f9462z = this.A;
        bVar.A = this.B;
        bVar.B = this.C;
        bVar.C = this.D;
        bVar.D = this.E;
        return bVar;
    }

    public final boolean c(Format format) {
        List<byte[]> list = this.f9427n;
        if (list.size() != format.f9427n.size()) {
            return false;
        }
        for (int i10 = 0; i10 < list.size(); i10++) {
            if (!Arrays.equals(list.get(i10), format.f9427n.get(i10))) {
                return false;
            }
        }
        return true;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0052  */
    public final Format e(Format format) {
        String str;
        String str2;
        int i10;
        int i11;
        if (this == format) {
            return this;
        }
        int iH = s.h(this.f9425l);
        String str3 = format.f9415a;
        Metadata metadata = format.j;
        String str4 = format.f9416b;
        if (str4 == null) {
            str4 = this.f9416b;
        }
        if ((iH != 3 && iH != 1) || (str = format.f9417c) == null) {
            str = this.f9417c;
        }
        int i12 = this.f9420f;
        if (i12 == -1) {
            i12 = format.f9420f;
        }
        int i13 = this.f9421g;
        if (i13 == -1) {
            i13 = format.f9421g;
        }
        String str5 = this.f9423i;
        if (str5 == null) {
            String strR = j0.r(iH, format.f9423i);
            if (j0.M(strR).length == 1) {
                str5 = strR;
            }
        }
        Metadata metadata2 = this.j;
        if (metadata2 != null) {
            if (metadata == null) {
                metadata = metadata2;
            } else {
                Metadata.Entry[] entryArr = metadata.f9548a;
                if (entryArr.length == 0) {
                    metadata = metadata2;
                } else {
                    Metadata.Entry[] entryArr2 = metadata2.f9548a;
                    int i14 = j0.f21513a;
                    Object[] objArrCopyOf = Arrays.copyOf(entryArr2, entryArr2.length + entryArr.length);
                    System.arraycopy(entryArr, 0, objArrCopyOf, entryArr2.length, entryArr.length);
                    metadata = new Metadata((Metadata.Entry[]) objArrCopyOf);
                }
            }
        }
        float f10 = this.f9432s;
        if (f10 == -1.0f && iH == 2) {
            f10 = format.f9432s;
        }
        int i15 = this.f9418d | format.f9418d;
        int i16 = this.f9419e | format.f9419e;
        DrmInitData drmInitData = format.f9428o;
        ArrayList arrayList = new ArrayList();
        if (drmInitData != null) {
            str2 = drmInitData.f9465c;
            DrmInitData.SchemeData[] schemeDataArr = drmInitData.f9463a;
            int length = schemeDataArr.length;
            int i17 = 0;
            while (i17 < length) {
                DrmInitData.SchemeData[] schemeDataArr2 = schemeDataArr;
                DrmInitData.SchemeData schemeData = schemeDataArr2[i17];
                int i18 = length;
                if (schemeData.f9471e != null) {
                    arrayList.add(schemeData);
                }
                i17++;
                schemeDataArr = schemeDataArr2;
                length = i18;
            }
        } else {
            str2 = null;
        }
        DrmInitData drmInitData2 = this.f9428o;
        if (drmInitData2 != null) {
            if (str2 == null) {
                str2 = drmInitData2.f9465c;
            }
            int size = arrayList.size();
            DrmInitData.SchemeData[] schemeDataArr3 = drmInitData2.f9463a;
            int length2 = schemeDataArr3.length;
            int i19 = 0;
            while (i19 < length2) {
                int i20 = i19;
                DrmInitData.SchemeData schemeData2 = schemeDataArr3[i20];
                DrmInitData.SchemeData[] schemeDataArr4 = schemeDataArr3;
                if (schemeData2.f9471e != null) {
                    UUID uuid = schemeData2.f9468b;
                    i11 = length2;
                    int i21 = 0;
                    while (true) {
                        if (i21 >= size) {
                            i10 = size;
                            arrayList.add(schemeData2);
                            break;
                        }
                        i10 = size;
                        if (((DrmInitData.SchemeData) arrayList.get(i21)).f9468b.equals(uuid)) {
                            break;
                        }
                        i21++;
                        size = i10;
                    }
                } else {
                    i10 = size;
                    i11 = length2;
                }
                i19 = i20 + 1;
                schemeDataArr3 = schemeDataArr4;
                length2 = i11;
                size = i10;
            }
        }
        DrmInitData drmInitData3 = arrayList.isEmpty() ? null : new DrmInitData(str2, arrayList);
        b bVarA = a();
        bVarA.f9439a = str3;
        bVarA.f9440b = str4;
        bVarA.f9441c = str;
        bVarA.f9442d = i15;
        bVarA.f9443e = i16;
        bVarA.f9444f = i12;
        bVarA.f9445g = i13;
        bVarA.f9446h = str5;
        bVarA.f9447i = metadata;
        bVarA.f9451n = drmInitData3;
        bVarA.f9455r = f10;
        return new Format(bVarA);
    }

    public final boolean equals(Object obj) {
        int i10;
        if (this == obj) {
            return true;
        }
        if (obj != null && Format.class == obj.getClass()) {
            Format format = (Format) obj;
            int i11 = this.F;
            if ((i11 == 0 || (i10 = format.F) == 0 || i11 == i10) && this.f9418d == format.f9418d && this.f9419e == format.f9419e && this.f9420f == format.f9420f && this.f9421g == format.f9421g && this.f9426m == format.f9426m && this.f9429p == format.f9429p && this.f9430q == format.f9430q && this.f9431r == format.f9431r && this.f9433t == format.f9433t && this.f9435w == format.f9435w && this.f9437y == format.f9437y && this.f9438z == format.f9438z && this.A == format.A && this.B == format.B && this.C == format.C && this.D == format.D && Float.compare(this.f9432s, format.f9432s) == 0 && Float.compare(this.u, format.u) == 0 && j0.a(this.E, format.E) && j0.a(this.f9415a, format.f9415a) && j0.a(this.f9416b, format.f9416b) && j0.a(this.f9423i, format.f9423i) && j0.a(this.f9424k, format.f9424k) && j0.a(this.f9425l, format.f9425l) && j0.a(this.f9417c, format.f9417c) && Arrays.equals(this.f9434v, format.f9434v) && j0.a(this.j, format.j) && j0.a(this.f9436x, format.f9436x) && j0.a(this.f9428o, format.f9428o) && c(format)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.F == 0) {
            String str = this.f9415a;
            int iHashCode = (527 + (str == null ? 0 : str.hashCode())) * 31;
            String str2 = this.f9416b;
            int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
            String str3 = this.f9417c;
            int iHashCode3 = (((((((((iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31) + this.f9418d) * 31) + this.f9419e) * 31) + this.f9420f) * 31) + this.f9421g) * 31;
            String str4 = this.f9423i;
            int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
            Metadata metadata = this.j;
            int iHashCode5 = (iHashCode4 + (metadata == null ? 0 : Arrays.hashCode(metadata.f9548a))) * 31;
            String str5 = this.f9424k;
            int iHashCode6 = (iHashCode5 + (str5 == null ? 0 : str5.hashCode())) * 31;
            String str6 = this.f9425l;
            int iFloatToIntBits = (((((((((((((((Float.floatToIntBits(this.u) + ((((Float.floatToIntBits(this.f9432s) + ((((((((((iHashCode6 + (str6 == null ? 0 : str6.hashCode())) * 31) + this.f9426m) * 31) + ((int) this.f9429p)) * 31) + this.f9430q) * 31) + this.f9431r) * 31)) * 31) + this.f9433t) * 31)) * 31) + this.f9435w) * 31) + this.f9437y) * 31) + this.f9438z) * 31) + this.A) * 31) + this.B) * 31) + this.C) * 31) + this.D) * 31;
            Class<? extends i> cls = this.E;
            this.F = iFloatToIntBits + (cls != null ? cls.hashCode() : 0);
        }
        return this.F;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Format(");
        sb2.append(this.f9415a);
        sb2.append(", ");
        sb2.append(this.f9416b);
        sb2.append(", ");
        sb2.append(this.f9424k);
        sb2.append(", ");
        sb2.append(this.f9425l);
        sb2.append(", ");
        sb2.append(this.f9423i);
        sb2.append(", ");
        sb2.append(this.f9422h);
        sb2.append(", ");
        sb2.append(this.f9417c);
        sb2.append(", [");
        sb2.append(this.f9430q);
        sb2.append(", ");
        sb2.append(this.f9431r);
        sb2.append(", ");
        sb2.append(this.f9432s);
        sb2.append("], [");
        sb2.append(this.f9437y);
        sb2.append(", ");
        return g.c(sb2, this.f9438z, "])");
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9415a);
        parcel.writeString(this.f9416b);
        parcel.writeString(this.f9417c);
        parcel.writeInt(this.f9418d);
        parcel.writeInt(this.f9419e);
        parcel.writeInt(this.f9420f);
        parcel.writeInt(this.f9421g);
        parcel.writeString(this.f9423i);
        parcel.writeParcelable(this.j, 0);
        parcel.writeString(this.f9424k);
        parcel.writeString(this.f9425l);
        parcel.writeInt(this.f9426m);
        List<byte[]> list = this.f9427n;
        int size = list.size();
        parcel.writeInt(size);
        for (int i11 = 0; i11 < size; i11++) {
            parcel.writeByteArray(list.get(i11));
        }
        parcel.writeParcelable(this.f9428o, 0);
        parcel.writeLong(this.f9429p);
        parcel.writeInt(this.f9430q);
        parcel.writeInt(this.f9431r);
        parcel.writeFloat(this.f9432s);
        parcel.writeInt(this.f9433t);
        parcel.writeFloat(this.u);
        byte[] bArr = this.f9434v;
        int i12 = bArr != null ? 1 : 0;
        int i13 = j0.f21513a;
        parcel.writeInt(i12);
        if (bArr != null) {
            parcel.writeByteArray(bArr);
        }
        parcel.writeInt(this.f9435w);
        parcel.writeParcelable(this.f9436x, i10);
        parcel.writeInt(this.f9437y);
        parcel.writeInt(this.f9438z);
        parcel.writeInt(this.A);
        parcel.writeInt(this.B);
        parcel.writeInt(this.C);
        parcel.writeInt(this.D);
    }
}
