package hb;

import a0.g;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;
import java.util.Iterator;
import java.util.LinkedList;
import kotlin.jvm.internal.l;

/* JADX INFO: loaded from: classes3.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ab.c f23967a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final bb.b f23968b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final db.b f23969c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedList<a> f23970d = new LinkedList<>();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f23971a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f23972b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f23973c;

        public a(View view, View view2, int i10) {
            this.f23971a = view;
            this.f23972b = view2;
            this.f23973c = i10;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return l.a(this.f23971a, aVar.f23971a) && l.a(this.f23972b, aVar.f23972b) && this.f23973c == aVar.f23973c;
        }

        public final int hashCode() {
            int iHashCode = this.f23971a.hashCode() * 31;
            View view = this.f23972b;
            return ((iHashCode + (view == null ? 0 : view.hashCode())) * 31) + this.f23973c;
        }

        public final String toString() {
            StringBuilder sb2 = new StringBuilder("PendingAlignment(view=");
            sb2.append(this.f23971a);
            sb2.append(", childView=");
            sb2.append(this.f23972b);
            sb2.append(", sign=");
            return g.c(sb2, this.f23973c, ")");
        }
    }

    public e(ab.c cVar, bb.b bVar, db.b bVar2) {
        this.f23967a = cVar;
        this.f23968b = bVar;
        this.f23969c = bVar2;
    }

    public final void a(int i10) {
        LinkedList<a> linkedList = this.f23970d;
        a aVarPeekLast = linkedList.peekLast();
        if (aVarPeekLast != null && aVarPeekLast.f23973c != Integer.signum(i10)) {
            linkedList.removeLast();
        }
        Iterator<a> it = linkedList.iterator();
        while (it.hasNext()) {
            a next = it.next();
            View view = next.f23971a;
            int iA = this.f23968b.a(view, next.f23972b);
            if (iA != 0 && Integer.signum(iA) == next.f23973c) {
                RecyclerView.d0 d0VarE = this.f23969c.e(view);
                if (d0VarE == null ? true : ((RecyclerView.p) d0VarE.itemView.getLayoutParams()).f3798a.isRemoved()) {
                }
            }
            it.remove();
        }
    }

    public final boolean b() {
        ab.c cVar = this.f23967a;
        return cVar.f505o && cVar.f507q != Integer.MAX_VALUE;
    }
}
