package com.rubensousa.dpadrecyclerview;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes3.dex */
public final class ParentAlignment implements Parcelable {
    public static final a CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f21121a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f21122b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f21123c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f21124d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f21125e;

    public static final class a implements Parcelable.Creator<ParentAlignment> {
        @Override // android.os.Parcelable.Creator
        public final ParentAlignment createFromParcel(Parcel parcel) {
            return new ParentAlignment((b) b.f21131f.get(parcel.readInt()), parcel.readInt(), parcel.readFloat(), parcel.readByte() != 0, parcel.readByte() != 0);
        }

        @Override // android.os.Parcelable.Creator
        public final ParentAlignment[] newArray(int i10) {
            return new ParentAlignment[i10];
        }
    }

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f21126a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final b f21127b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f21128c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final b f21129d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ b[] f21130e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final /* synthetic */ jc.a f21131f;

        static {
            b bVar = new b("NONE", 0);
            f21126a = bVar;
            b bVar2 = new b("MIN", 1);
            f21127b = bVar2;
            b bVar3 = new b("MAX", 2);
            f21128c = bVar3;
            b bVar4 = new b("MIN_MAX", 3);
            f21129d = bVar4;
            b[] bVarArr = {bVar, bVar2, bVar3, bVar4};
            f21130e = bVarArr;
            f21131f = new jc.a(bVarArr);
        }

        public b() {
            throw null;
        }

        public static b valueOf(String str) {
            return (b) Enum.valueOf(b.class, str);
        }

        public static b[] values() {
            return (b[]) f21130e.clone();
        }
    }

    public ParentAlignment(b bVar, int i10, float f10, boolean z10, boolean z11) {
        this.f21121a = bVar;
        this.f21122b = i10;
        this.f21123c = f10;
        this.f21124d = z10;
        this.f21125e = z11;
        if (0.0f > f10 || f10 > 1.0f) {
            throw new IllegalArgumentException("fraction must be a value between 0f and 1f");
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ParentAlignment)) {
            return false;
        }
        ParentAlignment parentAlignment = (ParentAlignment) obj;
        return this.f21121a == parentAlignment.f21121a && this.f21122b == parentAlignment.f21122b && Float.compare(this.f21123c, parentAlignment.f21123c) == 0 && this.f21124d == parentAlignment.f21124d && this.f21125e == parentAlignment.f21125e;
    }

    public final int hashCode() {
        return ((((Float.floatToIntBits(this.f21123c) + (((this.f21121a.hashCode() * 31) + this.f21122b) * 31)) * 31) + (this.f21124d ? 1231 : 1237)) * 31) + (this.f21125e ? 1231 : 1237);
    }

    public final String toString() {
        return "ParentAlignment(edge=" + this.f21121a + ", offset=" + this.f21122b + ", fraction=" + this.f21123c + ", isFractionEnabled=" + this.f21124d + ", preferKeylineOverEdge=" + this.f21125e + ")";
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f21121a.ordinal());
        parcel.writeInt(this.f21122b);
        parcel.writeFloat(this.f21123c);
        parcel.writeByte(this.f21124d ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f21125e ? (byte) 1 : (byte) 0);
    }
}
