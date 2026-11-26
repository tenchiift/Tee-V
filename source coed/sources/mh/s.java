package mh;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class s extends RecyclerView.f<RecyclerView.d0> {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f28503i = new ArrayList();
    public final ArrayList j = new ArrayList();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Class<?> f28504a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final mh.a f28505b;

        public a(Class cls, mh.a aVar) {
            this.f28504a = cls;
            this.f28505b = aVar;
        }
    }

    public s(int i10) {
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final int getItemCount() {
        return this.f28503i.size();
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0030 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:16:0x0031 A[RETURN] */
    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final int getItemViewType(int i10) {
        boolean zIsInstance;
        Object obj = this.f28503i.get(i10);
        ArrayList arrayList = this.j;
        int size = arrayList.size();
        int i11 = 0;
        int i12 = 0;
        while (i12 < size) {
            Object obj2 = arrayList.get(i12);
            i12++;
            Class<?> cls = ((a) obj2).f28504a;
            if (cls == null) {
                zIsInstance = true;
            } else {
                zIsInstance = obj == null ? false : cls.isInstance(obj);
            }
            if (zIsInstance) {
                if (i11 >= 0) {
                    return i11;
                }
                return 0;
            }
            i11++;
        }
        i11 = -1;
        if (i11 >= 0) {
            return i11;
        }
        return 0;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final void onBindViewHolder(RecyclerView.d0 d0Var, int i10) {
        ((a) this.j.get(getItemViewType(i10))).f28505b.a(d0Var, this.f28503i.get(i10));
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final RecyclerView.d0 onCreateViewHolder(ViewGroup viewGroup, int i10) {
        a aVar = (a) this.j.get(i10);
        View viewInflate = LayoutInflater.from(viewGroup.getContext()).inflate(aVar.f28505b.f28454a, viewGroup, false);
        viewInflate.setFocusable(true);
        viewInflate.setFocusableInTouchMode(true);
        viewInflate.setClickable(true);
        return aVar.f28505b.c(viewInflate);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.f
    public final void onViewRecycled(RecyclerView.d0 d0Var) {
        int itemViewType = d0Var.getItemViewType();
        if (itemViewType >= 0) {
            ArrayList arrayList = this.j;
            if (itemViewType < arrayList.size()) {
                ((a) arrayList.get(itemViewType)).f28505b.f(d0Var);
            }
        }
    }
}
