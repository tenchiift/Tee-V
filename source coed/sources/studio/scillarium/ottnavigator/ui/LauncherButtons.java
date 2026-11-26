package studio.scillarium.ottnavigator.ui;

import ag.h0;
import ah.c0;
import ah.e2;
import ah.f0;
import ah.i0;
import ah.m0;
import ah.m2;
import ah.v2;
import ah.w;
import ah.x3;
import android.app.Activity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import cg.z;
import dc.a0;
import dc.b0;
import fh.y;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kg.b2;
import kg.e1;
import kg.f2;
import kg.f3;
import kg.g2;
import kg.g3;
import kg.h2;
import kg.i2;
import kg.r1;
import kg.s1;
import kg.t2;
import kg.u1;
import kg.y1;
import kg.z0;
import studio.scillarium.ottnavigator.MainActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.ChannelIconView;
import t0.l0;
import vh.k0;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class LauncherButtons {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f33641f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final cc.n f33642g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final FragmentActivity f33643a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final studio.scillarium.ottnavigator.c f33644b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final GridLayout f33645c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinearLayout f33646d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f33647e;

    public static final class LauncherView extends FrameLayout {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ViewGroup f33648a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f33649b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ImageView f33650c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final ChannelIconView f33651d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final TextView f33652e;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public LauncherView(FragmentActivity fragmentActivity, ViewGroup viewGroup, int i10) {
            super(fragmentActivity);
            String[] strArr = xa.k.f36809a;
            ah.a.f(116127325749248L, strArr);
            ah.a.f(116161685487616L, strArr);
            this.f33648a = viewGroup;
            View.inflate(fragmentActivity, i10, this);
            viewGroup.addView(this);
            setClipToPadding(false);
            setClipChildren(false);
            View viewFindViewById = findViewById(R.id.item_holder);
            ah.a.f(116204635160576L, strArr);
            this.f33649b = viewFindViewById;
            View viewFindViewById2 = findViewById(R.id.item_image);
            ah.a.f(116281944571904L, strArr);
            this.f33650c = (ImageView) viewFindViewById2;
            View viewFindViewById3 = findViewById(R.id.item_icon);
            ah.a.f(116359253983232L, strArr);
            this.f33651d = (ChannelIconView) viewFindViewById3;
            View viewFindViewById4 = findViewById(R.id.item_title);
            ah.a.f(116436563394560L, strArr);
            this.f33652e = (TextView) viewFindViewById4;
            boolean z10 = m1.f35931a;
            m1.a(viewFindViewById);
            yg.c.f37210d.getClass();
            if (yg.c.a.a().f37217b) {
                viewFindViewById.setBackground(cc.f.d(R.drawable.ripple_effect, fragmentActivity));
            }
        }

        public final ViewGroup getContainer$tv_release() {
            return this.f33648a;
        }

        public final View getHolder() {
            return this.f33649b;
        }

        public final ChannelIconView getIcon() {
            return this.f33651d;
        }

        public final ImageView getImage() {
            return this.f33650c;
        }

        public final TextView getTitle() {
            return this.f33652e;
        }
    }

    public static final class a {
        public static final ng.c a(a aVar, String str) {
            aVar.getClass();
            Object obj = null;
            if (str == null) {
                return null;
            }
            String[] strArr = xa.k.f36809a;
            if (!xc.l.w(str, ah.a.f(114851720462336L, strArr), false)) {
                e2.f761a.getClass();
                return i0.g(e2.f765e, str, null, 2);
            }
            e2.f761a.getClass();
            for (Object obj2 : i0.j(e2.f765e, 7)) {
                ng.c cVar = (ng.c) obj2;
                if (cVar.f29017a == og.i.Fold && kotlin.jvm.internal.l.a(cVar.f29018b, xc.n.d0(str, ah.a.f(114864605364224L, strArr)))) {
                    obj = obj2;
                    break;
                }
            }
            return (ng.c) obj;
        }

        public static ArrayList b() {
            Object next;
            ArrayList arrayList = new ArrayList((Collection) LauncherButtons.f33642g.getValue());
            String strC = f3.P.c();
            int i10 = 0;
            if (strC != null) {
                String[] strArr = xa.k.f36809a;
                List<String> listX = xc.n.X(strC, new String[]{ah.a.f(114843130527744L, strArr)}, 0, 6);
                if (listX.isEmpty()) {
                    listX = null;
                }
                if (listX != null) {
                    for (String str : listX) {
                        cc.n nVar = vh.p.f35950a;
                        Iterator it = ((List) vh.p.f35962n.getValue()).iterator();
                        do {
                            if (!it.hasNext()) {
                                next = null;
                                break;
                            }
                            next = it.next();
                        } while (!((vh.p.a) next).f35963a.equalsIgnoreCase(str));
                        vh.p.a aVar = (vh.p.a) next;
                        if (aVar != null) {
                            ah.a.f(113816633344000L, strArr);
                            int i11 = 5;
                            arrayList.add(new b("sys_".concat(aVar.f35963a), null, new v2(aVar, i11), new ch.f(aVar, i11), new lh.j(aVar, i10), null, null, 98));
                        }
                    }
                }
            }
            ArrayList arrayList2 = new ArrayList();
            int size = arrayList.size();
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                if (((Boolean) ((i) obj).f33654b.invoke()).booleanValue()) {
                    arrayList2.add(obj);
                }
            }
            return new ArrayList(arrayList2);
        }

        public static void c(Activity activity, String str, List list) {
            Object next;
            studio.scillarium.ottnavigator.c cVarP;
            Object next2;
            String[] strArr = xa.k.f36809a;
            ah.a.f(114765821116416L, strArr);
            ah.a.f(114778706018304L, strArr);
            ah.a.f(114804475822080L, strArr);
            List list2 = list;
            ArrayList arrayList = new ArrayList();
            Iterator it = list2.iterator();
            while (it.hasNext()) {
                String strC = ((z) it.next()).c();
                if (strC != null) {
                    arrayList.add(strC);
                }
            }
            if (arrayList.contains(str)) {
                Iterator it2 = list2.iterator();
                do {
                    if (!it2.hasNext()) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                } while (!kotlin.jvm.internal.l.a(((z) next2).c(), str));
                z zVar = (z) next2;
                if (zVar != null) {
                    zVar.e(null);
                }
            } else {
                Iterator it3 = list2.iterator();
                do {
                    if (!it3.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it3.next();
                } while (((z) next).c() != null);
                z zVar2 = (z) next;
                if (zVar2 != null) {
                    zVar2.e(str);
                } else {
                    ((z) dc.s.n0(list, sc.d.f32657a)).e(str);
                }
            }
            MainActivity mainActivity = activity instanceof MainActivity ? (MainActivity) activity : null;
            if (mainActivity == null || (cVarP = mainActivity.p()) == null) {
                return;
            }
            cVarP.h0();
        }
    }

    public static final class b extends i {
    }

    public static final class c extends i {
    }

    public static final class d extends i {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public d(z zVar, String str) {
            super(str, null, null, null, new ch.k(zVar, 1), new lh.k(zVar, 0), new dc.a(zVar, 2), 142);
            String[] strArr = xa.k.f36809a;
            ah.a.f(112957639884800L, strArr);
            ah.a.f(112979114721280L, strArr);
        }
    }

    public static final class e extends i {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public e(z zVar, String str) {
            super(str, null, null, null, new jg.l(zVar, 1), new lh.l(zVar, 0), new c0(zVar, 2), 142);
            String[] strArr = xa.k.f36809a;
            ah.a.f(115865332744192L, strArr);
            ah.a.f(115886807580672L, strArr);
        }
    }

    public static final class f extends i {
    }

    public static final class g extends i {
    }

    public static final class h extends i {
    }

    public static class i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f33653a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final pc.a<Boolean> f33654b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final pc.a<String> f33655c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final pc.a<Object> f33656d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final pc.p<Activity, studio.scillarium.ottnavigator.c, cc.r> f33657e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final pc.p<Activity, studio.scillarium.ottnavigator.c, cc.r> f33658f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final pc.l<LauncherView, Boolean> f33659g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final boolean f33660h;

        public i() {
            throw null;
        }

        public i(String str, pc.a aVar, pc.a aVar2, pc.a aVar3, pc.p pVar, pc.p pVar2, pc.l lVar, int i10) {
            aVar = (i10 & 2) != 0 ? new fh.e(3) : aVar;
            aVar2 = (i10 & 4) != 0 ? new fh.e(8) : aVar2;
            aVar3 = (i10 & 8) != 0 ? new w(11) : aVar3;
            pVar2 = (i10 & 32) != 0 ? null : pVar2;
            lVar = (i10 & 64) != 0 ? new i2(23) : lVar;
            boolean z10 = (i10 & 128) != 0;
            String[] strArr = xa.k.f36809a;
            ah.a.f(115375706472448L, strArr);
            ah.a.f(115388591374336L, strArr);
            ah.a.f(115431541047296L, strArr);
            ah.a.f(115457310851072L, strArr);
            ah.a.f(115478785687552L, strArr);
            ah.a.f(115513145425920L, strArr);
            this.f33653a = str;
            this.f33654b = aVar;
            this.f33655c = aVar2;
            this.f33656d = aVar3;
            this.f33657e = pVar;
            this.f33658f = pVar2;
            this.f33659g = lVar;
            this.f33660h = z10;
        }
    }

    public static final class j extends i {
    }

    public static final class k extends i {
    }

    public static final class l extends i {
    }

    public static final class m extends i {
        public m() {
            super(ah.a.f(115242562486272L, xa.k.f36809a), null, new ah.l(9), new m0(14), new y(2), null, new y1(27), 34);
        }
    }

    public static final class n extends i {
    }

    public static final class o extends i {
    }

    public static final class p extends i {
    }

    public static final class q extends i {
    }

    public static final class r extends i {
    }

    public static final class s extends i {
        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public s(z zVar, String str) {
            super(str, null, null, null, new ch.l(zVar, 2), new lh.o(zVar, 0), new a3.b(zVar, 2), 142);
            String[] strArr = xa.k.f36809a;
            ah.a.f(114310554583040L, strArr);
            ah.a.f(114332029419520L, strArr);
        }
    }

    public static final class t {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f33661a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Boolean f33662b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Integer f33663c;

        public static final class a {
            public static t a(String str) {
                Boolean bool;
                String[] strArr = xa.k.f36809a;
                ah.a.f(115199612813312L, strArr);
                List listX = xc.n.X(str, new String[]{ah.a.f(115216792682496L, strArr)}, 0, 6);
                String str2 = (String) listX.get(0);
                String str3 = (String) listX.get(1);
                String str4 = (String) listX.get(2);
                if (kotlin.jvm.internal.l.a(str3, ah.a.f(115225382617088L, strArr))) {
                    bool = Boolean.TRUE;
                } else {
                    bool = kotlin.jvm.internal.l.a(str3, ah.a.f(115233972551680L, strArr)) ? Boolean.FALSE : null;
                }
                return new t(str2, bool, xc.k.n(10, str4));
            }
        }

        public t(String str, Boolean bool, Integer num) {
            ah.a.f(116513872805888L, xa.k.f36809a);
            this.f33661a = str;
            this.f33662b = bool;
            this.f33663c = num;
        }
    }

    public static final class u<T> implements Comparator {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ LinkedHashMap f33664a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Map f33665b;

        public u(LinkedHashMap linkedHashMap, Map map) {
            this.f33664a = linkedHashMap;
            this.f33665b = map;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            i iVar = (i) t10;
            String str = iVar.f33653a;
            LinkedHashMap linkedHashMap = this.f33664a;
            Integer num = (Integer) linkedHashMap.get(str);
            Map map = this.f33665b;
            Integer numValueOf = Integer.valueOf(num != null ? num.intValue() : ((Number) map.get(iVar.f33653a)).intValue() + 1000);
            i iVar2 = (i) t11;
            Integer num2 = (Integer) linkedHashMap.get(iVar2.f33653a);
            return com.google.android.gms.common.api.internal.n.b(numValueOf, Integer.valueOf(num2 != null ? num2.intValue() : ((Number) map.get(iVar2.f33653a)).intValue() + 1000));
        }
    }

    static {
        xa.k.a(112274740084736L);
        f33641f = new a();
        f33642g = new cc.n(new ah.z(8));
    }

    public LauncherButtons(FragmentActivity fragmentActivity, studio.scillarium.ottnavigator.c cVar, GridLayout gridLayout, LinearLayout linearLayout) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(111411451658240L, strArr);
        ah.a.f(111428631527424L, strArr);
        ah.a.f(111467286233088L, strArr);
        ah.a.f(111488761069568L, strArr);
        this.f33643a = fragmentActivity;
        this.f33644b = cVar;
        this.f33645c = gridLayout;
        this.f33646d = linearLayout;
        this.f33647e = dc.u.f21755a;
    }

    /* JADX WARN: Code duplicated, block: B:53:0x0141  */
    /* JADX WARN: Type inference failed for: r1v5, types: [T, java.lang.String] */
    public final void a() {
        boolean zBooleanValue;
        int i10;
        String strE;
        int iD = f3.u.d();
        boolean z10 = m1.f35931a;
        FragmentActivity fragmentActivity = this.f33643a;
        boolean z11 = !m1.y(fragmentActivity) && iD == 1;
        boolean z12 = !m1.y(fragmentActivity) && iD == 0;
        GridLayout gridLayout = this.f33645c;
        gridLayout.removeAllViews();
        if (iD > 0) {
            gridLayout.setColumnCount(iD);
        } else {
            gridLayout.setRowCount(1);
        }
        LinearLayout linearLayout = this.f33646d;
        linearLayout.removeAllViews();
        f33641f.getClass();
        ArrayList arrayList = new ArrayList(a.b());
        ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
        int size = arrayList.size();
        int i11 = 0;
        int i12 = 0;
        while (i12 < size) {
            Object obj = arrayList.get(i12);
            i12++;
            int i13 = i11 + 1;
            if (i11 < 0) {
                dc.l.N();
                throw null;
            }
            arrayList2.add(new cc.j(((i) obj).f33653a, Integer.valueOf(i11)));
            i11 = i13;
        }
        Map mapN = b0.n(arrayList2);
        int iC = a0.c(dc.m.O(arrayList));
        if (iC < 16) {
            iC = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iC);
        int size2 = arrayList.size();
        int i14 = 0;
        while (i14 < size2) {
            Object obj2 = arrayList.get(i14);
            i14++;
            i iVar = (i) obj2;
            linkedHashMap.put(iVar.f33653a, Boolean.valueOf(iVar.f33660h));
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        LinkedHashMap linkedHashMap3 = new LinkedHashMap();
        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
        boolean zL = studio.scillarium.ottnavigator.b.a.a().l();
        String[] strArr = xa.k.f36809a;
        if (zL && (strE = h0.E(f3.Q.c())) != null) {
            Iterator it = xc.n.X(strE, new String[]{ah.a.f(111536005709824L, strArr)}, 0, 6).iterator();
            while (it.hasNext()) {
                t tVarA = t.a.a((String) it.next());
                String str = tVarA.f33661a;
                Integer num = tVarA.f33663c;
                if (num != null) {
                    linkedHashMap2.put(str, num);
                }
                Boolean bool = tVarA.f33662b;
                if (bool != null) {
                    linkedHashMap3.put(str, bool);
                }
            }
        }
        if (!linkedHashMap2.isEmpty() && arrayList.size() > 1) {
            dc.p.S(arrayList, new u(linkedHashMap2, mapN));
        }
        ArrayList arrayList3 = new ArrayList(dc.m.O(arrayList));
        int size3 = arrayList.size();
        int i15 = 0;
        while (i15 < size3) {
            Object obj3 = arrayList.get(i15);
            i15++;
            final i iVar2 = (i) obj3;
            boolean zL2 = g3.X0.l(true);
            if (z11) {
                zBooleanValue = true;
            } else if (z12) {
                zBooleanValue = false;
            } else if (zL2) {
                String str2 = iVar2.f33653a;
                if (linkedHashMap3.get(str2) != null) {
                    zBooleanValue = kotlin.jvm.internal.l.a(linkedHashMap3.get(str2), Boolean.TRUE);
                } else {
                    Boolean bool2 = (Boolean) linkedHashMap.get(str2);
                    zBooleanValue = bool2 != null ? bool2.booleanValue() : iVar2.f33660h;
                }
            } else {
                zBooleanValue = true;
            }
            kg.a.f26502i.getClass();
            ViewGroup viewGroup = zBooleanValue ? gridLayout : linearLayout;
            if (z11) {
                i10 = R.layout.launcher_item_row;
            } else if (z12) {
                i10 = R.layout.launcher_item_btm_row;
            } else if (zBooleanValue) {
                boolean z13 = m1.f35931a;
                i10 = m1.y(fragmentActivity) ? R.layout.launcher_item_vertical : R.layout.launcher_item;
            } else {
                i10 = R.layout.launcher_item_btm;
            }
            final LauncherView launcherView = new LauncherView(fragmentActivity, viewGroup, i10);
            launcherView.getTitle().setText((CharSequence) iVar2.f33655c.invoke());
            Object objInvoke = iVar2.f33656d.invoke();
            if (objInvoke instanceof Integer) {
                launcherView.getIcon().a(((Number) objInvoke).intValue());
            } else if (objInvoke instanceof gg.a) {
                launcherView.getIcon().d(((gg.a) objInvoke).f23529a);
            }
            launcherView.getHolder().setOnClickListener(new View.OnClickListener() { // from class: lh.g
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    LauncherButtons launcherButtons = this.f27932a;
                    FragmentActivity fragmentActivity2 = launcherButtons.f33643a;
                    if (fragmentActivity2.isFinishing()) {
                        return;
                    }
                    f fVar = new f(launcherView, launcherButtons, iVar2, 0);
                    cc.n nVar = x3.f1092a;
                    if (x3.a()) {
                        fVar.invoke();
                    } else {
                        x3.d(fragmentActivity2, 2, false, new f0(new m2(fVar, 5), 2));
                    }
                }
            });
            launcherView.getHolder().setOnLongClickListener(new View.OnLongClickListener() { // from class: lh.h
                @Override // android.view.View.OnLongClickListener
                public final boolean onLongClick(View view) {
                    LauncherButtons launcherButtons = this.f27935a;
                    FragmentActivity fragmentActivity2 = launcherButtons.f33643a;
                    if (!fragmentActivity2.isFinishing()) {
                        cc.n nVar = x3.f1092a;
                        if (x3.a()) {
                            pc.p<Activity, studio.scillarium.ottnavigator.c, cc.r> pVar = iVar2.f33658f;
                            if (pVar != null) {
                                pVar.invoke(fragmentActivity2, launcherButtons.f33644b);
                                return true;
                            }
                            if (((int) g3.f26778y0.t(true)) >= 0) {
                                if (x3.c(2) && g3.f26695j3.l(true)) {
                                    new z0(false, new r1(27), null, null, null, null, null, null, null, null, null, null, null, Arrays.asList(e1.f26549x, e1.f26550y, new z0(false, new f2(24), null, null, new g2(25), null, null, null, null, null, null, null, new s1(28), null, null, new h2(24), false, null, false, false, true, false, 5205997), new t2(new u1(27)), new z0(false, new y1(26), null, null, null, null, null, null, null, null, null, null, null, null, null, new ch.j(launcherButtons, 3), false, null, false, false, false, false, 8355837)), null, null, false, null, false, false, false, false, 8380413).a(fragmentActivity2, null);
                                    return true;
                                }
                                new e1().a(fragmentActivity2, null);
                            }
                        }
                    }
                    return true;
                }
            });
            final kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
            a0Var.f27018a = ah.a.f(111544595644416L, strArr);
            launcherView.getHolder().setOnKeyListener(new View.OnKeyListener() { // from class: lh.i
                /* JADX WARN: Multi-variable type inference failed */
                /* JADX WARN: Type inference failed for: r6v3, types: [T, java.lang.String] */
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i16, KeyEvent keyEvent) {
                    LauncherButtons launcherButtons = this;
                    FragmentActivity fragmentActivity2 = launcherButtons.f33643a;
                    studio.scillarium.ottnavigator.c cVar = launcherButtons.f33644b;
                    if (k0.f35915a.contains(Integer.valueOf(i16)) && keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 1) {
                        pc.p<Activity, studio.scillarium.ottnavigator.c, cc.r> pVar = iVar2.f33658f;
                        if (pVar != null) {
                            pVar.invoke(fragmentActivity2, cVar);
                            return true;
                        }
                        cc.n nVar = x3.f1092a;
                        x3.f(fragmentActivity2, new eg.a(launcherButtons, 4));
                        return true;
                    }
                    if (7 <= i16 && i16 < 17 && keyEvent.getAction() == 0 && keyEvent.getRepeatCount() == 0) {
                        kotlin.jvm.internal.a0 a0Var2 = a0Var;
                        Object obj4 = a0Var2.f27018a;
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(obj4);
                        sb2.append((char) (i16 + 41));
                        ?? string = sb2.toString();
                        a0Var2.f27018a = string;
                        if (!jg.d.b(string)) {
                            Integer num2 = fh.m.f23010a;
                            fh.m.a((String) a0Var2.f27018a);
                            return true;
                        }
                    } else {
                        if (i16 != 172) {
                            return false;
                        }
                        if (keyEvent.getAction() == 1) {
                            if (g3.f26670e4.l(true)) {
                                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                                cVar.f0(null, null);
                                return true;
                            }
                            cVar.g0();
                        }
                    }
                    return true;
                }
            });
            arrayList3.add(new cc.j(launcherView, iVar2));
            fragmentActivity = fragmentActivity;
            linearLayout = linearLayout;
        }
        this.f33647e = arrayList3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b() {
        Object next;
        ah.a.f(111561775513600L, xa.k.f36809a);
        Iterator it = ((Iterable) this.f33647e).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!kotlin.jvm.internal.l.a(((i) ((cc.j) next).f5589b).f33653a, "profiles"));
        cc.j jVar = (cc.j) next;
        if (jVar != null) {
            LauncherView launcherView = (LauncherView) jVar.f5588a;
            i iVar = (i) jVar.f5589b;
            boolean zBooleanValue = ((Boolean) iVar.f33659g.invoke(launcherView)).booleanValue();
            int i10 = 0;
            if (zBooleanValue != (launcherView.getVisibility() == 0)) {
                if (zBooleanValue) {
                    launcherView.setVisibility(0);
                    Iterable iterable = (Iterable) this.f33647e;
                    ArrayList arrayList = new ArrayList();
                    for (Object obj : iterable) {
                        if (kotlin.jvm.internal.l.a(((i) ((cc.j) obj).f5589b).f33653a, "profiles")) {
                            break;
                        } else {
                            arrayList.add(obj);
                        }
                    }
                    if (!arrayList.isEmpty()) {
                        int size = arrayList.size();
                        int i11 = 0;
                        while (i11 < size) {
                            Object obj2 = arrayList.get(i11);
                            i11++;
                            cc.j jVar2 = (cc.j) obj2;
                            if (((View) jVar2.f5588a).getVisibility() == 0 && kotlin.jvm.internal.l.a(((LauncherView) jVar2.f5588a).getContainer$tv_release(), launcherView.getContainer$tv_release()) && (i10 = i10 + 1) < 0) {
                                dc.l.M();
                                throw null;
                            }
                        }
                    }
                    if (i10 >= launcherView.getContainer$tv_release().getChildCount()) {
                        launcherView.getContainer$tv_release().addView(launcherView);
                    } else {
                        launcherView.getContainer$tv_release().addView(launcherView, i10);
                    }
                } else {
                    launcherView.setVisibility(8);
                    launcherView.getContainer$tv_release().removeView(launcherView);
                }
            }
            if (zBooleanValue) {
                launcherView.getTitle().setText((CharSequence) iVar.f33655c.invoke());
                Object objInvoke = iVar.f33656d.invoke();
                if (objInvoke instanceof Integer) {
                    launcherView.getIcon().a(((Number) objInvoke).intValue());
                } else if (objInvoke instanceof gg.a) {
                    launcherView.getIcon().d(((gg.a) objInvoke).f23529a);
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void c() {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        for (cc.j jVar : (Iterable) this.f33647e) {
            LauncherView launcherView = (LauncherView) jVar.f5588a;
            i iVar = (i) jVar.f5589b;
            boolean z10 = wc.q.z(wc.q.B(new l0(launcherView.getContainer$tv_release()), new b2(24)), launcherView);
            boolean zBooleanValue = ((Boolean) iVar.f33659g.invoke(launcherView)).booleanValue();
            if (z10 != zBooleanValue) {
                if (z10) {
                    launcherView.setVisibility(8);
                    launcherView.getContainer$tv_release().removeView(launcherView);
                }
                if (zBooleanValue) {
                    launcherView.setVisibility(0);
                    Integer num = (Integer) linkedHashMap.get(launcherView.getContainer$tv_release());
                    if ((num != null ? num.intValue() : 0) >= launcherView.getContainer$tv_release().getChildCount()) {
                        launcherView.getContainer$tv_release().addView(launcherView);
                    } else {
                        ViewGroup container$tv_release = launcherView.getContainer$tv_release();
                        Integer num2 = (Integer) linkedHashMap.get(launcherView.getContainer$tv_release());
                        container$tv_release.addView(launcherView, num2 != null ? num2.intValue() : 0);
                    }
                    ViewGroup container$tv_release2 = launcherView.getContainer$tv_release();
                    Integer num3 = (Integer) linkedHashMap.get(launcherView.getContainer$tv_release());
                    linkedHashMap.put(container$tv_release2, Integer.valueOf((num3 != null ? num3.intValue() : 0) + 1));
                }
            } else if (zBooleanValue) {
                ViewGroup container$tv_release3 = launcherView.getContainer$tv_release();
                Integer num4 = (Integer) linkedHashMap.get(launcherView.getContainer$tv_release());
                linkedHashMap.put(container$tv_release3, Integer.valueOf((num4 != null ? num4.intValue() : 0) + 1));
            }
        }
    }
}
