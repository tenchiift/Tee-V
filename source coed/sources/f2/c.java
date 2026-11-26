package f2;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.SparseIntArray;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class c extends b {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseIntArray f22643d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Parcel f22644e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f22645f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f22646g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f22647h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f22648i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22649k;

    public c(Parcel parcel) {
        this(parcel, parcel.dataPosition(), parcel.dataSize(), "", new v.a(), new v.a(), new v.a());
    }

    public c(Parcel parcel, int i10, int i11, String str, v.a<String, Method> aVar, v.a<String, Method> aVar2, v.a<String, Class> aVar3) {
        super(aVar, aVar2, aVar3);
        this.f22643d = new SparseIntArray();
        this.f22648i = -1;
        this.f22649k = -1;
        this.f22644e = parcel;
        this.f22645f = i10;
        this.f22646g = i11;
        this.j = i10;
        this.f22647h = str;
    }

    @Override // f2.b
    public final c a() {
        Parcel parcel = this.f22644e;
        int iDataPosition = parcel.dataPosition();
        int i10 = this.j;
        if (i10 == this.f22645f) {
            i10 = this.f22646g;
        }
        return new c(parcel, iDataPosition, i10, a0.a.c(new StringBuilder(), this.f22647h, "  "), this.f22640a, this.f22641b, this.f22642c);
    }

    @Override // f2.b
    public final boolean e() {
        return this.f22644e.readInt() != 0;
    }

    @Override // f2.b
    public final byte[] f() {
        Parcel parcel = this.f22644e;
        int i10 = parcel.readInt();
        if (i10 < 0) {
            return null;
        }
        byte[] bArr = new byte[i10];
        parcel.readByteArray(bArr);
        return bArr;
    }

    @Override // f2.b
    public final CharSequence g() {
        return (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(this.f22644e);
    }

    @Override // f2.b
    public final boolean h(int i10) {
        while (this.j < this.f22646g) {
            int i11 = this.f22649k;
            if (i11 == i10) {
                return true;
            }
            if (String.valueOf(i11).compareTo(String.valueOf(i10)) > 0) {
                return false;
            }
            int i12 = this.j;
            Parcel parcel = this.f22644e;
            parcel.setDataPosition(i12);
            int i13 = parcel.readInt();
            this.f22649k = parcel.readInt();
            this.j += i13;
        }
        return this.f22649k == i10;
    }

    @Override // f2.b
    public final int i() {
        return this.f22644e.readInt();
    }

    @Override // f2.b
    public final <T extends Parcelable> T k() {
        return (T) this.f22644e.readParcelable(c.class.getClassLoader());
    }

    @Override // f2.b
    public final String l() {
        return this.f22644e.readString();
    }

    @Override // f2.b
    public final void n(int i10) {
        w();
        this.f22648i = i10;
        this.f22643d.put(i10, this.f22644e.dataPosition());
        r(0);
        r(i10);
    }

    @Override // f2.b
    public final void o(boolean z10) {
        this.f22644e.writeInt(z10 ? 1 : 0);
    }

    @Override // f2.b
    public final void p(byte[] bArr) {
        Parcel parcel = this.f22644e;
        if (bArr == null) {
            parcel.writeInt(-1);
        } else {
            parcel.writeInt(bArr.length);
            parcel.writeByteArray(bArr);
        }
    }

    @Override // f2.b
    public final void q(CharSequence charSequence) {
        TextUtils.writeToParcel(charSequence, this.f22644e, 0);
    }

    @Override // f2.b
    public final void r(int i10) {
        this.f22644e.writeInt(i10);
    }

    @Override // f2.b
    public final void t(Parcelable parcelable) {
        this.f22644e.writeParcelable(parcelable, 0);
    }

    @Override // f2.b
    public final void u(String str) {
        this.f22644e.writeString(str);
    }

    public final void w() {
        int i10 = this.f22648i;
        if (i10 >= 0) {
            int i11 = this.f22643d.get(i10);
            Parcel parcel = this.f22644e;
            int iDataPosition = parcel.dataPosition();
            parcel.setDataPosition(i11);
            parcel.writeInt(iDataPosition - i11);
            parcel.setDataPosition(iDataPosition);
        }
    }
}
