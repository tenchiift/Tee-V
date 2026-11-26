package oh;

import android.app.Activity;
import android.os.Handler;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import com.applovin.impl.ya;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.Map;
import net.steamcrafted.materialiconlib.MaterialIconView;
import sh.w4;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.IconWithText;

/* JADX INFO: loaded from: classes4.dex */
public final class h3 extends sh.d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ListView f30325e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a f30326f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public IconWithText f30327g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final cc.n f30328h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final cc.n f30329i;

    public final class a extends ArrayAdapter<og.a0.a> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final LayoutInflater f30330a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ h3 f30331b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(h3 h3Var, LayoutInflater layoutInflater, Activity activity) {
            super(activity, 0);
            String[] strArr = xa.k.f36809a;
            ah.a.f(131121056579584L, strArr);
            ah.a.f(131133941481472L, strArr);
            this.f30331b = h3Var;
            this.f30330a = layoutInflater;
        }

        /* JADX WARN: Type inference failed for: r0v5, types: [java.lang.Object, java.util.List] */
        @Override // android.widget.ArrayAdapter, android.widget.Adapter
        public final View getView(int i10, View view, ViewGroup viewGroup) {
            b bVar;
            String[] strArr = xa.k.f36809a;
            ah.a.f(131172596187136L, strArr);
            if (view == null) {
                view = this.f30330a.inflate(R.layout.provider_item, viewGroup, false);
                ah.a.f(131202660958208L, strArr);
                bVar = new b(view);
                view.setTag(R.id.tag_holder, bVar);
            } else {
                Object tag = view.getTag(R.id.tag_holder);
                ah.a.f(131258495533056L, strArr);
                bVar = (b) tag;
            }
            boolean z10 = vh.m1.f35931a;
            vh.m1.a(view);
            og.a0.a item = getItem(i10);
            if (item == null) {
                return view;
            }
            og.a0 a0Var = og.a0.f29882a;
            int iIntValue = (og.a0.f29883b.size() >= 2 && item.f29895k) ? ((Number) this.f30331b.f30329i.getValue()).intValue() : ((Number) this.f30331b.f30328h.getValue()).intValue();
            bVar.f30332a.setColor(iIntValue);
            bVar.f30332a.setIcon(Integer.valueOf(vh.m1.h(item.f29895k)));
            bVar.f30333b.setTextColor(iIntValue);
            bVar.f30333b.setText(item.f29889d);
            return view;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MaterialIconView f30332a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f30333b;

        public b(View view) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(127856881434624L, strArr);
            View viewFindViewById = view.findViewById(R.id.provider_item_mark);
            ah.a.f(127865471369216L, strArr);
            this.f30332a = (MaterialIconView) viewFindViewById;
            View viewFindViewById2 = view.findViewById(R.id.provider_item_title);
            ah.a.f(127942780780544L, strArr);
            this.f30333b = (TextView) viewFindViewById2;
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f30334a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ h3 f30335b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Activity f30336c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ String f30337d;

        public c(WeakReference weakReference, h3 h3Var, Activity activity, String str) {
            this.f30334a = weakReference;
            this.f30335b = h3Var;
            this.f30336c = activity;
            this.f30337d = str;
        }

        @Override // java.lang.Runnable
        public final void run() {
            h3 h3Var = this.f30335b;
            try {
                Activity activity = (Activity) this.f30334a.get();
                if (activity == null || activity.isFinishing()) {
                    return;
                }
                a aVar = h3Var.f30326f;
                if (aVar == null) {
                    ah.a.f(127822521696256L, xa.k.f36809a);
                    aVar = null;
                }
                if (aVar.isEmpty()) {
                    ah.e2.f(ah.e2.f761a, new d(this.f30336c, this.f30337d, h3Var));
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class d implements pc.a<cc.r> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ Activity f30338a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ h3 f30339b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f30340c;

        public d(Activity activity, String str, h3 h3Var) {
            this.f30338a = activity;
            this.f30339b = h3Var;
            this.f30340c = str;
        }

        @Override // pc.a
        public final Object invoke() {
            og.a0.a aVar;
            og.a0 a0Var = og.a0.f29882a;
            if (!studio.scillarium.ottnavigator.a.f33453f && !studio.scillarium.ottnavigator.a.f33454g) {
                boolean z10 = kg.a.f26494a;
                Iterator it = Collections.singletonMap(vh.f1.A.getValue(), "#EXTM3U").entrySet().iterator();
                while (true) {
                    if (!it.hasNext()) {
                        aVar = null;
                        break;
                    }
                    Map.Entry entry = (Map.Entry) it.next();
                    String str = (String) entry.getKey();
                    String str2 = (String) entry.getValue();
                    try {
                        String strA = bg.f.a(str, null, null, 30);
                        if (strA != null && xc.n.y(strA, str2, false)) {
                            og.a0.a aVar2 = new og.a0.a("_playlist", (String) vh.f1.B.getValue(), og.a0.p("_playlist"));
                            aVar2.f29890e = str;
                            aVar2.f29895k = true;
                            aVar = aVar2;
                            break;
                        }
                    } catch (Exception unused) {
                    }
                }
            } else {
                aVar = null;
                break;
            }
            cc.n nVar = ag.g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            Activity activity = this.f30338a;
            l3 l3Var = new l3(activity != null ? new WeakReference(activity) : null, aVar, this.f30339b, activity, this.f30340c);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(l3Var);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(l3Var, jLongValue);
            }
            return cc.r.f5602a;
        }
    }

    public static final class e implements Runnable {
        public e() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                h3.this.r();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class f implements Runnable {
        public f() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                h3.this.r();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class g implements Runnable {
        public g() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                h3.this.r();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public h3() {
        super(12);
        this.f30328h = new cc.n(new ah.q1(this, 4));
        this.f30329i = new cc.n(new z2(this, 0));
    }

    public static void o(h3 h3Var, Activity activity) {
        super.d();
        kg.v0.g(activity, false);
    }

    public static void p(h3 h3Var, Activity activity) {
        super.d();
        kg.v0.g(activity, false);
    }

    public static boolean q(kotlin.jvm.internal.w wVar, h3 h3Var, Activity activity, int i10, KeyEvent keyEvent) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(129991480180736L, strArr);
        ah.a.f(130047314755584L, strArr);
        if (keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0 && i10 == 21) {
            wVar.f27027a = true;
            return true;
        }
        if (keyEvent.getAction() != 1 || i10 != 21 || !wVar.f27027a) {
            return false;
        }
        super.d();
        kg.v0.g(activity, false);
        return true;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.providers_screen;
    }

    @Override // sh.d
    public final void m(final Activity activity) {
        IconWithText iconWithText;
        String[] strArr = xa.k.f36809a;
        ah.a.f(128956393062400L, strArr);
        if (studio.scillarium.ottnavigator.a.f33453f) {
            return;
        }
        super.m(activity);
        final c3 c3Var = new c3(new kotlin.jvm.internal.w(), this, activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        View viewFindViewById = w4Var.findViewById(R.id.manage_back_icon);
        boolean z10 = kg.a.f26494a;
        int i10 = 1;
        viewFindViewById.setOnClickListener(new p2(i10, this, activity));
        viewFindViewById.setOnKeyListener(new View.OnKeyListener() { // from class: oh.e3
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i11, KeyEvent keyEvent) {
                return ((Boolean) c3Var.invoke(view, Integer.valueOf(i11), keyEvent)).booleanValue();
            }
        });
        boolean z11 = vh.m1.f35931a;
        int i11 = 0;
        vh.m1.a(viewFindViewById);
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        w4Var2.findViewById(R.id.click_catcher).setOnClickListener(new jg.v1(i10, this, activity));
        int i12 = 2;
        final String strH0 = dc.s.h0(Arrays.asList(Integer.valueOf(R.string.settings_provider_select_type_intro1), Integer.valueOf(R.string.settings_provider_select_type_intro2)), ah.a.f(128995047768064L, strArr), null, null, new kg.t1(29), 30);
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        ((TextView) w4Var3.findViewById(R.id.providers_screen_note)).setText(strH0);
        w4 w4Var4 = this.f32751b;
        if (w4Var4 == null) {
            w4Var4 = null;
        }
        IconWithText iconWithText2 = (IconWithText) w4Var4.findViewById(R.id.manage_refresh);
        this.f30327g = iconWithText2;
        if (iconWithText2 != null) {
            iconWithText2.m471setIconQDZElBA(61);
        }
        if (!vh.m1.p(null) && (iconWithText = this.f30327g) != null) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_data);
            ah.a.f(129007932669952L, strArr);
            iconWithText.a(string, true);
        }
        IconWithText iconWithText3 = this.f30327g;
        if (iconWithText3 != null) {
            iconWithText3.setOnClickListener(new ya(activity, i12));
        }
        vh.m1.a(this.f30327g);
        w4 w4Var5 = this.f32751b;
        if (w4Var5 == null) {
            w4Var5 = null;
        }
        View viewFindViewById2 = w4Var5.findViewById(R.id.providers_screen_add);
        ah.a.f(129072357179392L, strArr);
        viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: oh.f3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.s(activity, strH0);
            }
        });
        vh.m1.a(viewFindViewById2);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(activity);
        ah.a.f(129149666590720L, strArr);
        this.f30326f = new a(this, layoutInflaterFrom, activity);
        w4 w4Var6 = this.f32751b;
        if (w4Var6 == null) {
            w4Var6 = null;
        }
        View viewFindViewById3 = w4Var6.findViewById(R.id.providers_screen_list);
        ah.a.f(129192616263680L, strArr);
        ListView listView = (ListView) viewFindViewById3;
        this.f30325e = listView;
        a aVar = this.f30326f;
        if (aVar == null) {
            ah.a.f(129291400511488L, strArr);
            aVar = null;
        }
        listView.setAdapter((ListAdapter) aVar);
        ListView listView2 = this.f30325e;
        if (listView2 == null) {
            ah.a.f(129325760249856L, strArr);
            listView2 = null;
        }
        listView2.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: oh.g3
            @Override // android.widget.AdapterView.OnItemClickListener
            public final void onItemClick(AdapterView adapterView, View view, int i13, long j) {
                final Activity activity2;
                String string2;
                final h3 h3Var = this.f30305a;
                h3.a aVar2 = h3Var.f30326f;
                pc.a aVar3 = null;
                String[] strArr2 = xa.k.f36809a;
                if (aVar2 == null) {
                    ah.a.f(130579890700288L, strArr2);
                    aVar2 = null;
                }
                final og.a0.a item = aVar2.getItem(i13);
                if (item == null) {
                    return;
                }
                sh.h hVar = new sh.h(item.f29889d, aVar3, 6);
                boolean zA = item.a();
                int i14 = 3;
                Activity activity3 = activity;
                if (zA) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_edit);
                    ah.a.f(130618545405952L, strArr2);
                    activity2 = activity3;
                    sh.h.d(hVar, string3, null, null, false, false, null, 2302, null, null, null, null, false, null, null, false, new hh.t(activity3, item, h3Var, i14), 65470);
                    String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_attrs);
                    ah.a.f(130687264882688L, strArr2);
                    sh.h.d(hVar, string4, null, null, false, false, null, 859, null, null, null, null, false, null, null, false, new og.h0(4, activity2, item), 65470);
                } else {
                    activity2 = activity3;
                }
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_rename);
                ah.a.f(130755984359424L, strArr2);
                sh.h.d(hVar, string5, null, null, false, false, new gg.a(33), null, null, null, null, null, false, null, null, false, new kg.o0(item, activity2, h3Var, 3), 65502);
                if (item.f29895k) {
                    String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.reload_data);
                    ah.a.f(130824703836160L, strArr2);
                    sh.h.d(hVar, string6, null, null, false, false, new gg.a(61), null, null, null, null, null, false, null, null, false, new pc.a() { // from class: oh.x2
                        @Override // pc.a
                        public final Object invoke() {
                            new sh.a(item, null, new ah.f0(h3Var, 11), 6).m(activity2);
                            return cc.r.f5602a;
                        }
                    }, 65502);
                }
                boolean z12 = item.f29895k;
                if (z12) {
                    string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_deactivate);
                    ah.a.f(130893423312896L, strArr2);
                } else {
                    if (z12) {
                        throw new cc.h();
                    }
                    string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_activate);
                    ah.a.f(130962142789632L, strArr2);
                }
                sh.h.d(hVar, string2, null, null, false, false, null, null, null, null, null, Boolean.valueOf(item.f29895k), false, null, null, false, new kg.q0(item, activity2, h3Var, 3), 64510);
                String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_delete);
                ah.a.f(131030862266368L, strArr2);
                sh.h.d(hVar, string7, null, null, false, false, null, 447, null, null, null, null, false, null, null, false, new y2(activity2, item, h3Var, 0), 65470);
                hVar.g(activity2);
            }
        });
        w4 w4Var7 = this.f32751b;
        if (w4Var7 == null) {
            w4Var7 = null;
        }
        IconWithText iconWithText4 = (IconWithText) w4Var7.findViewById(R.id.manage_help);
        iconWithText4.setVisibility(vh.m1.n() ? 0 : 8);
        iconWithText4.m471setIconQDZElBA(14);
        if (!vh.m1.p(null)) {
            studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
            String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.prov_btn_help);
            ah.a.f(129351530053632L, strArr);
            iconWithText4.a(string2, true);
        }
        iconWithText4.setOnClickListener(new m2(activity, i10));
        vh.m1.a(iconWithText4);
        r();
        ListView listView3 = this.f30325e;
        if (listView3 == null) {
            ah.a.f(129415954563072L, strArr);
            listView3 = null;
        }
        listView3.setOnKeyListener(new w2(c3Var, i11));
        w4 w4Var8 = this.f32751b;
        if (w4Var8 == null) {
            w4Var8 = null;
        }
        w4Var8.show();
        w4 w4Var9 = this.f32751b;
        if (w4Var9 == null) {
            w4Var9 = null;
        }
        Window window = w4Var9.getWindow();
        View decorView = window != null ? window.getDecorView() : null;
        Integer num = 120;
        vh.e.c(decorView, num.longValue(), true, false, 44);
        cc.n nVar = ag.g0.f588c;
        Integer num2 = 1;
        long jDoubleValue = (long) (num2.doubleValue() * 1000);
        c cVar = new c(new WeakReference(activity), this, activity, strH0);
        if (jDoubleValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(cVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar, jDoubleValue);
        }
    }

    @Override // sh.d
    public final int n() {
        return R.layout.providers_screen_vertical;
    }

    public final void r() {
        String[] strArr = xa.k.f36809a;
        a aVar = this.f30326f;
        a aVar2 = null;
        if (aVar == null) {
            ah.a.f(129437429399552L, strArr);
            aVar = null;
        }
        aVar.clear();
        a aVar3 = this.f30326f;
        if (aVar3 == null) {
            ah.a.f(129471789137920L, strArr);
        } else {
            aVar2 = aVar3;
        }
        og.a0 a0Var = og.a0.f29882a;
        aVar2.addAll((Collection) og.a0.f29883b);
        IconWithText iconWithText = this.f30327g;
        if (iconWithText != null) {
            iconWithText.setVisibility(og.a0.e() ? 0 : 8);
        }
    }

    public final void s(Activity activity, String str) {
        ah.a.f(129506148876288L, xa.k.f36809a);
        if (studio.scillarium.ottnavigator.a.f33453f) {
            return;
        }
        new qh.a(activity, this, new mg.s(2, this, activity)).a(str);
    }
}
