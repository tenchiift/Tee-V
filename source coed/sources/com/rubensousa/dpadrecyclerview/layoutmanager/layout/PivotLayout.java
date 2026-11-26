package com.rubensousa.dpadrecyclerview.layoutmanager.layout;

import ab.c;
import ab.e;
import android.os.Parcel;
import android.os.Parcelable;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import bb.b;
import com.rubensousa.dpadrecyclerview.layoutmanager.PivotLayoutManager;
import db.f;
import db.h;
import java.util.ArrayList;
import za.m;

/* JADX INFO: loaded from: classes3.dex */
public final class PivotLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final PivotLayoutManager f21149a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final b f21150b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f21151c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e f21152d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final hb.b f21153e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final db.b f21154f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final a f21155g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f21156h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public h f21157i;
    public final ArrayList j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Integer f21158k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f21159l;

    public static final class SavedState implements Parcelable {
        public static final a CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f21160a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f21161b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f21162c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final za.a f21163d;

        public static final class a implements Parcelable.Creator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final SavedState createFromParcel(Parcel parcel) {
                return new SavedState(parcel.readInt(), parcel.readByte() == 1, parcel.readByte() == 1, (za.a) za.a.f37395d.get(parcel.readInt()));
            }

            @Override // android.os.Parcelable.Creator
            public final SavedState[] newArray(int i10) {
                return new SavedState[i10];
            }
        }

        public SavedState(int i10, boolean z10, boolean z11, za.a aVar) {
            this.f21160a = i10;
            this.f21161b = z10;
            this.f21162c = z11;
            this.f21163d = aVar;
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof SavedState)) {
                return false;
            }
            SavedState savedState = (SavedState) obj;
            return this.f21160a == savedState.f21160a && this.f21161b == savedState.f21161b && this.f21162c == savedState.f21162c && this.f21163d == savedState.f21163d;
        }

        public final int hashCode() {
            return this.f21163d.hashCode() + (((((this.f21160a * 31) + (this.f21161b ? 1231 : 1237)) * 31) + (this.f21162c ? 1231 : 1237)) * 31);
        }

        public final String toString() {
            return "SavedState(selectedPosition=" + this.f21160a + ", isLoopingStart=" + this.f21161b + ", isLoopingAllowed=" + this.f21162c + ", loopDirection=" + this.f21163d + ")";
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeInt(this.f21160a);
            parcel.writeByte(this.f21161b ? (byte) 1 : (byte) 0);
            parcel.writeByte(this.f21162c ? (byte) 1 : (byte) 0);
            parcel.writeInt(this.f21163d.ordinal());
        }
    }

    public final class a implements f {
        public a() {
        }

        @Override // db.f
        public final void a() {
            hb.f fVar = PivotLayout.this.f21153e.f23951k;
            if (fVar != null) {
                hb.f.a aVar = fVar.f23976v;
                e eVar = fVar.f23975t;
                if (fVar.f23940q.f21664b.f493b > 1) {
                    View viewO = fVar.o(eVar.f518d, fVar.f23974s, true);
                    if (viewO != null) {
                        aVar.c(db.b.b(viewO));
                        aVar.d(viewO);
                    }
                    if (fVar.f23977w.c()) {
                        fVar.f3818a = eVar.f518d;
                        fVar.f();
                    }
                }
            }
        }

        @Override // db.f
        public final void b(View view) {
            RecyclerView.d0 d0VarE;
            hb.f fVar = PivotLayout.this.f21153e.f23951k;
            if (fVar != null) {
                hb.c cVar = fVar.f23977w;
                db.b bVar = fVar.f23940q;
                if (bVar.f21664b.f493b <= 1 && cVar.b() && (d0VarE = bVar.e(view)) != null) {
                    int absoluteAdapterPosition = d0VarE.getAbsoluteAdapterPosition();
                    if (!db.b.l(view) || absoluteAdapterPosition == -1) {
                        return;
                    }
                    int i10 = fVar.f23975t.f518d;
                    if (absoluteAdapterPosition != i10) {
                        db.b bVar2 = cVar.f23962b;
                        if (!bVar2.f21671i) {
                            if (bVar2.m()) {
                                int i11 = cVar.f23963c;
                                if ((i11 >= 0 || absoluteAdapterPosition <= i10) && (i11 <= 0 || absoluteAdapterPosition >= i10)) {
                                    return;
                                }
                            } else {
                                int i12 = cVar.f23963c;
                                if ((i12 >= 0 || absoluteAdapterPosition >= i10) && (i12 <= 0 || absoluteAdapterPosition <= i10)) {
                                    return;
                                }
                            }
                        }
                    }
                    if (cVar.a()) {
                        fVar.f23976v.c(absoluteAdapterPosition);
                    }
                }
            }
        }

        @Override // db.f
        public final void c(View view) {
            PivotLayout pivotLayout = PivotLayout.this;
            ArrayList arrayList = pivotLayout.f21156h;
            hb.b bVar = pivotLayout.f21153e;
            hb.f fVar = bVar.f23951k;
            if (fVar != null) {
                e eVar = fVar.f23975t;
                db.b bVar2 = fVar.f23940q;
                if (bVar2.f21664b.f493b <= 1) {
                    RecyclerView.d0 d0VarE = bVar2.e(view);
                    if (d0VarE != null && d0VarE.getAbsoluteAdapterPosition() == eVar.f518d) {
                        fVar.f23976v.d(view);
                    }
                    if (fVar.f23977w.c()) {
                        fVar.f3818a = eVar.f518d;
                        fVar.f();
                    }
                }
            }
            ab.a aVar = (ab.a) view.getLayoutParams();
            if (bVar.f23951k == null && !view.hasFocus() && aVar.f3798a.getAbsoluteAdapterPosition() == pivotLayout.f21152d.f518d) {
                hb.b.d(bVar, pivotLayout.f21151c.f505o);
            }
            if (arrayList.isEmpty()) {
                return;
            }
            db.b bVar3 = pivotLayout.f21154f;
            if (bVar3.f21672k == null || bVar3.e(view) == null) {
                return;
            }
            for (int size = arrayList.size() - 1; -1 < size; size--) {
                ((m) arrayList.get(size)).a();
            }
        }
    }

    public PivotLayout(PivotLayoutManager pivotLayoutManager, b bVar, c cVar, e eVar, hb.b bVar2, db.b bVar3) {
        this.f21149a = pivotLayoutManager;
        this.f21150b = bVar;
        this.f21151c = cVar;
        this.f21152d = eVar;
        this.f21153e = bVar2;
        this.f21154f = bVar3;
        a aVar = new a();
        this.f21155g = aVar;
        this.f21156h = new ArrayList();
        this.f21157i = cVar.f493b > 1 ? new eb.a(pivotLayoutManager, bVar3, bVar, aVar) : new fb.a(pivotLayoutManager, bVar3, bVar, aVar);
        this.j = new ArrayList();
    }

    public final void a(Parcelable parcelable) {
        if (parcelable instanceof SavedState) {
            SavedState savedState = (SavedState) parcelable;
            int i10 = savedState.f21160a;
            e eVar = this.f21152d;
            eVar.f(i10, 0);
            boolean z10 = savedState.f21161b;
            boolean z11 = savedState.f21162c;
            db.b bVar = this.f21154f;
            bVar.j = z10;
            bVar.f21671i = z11;
            bVar.f21664b.f495d = savedState.f21163d;
            za.a aVar = za.a.f37392a;
            if (i10 != -1) {
                eVar.f522h = true;
                this.f21149a.A0();
            }
        }
    }

    public final Parcelable b() {
        int i10 = this.f21152d.f518d;
        db.b bVar = this.f21154f;
        return new SavedState(i10, bVar.j, bVar.f21671i, bVar.f21664b.f495d);
    }

    public final void c() {
        h hVar = this.f21157i;
        PivotLayoutManager pivotLayoutManager = hVar.f21700a;
        for (int iW = pivotLayoutManager.w() - 1; iW >= 0; iW--) {
            pivotLayoutManager.f3778a.j(iW);
        }
        hVar.f21707h.a();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002b  */
    public final int d(int i10, RecyclerView.v vVar, RecyclerView.z zVar) {
        if (zVar.b() == 0 || i10 == 0 || !this.f21151c.f509s) {
            return 0;
        }
        bb.c cVar = this.f21150b.f4589e;
        int i11 = cVar.f4594b;
        int i12 = cVar.f4593a;
        if (i10 > 0) {
            if (!bb.c.c(i11)) {
                if (Integer.signum(i10) != Integer.signum(i11)) {
                    i10 = 0;
                } else if (i10 > i11) {
                    i10 = i11;
                }
            }
        } else if (Integer.signum(i10) != Integer.signum(i12)) {
            i10 = 0;
        } else if (!bb.c.c(i12) && i10 < i12) {
            i10 = i12;
        }
        this.f21157i.j(i10, vVar, zVar, true);
        return i10;
    }
}
