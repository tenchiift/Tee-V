package androidx.appcompat.view.menu;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import androidx.appcompat.app.AlertController;
import com.ctc.wstx.cfg.InputConfigFlags;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class f implements m, AdapterView.OnItemClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f1583a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public LayoutInflater f1584b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public h f1585c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ExpandedMenuView f1586d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m.a f1587e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a f1588f;

    public class a extends BaseAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f1589a = -1;

        public a() {
            a();
        }

        public final void a() {
            h hVar = f.this.f1585c;
            j jVar = hVar.f1617v;
            if (jVar != null) {
                hVar.i();
                ArrayList<j> arrayList = hVar.j;
                int size = arrayList.size();
                for (int i10 = 0; i10 < size; i10++) {
                    if (arrayList.get(i10) == jVar) {
                        this.f1589a = i10;
                        return;
                    }
                }
            }
            this.f1589a = -1;
        }

        @Override // android.widget.Adapter
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public final j getItem(int i10) {
            f fVar = f.this;
            h hVar = fVar.f1585c;
            hVar.i();
            ArrayList<j> arrayList = hVar.j;
            fVar.getClass();
            int i11 = this.f1589a;
            if (i11 >= 0 && i10 >= i11) {
                i10++;
            }
            return arrayList.get(i10);
        }

        @Override // android.widget.Adapter
        public final int getCount() {
            f fVar = f.this;
            h hVar = fVar.f1585c;
            hVar.i();
            int size = hVar.j.size();
            fVar.getClass();
            return this.f1589a < 0 ? size : size - 1;
        }

        @Override // android.widget.Adapter
        public final long getItemId(int i10) {
            return i10;
        }

        @Override // android.widget.Adapter
        public final View getView(int i10, View view, ViewGroup viewGroup) {
            if (view == null) {
                view = f.this.f1584b.inflate(R.layout.abc_list_menu_item_layout, viewGroup, false);
            }
            ((n.a) view).c(getItem(i10));
            return view;
        }

        @Override // android.widget.BaseAdapter
        public final void notifyDataSetChanged() {
            a();
            super.notifyDataSetChanged();
        }
    }

    public f(Context context) {
        this.f1583a = context;
        this.f1584b = LayoutInflater.from(context);
    }

    @Override // androidx.appcompat.view.menu.m
    public final void b(h hVar, boolean z10) {
        m.a aVar = this.f1587e;
        if (aVar != null) {
            aVar.b(hVar, z10);
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public final void c(m.a aVar) {
        throw null;
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean d(j jVar) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public final void e() {
        a aVar = this.f1588f;
        if (aVar != null) {
            aVar.notifyDataSetChanged();
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean f(s sVar) {
        boolean zHasVisibleItems = sVar.hasVisibleItems();
        Context context = sVar.f1598a;
        if (!zHasVisibleItems) {
            return false;
        }
        i iVar = new i();
        iVar.f1620a = sVar;
        androidx.appcompat.app.g.a aVar = new androidx.appcompat.app.g.a(context);
        f fVar = new f(aVar.getContext());
        iVar.f1622c = fVar;
        fVar.f1587e = iVar;
        sVar.b(fVar, context);
        f fVar2 = iVar.f1622c;
        if (fVar2.f1588f == null) {
            fVar2.f1588f = fVar2.new a();
        }
        a aVar2 = fVar2.f1588f;
        AlertController.b bVar = aVar.f1419a;
        bVar.f1294l = aVar2;
        bVar.f1295m = iVar;
        View view = sVar.f1611o;
        if (view != null) {
            bVar.f1288e = view;
        } else {
            bVar.f1286c = sVar.f1610n;
            aVar.setTitle(sVar.f1609m);
        }
        bVar.f1293k = iVar;
        androidx.appcompat.app.g gVarCreate = aVar.create();
        iVar.f1621b = gVarCreate;
        gVarCreate.setOnDismissListener(iVar);
        WindowManager.LayoutParams attributes = iVar.f1621b.getWindow().getAttributes();
        attributes.type = 1003;
        attributes.flags |= InputConfigFlags.CFG_CACHE_DTDS_BY_PUBLIC_ID;
        iVar.f1621b.show();
        m.a aVar3 = this.f1587e;
        if (aVar3 == null) {
            return true;
        }
        aVar3.c(sVar);
        return true;
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean g(j jVar) {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean h() {
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public final void i(Context context, h hVar) {
        if (this.f1583a != null) {
            this.f1583a = context;
            if (this.f1584b == null) {
                this.f1584b = LayoutInflater.from(context);
            }
        }
        this.f1585c = hVar;
        a aVar = this.f1588f;
        if (aVar != null) {
            aVar.notifyDataSetChanged();
        }
    }

    @Override // android.widget.AdapterView.OnItemClickListener
    public final void onItemClick(AdapterView<?> adapterView, View view, int i10, long j) {
        this.f1585c.q(this.f1588f.getItem(i10), this, 0);
    }
}
