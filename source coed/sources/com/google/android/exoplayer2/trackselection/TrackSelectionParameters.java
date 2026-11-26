package com.google.android.exoplayer2.trackselection;

import android.os.Parcel;
import android.os.Parcelable;
import com.huawei.hms.framework.common.NetworkUtil;
import d7.j0;
import java.util.ArrayList;
import q9.l0;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public class TrackSelectionParameters implements Parcelable {
    public static final Parcelable.Creator<TrackSelectionParameters> CREATOR;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f10038a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f10039b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f10040c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f10041d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f10042e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f10043f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f10044g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f10045h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f10046i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f10047k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final r<String> f10048l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final r<String> f10049m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f10050n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f10051o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f10052p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final r<String> f10053q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final r<String> f10054r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f10055s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f10056t;
    public final boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final boolean f10057v;

    public class a implements Parcelable.Creator<TrackSelectionParameters> {
        @Override // android.os.Parcelable.Creator
        public final TrackSelectionParameters createFromParcel(Parcel parcel) {
            return new TrackSelectionParameters(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final TrackSelectionParameters[] newArray(int i10) {
            return new TrackSelectionParameters[i10];
        }
    }

    public static class b {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f10062e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f10063f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f10064g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f10065h;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public r<String> f10068l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public r<String> f10069m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f10070n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f10071o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f10072p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public r<String> f10073q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public r<String> f10074r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public int f10075s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public boolean f10076t;
        public boolean u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public boolean f10077v;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f10058a = NetworkUtil.UNAVAILABLE;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f10059b = NetworkUtil.UNAVAILABLE;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f10060c = NetworkUtil.UNAVAILABLE;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f10061d = NetworkUtil.UNAVAILABLE;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f10066i = NetworkUtil.UNAVAILABLE;
        public int j = NetworkUtil.UNAVAILABLE;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f10067k = true;

        @Deprecated
        public b() {
            r.b bVar = r.f31581b;
            l0 l0Var = l0.f31543e;
            this.f10068l = l0Var;
            this.f10069m = l0Var;
            this.f10070n = 0;
            this.f10071o = NetworkUtil.UNAVAILABLE;
            this.f10072p = NetworkUtil.UNAVAILABLE;
            this.f10073q = l0Var;
            this.f10074r = l0Var;
            this.f10075s = 0;
            this.f10076t = false;
            this.u = false;
            this.f10077v = false;
        }

        public b a(String... strArr) {
            r.b bVar = r.f31581b;
            r.a aVar = new r.a();
            strArr.getClass();
            for (String str : strArr) {
                str.getClass();
                aVar.b(j0.F(str));
            }
            this.f10069m = aVar.c();
            return this;
        }

        public b b(int i10, int i11) {
            this.f10066i = i10;
            this.j = i11;
            this.f10067k = true;
            return this;
        }
    }

    static {
        r.b bVar = r.f31581b;
        l0 l0Var = l0.f31543e;
        CREATOR = new a();
    }

    public TrackSelectionParameters(Parcel parcel) {
        ArrayList arrayList = new ArrayList();
        parcel.readList(arrayList, null);
        this.f10049m = r.H(arrayList);
        this.f10050n = parcel.readInt();
        ArrayList arrayList2 = new ArrayList();
        parcel.readList(arrayList2, null);
        this.f10054r = r.H(arrayList2);
        this.f10055s = parcel.readInt();
        int i10 = j0.f21513a;
        this.f10056t = parcel.readInt() != 0;
        this.f10038a = parcel.readInt();
        this.f10039b = parcel.readInt();
        this.f10040c = parcel.readInt();
        this.f10041d = parcel.readInt();
        this.f10042e = parcel.readInt();
        this.f10043f = parcel.readInt();
        this.f10044g = parcel.readInt();
        this.f10045h = parcel.readInt();
        this.f10046i = parcel.readInt();
        this.j = parcel.readInt();
        this.f10047k = parcel.readInt() != 0;
        ArrayList arrayList3 = new ArrayList();
        parcel.readList(arrayList3, null);
        this.f10048l = r.H(arrayList3);
        this.f10051o = parcel.readInt();
        this.f10052p = parcel.readInt();
        ArrayList arrayList4 = new ArrayList();
        parcel.readList(arrayList4, null);
        this.f10053q = r.H(arrayList4);
        this.u = parcel.readInt() != 0;
        this.f10057v = parcel.readInt() != 0;
    }

    public TrackSelectionParameters(b bVar) {
        this.f10038a = bVar.f10058a;
        this.f10039b = bVar.f10059b;
        this.f10040c = bVar.f10060c;
        this.f10041d = bVar.f10061d;
        this.f10042e = bVar.f10062e;
        this.f10043f = bVar.f10063f;
        this.f10044g = bVar.f10064g;
        this.f10045h = bVar.f10065h;
        this.f10046i = bVar.f10066i;
        this.j = bVar.j;
        this.f10047k = bVar.f10067k;
        this.f10048l = bVar.f10068l;
        this.f10049m = bVar.f10069m;
        this.f10050n = bVar.f10070n;
        this.f10051o = bVar.f10071o;
        this.f10052p = bVar.f10072p;
        this.f10053q = bVar.f10073q;
        this.f10054r = bVar.f10074r;
        this.f10055s = bVar.f10075s;
        this.f10056t = bVar.f10076t;
        this.u = bVar.u;
        this.f10057v = bVar.f10077v;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            TrackSelectionParameters trackSelectionParameters = (TrackSelectionParameters) obj;
            if (this.f10038a == trackSelectionParameters.f10038a && this.f10039b == trackSelectionParameters.f10039b && this.f10040c == trackSelectionParameters.f10040c && this.f10041d == trackSelectionParameters.f10041d && this.f10042e == trackSelectionParameters.f10042e && this.f10043f == trackSelectionParameters.f10043f && this.f10044g == trackSelectionParameters.f10044g && this.f10045h == trackSelectionParameters.f10045h && this.f10047k == trackSelectionParameters.f10047k && this.f10046i == trackSelectionParameters.f10046i && this.j == trackSelectionParameters.j && this.f10048l.equals(trackSelectionParameters.f10048l) && this.f10049m.equals(trackSelectionParameters.f10049m) && this.f10050n == trackSelectionParameters.f10050n && this.f10051o == trackSelectionParameters.f10051o && this.f10052p == trackSelectionParameters.f10052p && this.f10053q.equals(trackSelectionParameters.f10053q) && this.f10054r.equals(trackSelectionParameters.f10054r) && this.f10055s == trackSelectionParameters.f10055s && this.f10056t == trackSelectionParameters.f10056t && this.u == trackSelectionParameters.u && this.f10057v == trackSelectionParameters.f10057v) {
                return true;
            }
        }
        return false;
    }

    public int hashCode() {
        return ((((((((this.f10054r.hashCode() + ((this.f10053q.hashCode() + ((((((((this.f10049m.hashCode() + ((this.f10048l.hashCode() + ((((((((((((((((((((((this.f10038a + 31) * 31) + this.f10039b) * 31) + this.f10040c) * 31) + this.f10041d) * 31) + this.f10042e) * 31) + this.f10043f) * 31) + this.f10044g) * 31) + this.f10045h) * 31) + (this.f10047k ? 1 : 0)) * 31) + this.f10046i) * 31) + this.j) * 31)) * 31)) * 31) + this.f10050n) * 31) + this.f10051o) * 31) + this.f10052p) * 31)) * 31)) * 31) + this.f10055s) * 31) + (this.f10056t ? 1 : 0)) * 31) + (this.u ? 1 : 0)) * 31) + (this.f10057v ? 1 : 0);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i10) {
        parcel.writeList(this.f10049m);
        parcel.writeInt(this.f10050n);
        parcel.writeList(this.f10054r);
        parcel.writeInt(this.f10055s);
        int i11 = j0.f21513a;
        parcel.writeInt(this.f10056t ? 1 : 0);
        parcel.writeInt(this.f10038a);
        parcel.writeInt(this.f10039b);
        parcel.writeInt(this.f10040c);
        parcel.writeInt(this.f10041d);
        parcel.writeInt(this.f10042e);
        parcel.writeInt(this.f10043f);
        parcel.writeInt(this.f10044g);
        parcel.writeInt(this.f10045h);
        parcel.writeInt(this.f10046i);
        parcel.writeInt(this.j);
        parcel.writeInt(this.f10047k ? 1 : 0);
        parcel.writeList(this.f10048l);
        parcel.writeInt(this.f10051o);
        parcel.writeInt(this.f10052p);
        parcel.writeList(this.f10053q);
        parcel.writeInt(this.u ? 1 : 0);
        parcel.writeInt(this.f10057v ? 1 : 0);
    }
}
