package studio.scillarium.ottnavigator.ui;

import ah.e2;
import ah.i0;
import ah.v1;
import android.os.Parcel;
import android.os.Parcelable;
import androidx.mediarouter.media.x;
import cc.n;
import java.io.Serializable;
import kotlin.jvm.internal.l;
import ng.c;
import ng.e;

/* JADX INFO: loaded from: classes4.dex */
public final class Bread implements Serializable, Parcelable {
    public static final Parcelable.Creator<Bread> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f33638a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f33639b;

    public static final class a implements Parcelable.Creator<Bread> {
        @Override // android.os.Parcelable.Creator
        public final Bread createFromParcel(Parcel parcel) {
            return new Bread(parcel.readString(), parcel.readString());
        }

        @Override // android.os.Parcelable.Creator
        public final Bread[] newArray(int i10) {
            return new Bread[i10];
        }
    }

    public static final class b {
        /* JADX WARN: Code duplicated, block: B:10:0x002e  */
        public static Bread a(e eVar, Bread bread) {
            c cVar;
            e2.f761a.getClass();
            e2.f769i.getClass();
            String str = null;
            if (v1.h(eVar)) {
                String str2 = bread != null ? bread.f33638a : null;
                n nVar = ng.b.f29012a;
                if (l.a(str2, ((c) nVar.getValue()).f29019c)) {
                    cVar = (c) nVar.getValue();
                } else {
                    cVar = eVar.f29048f;
                }
            } else {
                cVar = eVar.f29048f;
            }
            if (cVar != null) {
                str = cVar.f29019c;
            } else {
                c cVar2 = eVar.f29048f;
                if (cVar2 != null) {
                    str = cVar2.f29019c;
                }
            }
            return new Bread(str, eVar.f29043a);
        }
    }

    public Bread(String str, String str2) {
        this.f33638a = str;
        this.f33639b = str2;
    }

    public final c G() {
        e2.f761a.getClass();
        return i0.g(e2.f765e, this.f33638a, null, 2);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        return x.d("Bread{", this.f33638a, "/", this.f33639b, "}");
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f33638a);
        parcel.writeString(this.f33639b);
    }
}
