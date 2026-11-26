package androidx.appcompat.view.menu;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class g extends BaseAdapter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f1591a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1592b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f1593c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f1594d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LayoutInflater f1595e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f1596f;

    public g(h hVar, LayoutInflater layoutInflater, boolean z10, int i10) {
        this.f1594d = z10;
        this.f1595e = layoutInflater;
        this.f1591a = hVar;
        this.f1596f = i10;
        a();
    }

    public final void a() {
        h hVar = this.f1591a;
        j jVar = hVar.f1617v;
        if (jVar != null) {
            hVar.i();
            ArrayList<j> arrayList = hVar.j;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                if (arrayList.get(i10) == jVar) {
                    this.f1592b = i10;
                    return;
                }
            }
        }
        this.f1592b = -1;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final j getItem(int i10) {
        ArrayList<j> arrayListL;
        boolean z10 = this.f1594d;
        h hVar = this.f1591a;
        if (z10) {
            hVar.i();
            arrayListL = hVar.j;
        } else {
            arrayListL = hVar.l();
        }
        int i11 = this.f1592b;
        if (i11 >= 0 && i10 >= i11) {
            i10++;
        }
        return arrayListL.get(i10);
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        ArrayList<j> arrayListL;
        boolean z10 = this.f1594d;
        h hVar = this.f1591a;
        if (z10) {
            hVar.i();
            arrayListL = hVar.j;
        } else {
            arrayListL = hVar.l();
        }
        return this.f1592b < 0 ? arrayListL.size() : arrayListL.size() - 1;
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i10) {
        return i10;
    }

    @Override // android.widget.Adapter
    public final View getView(int i10, View view, ViewGroup viewGroup) {
        boolean z10 = false;
        if (view == null) {
            view = this.f1595e.inflate(this.f1596f, viewGroup, false);
        }
        int i11 = getItem(i10).f1624b;
        int i12 = i10 - 1;
        int i13 = i12 >= 0 ? getItem(i12).f1624b : i11;
        ListMenuItemView listMenuItemView = (ListMenuItemView) view;
        if (this.f1591a.m() && i11 != i13) {
            z10 = true;
        }
        listMenuItemView.setGroupDividerEnabled(z10);
        n.a aVar = (n.a) view;
        if (this.f1593c) {
            listMenuItemView.setForceShowIcon(true);
        }
        aVar.c(getItem(i10));
        return view;
    }

    @Override // android.widget.BaseAdapter
    public final void notifyDataSetChanged() {
        a();
        super.notifyDataSetChanged();
    }
}
