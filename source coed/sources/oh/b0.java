package oh;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import com.applovin.impl.v8;
import java.util.List;
import sh.w4;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;

/* JADX INFO: loaded from: classes4.dex */
public final class b0 extends sh.d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final pc.a<cc.r> f30134e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f30135f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final List<Object> f30136g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ListView f30137h;

    public final class a extends ArrayAdapter<Object> {

        /* JADX INFO: renamed from: oh.b0$a$a, reason: collision with other inner class name */
        public final class C0297a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final ChannelIconView f30139a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final TextView f30140b;

            public C0297a(View view) {
                this.f30139a = (ChannelIconView) view.findViewById(R.id.icon);
                this.f30140b = (TextView) view.findViewById(R.id.title);
            }
        }

        public a(Activity activity) {
            super(activity, 0);
        }

        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public final View getView(int i10, View view, ViewGroup viewGroup) {
            C0297a c0297a;
            if (view == null) {
                view = LayoutInflater.from(getContext()).inflate(R.layout.manage_item, viewGroup, false);
                c0297a = new C0297a(view);
                boolean z10 = vh.m1.f35931a;
                vh.m1.a(view);
                view.setTag(R.id.tag_holder, c0297a);
            } else {
                c0297a = (C0297a) view.getTag(R.id.tag_holder);
            }
            Object item = getItem(i10);
            view.setTag(R.id.tag_object, item);
            if (item instanceof ng.e) {
                c0297a.f30139a.setVisibility(0);
                c0297a.f30139a.c((ng.e) item);
            } else if (item instanceof ng.c) {
                c0297a.f30139a.setVisibility(8);
            }
            c0297a.f30140b.setText(b0.o(b0.this, item));
            return view;
        }
    }

    public b0(pc.a<cc.r> aVar, String str, List<? extends Object> list) {
        super(11);
        this.f30134e = aVar;
        this.f30135f = str;
        this.f30136g = list;
    }

    public static final String o(b0 b0Var, Object obj) {
        if (obj instanceof ng.c) {
            ng.c cVar = (ng.c) obj;
            String str = cVar.p().f993g;
            return str == null ? cVar.f29018b : a9.b.c(str, " / ", cVar.f29018b);
        }
        if (!(obj instanceof ng.e)) {
            return "";
        }
        og.a0 a0Var = og.a0.f29882a;
        if (!og.a0.h()) {
            return ((ng.e) obj).f29045c;
        }
        ng.e eVar = (ng.e) obj;
        String strDisplayName = eVar.displayName();
        og.a0.a aVarD = og.a0.d(eVar.f29054m, true);
        return v8.d(strDisplayName, " (", aVarD != null ? aVarD.f29889d : null, ")");
    }

    @Override // sh.d
    public final int h() {
        return R.layout.manage_screen;
    }

    @Override // sh.d
    public final void i() {
        pc.a<cc.r> aVar = this.f30134e;
        if (aVar != null) {
            aVar.invoke();
        }
    }

    @Override // sh.d
    @SuppressLint({"SetTextI18n"})
    public final void m(Activity activity) {
        throw null;
    }

    public final void p(final Activity activity, String str, List<? extends Object> list) {
        final b0 b0Var = new b0(new ah.x0(2, this, activity), str, list);
        super.m(activity);
        w4 w4Var = b0Var.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        b0Var.f30137h = (ListView) w4Var.findViewById(R.id.manage_list);
        final a aVar = b0Var.new a(activity);
        ListView listView = b0Var.f30137h;
        if (listView == null) {
            listView = null;
        }
        listView.setAdapter((ListAdapter) aVar);
        ListView listView2 = b0Var.f30137h;
        if (listView2 == null) {
            listView2 = null;
        }
        listView2.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: oh.z
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i10, long j) {
                Object item = aVar.getItem(i10);
                boolean z10 = item instanceof ng.c;
                Activity activity2 = activity;
                if (z10) {
                    u.c((ng.c) item, activity2, null, 12);
                } else if (item instanceof ng.e) {
                    c1.b((ng.e) item, activity2, null, null, null, 28);
                }
            }
        });
        ListView listView3 = b0Var.f30137h;
        if (listView3 == null) {
            listView3 = null;
        }
        listView3.setOnKeyListener(new View.OnKeyListener() { // from class: oh.a0
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
                ListView listView4;
                if (kg.g3.f26728p1.l(true) && keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                    b0 b0Var2 = this.f30115a;
                    if (i10 == 21) {
                        boolean z10 = vh.m1.f35931a;
                        ListView listView5 = b0Var2.f30137h;
                        listView4 = listView5 != null ? listView5 : null;
                        int firstVisiblePosition = listView4.getFirstVisiblePosition();
                        int lastVisiblePosition = listView4.getLastVisiblePosition();
                        if (firstVisiblePosition == -1 || lastVisiblePosition == -1) {
                            vh.m1.x(listView4, Math.max(0, (listView4.getSelectedItemPosition() - listView4.getChildCount()) + 1));
                            return true;
                        }
                        vh.m1.x(listView4, Math.max(0, firstVisiblePosition - (lastVisiblePosition - firstVisiblePosition)));
                        return true;
                    }
                    if (i10 == 22) {
                        boolean z11 = vh.m1.f35931a;
                        ListView listView6 = b0Var2.f30137h;
                        listView4 = listView6 != null ? listView6 : null;
                        int lastVisiblePosition2 = listView4.getLastVisiblePosition();
                        if (lastVisiblePosition2 == -1) {
                            vh.m1.x(listView4, Math.min(((ListAdapter) listView4.getAdapter()).getCount() - 1, (listView4.getChildCount() + listView4.getSelectedItemPosition()) - 1));
                            return true;
                        }
                        vh.m1.x(listView4, Math.min(((ListAdapter) listView4.getAdapter()).getCount() - 1, lastVisiblePosition2 + 1));
                        return true;
                    }
                }
                return false;
            }
        });
        w4 w4Var2 = b0Var.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        ((TextView) w4Var2.findViewById(R.id.current_filter)).setText(b0Var.f30135f);
        List<Object> list2 = b0Var.f30136g;
        if (list2 != null) {
            List<Object> list3 = list2;
            aVar.addAll(list3);
            if (!list3.isEmpty()) {
                ListView listView4 = b0Var.f30137h;
                if (listView4 == null) {
                    listView4 = null;
                }
                listView4.requestFocus();
            }
        }
        w4 w4Var3 = b0Var.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        View viewFindViewById = w4Var3.findViewById(R.id.manage_back_icon);
        boolean z10 = vh.m1.f35931a;
        vh.m1.a(viewFindViewById);
        viewFindViewById.setOnClickListener(new com.google.android.material.textfield.a(b0Var, 1));
        w4 w4Var4 = b0Var.f32751b;
        (w4Var4 != null ? w4Var4 : null).show();
    }

    public final void q(Activity activity) {
        w wVar = new w(this, activity, 1);
        if (kg.g3.Y.l(true)) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            if (studio.scillarium.ottnavigator.b.a.a().l() && ah.x3.c(2)) {
                boolean z10 = vh.m1.f35931a;
                vh.m1.B(activity, studio.scillarium.ottnavigator.b.a.a().getString(R.string.editing_is_restricted), null);
                ah.x3.d(activity, 2, true, new ng.a(wVar, 1));
                return;
            }
        }
        wVar.invoke();
    }
}
