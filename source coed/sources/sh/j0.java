package sh;

import android.app.Activity;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Handler;
import android.view.View;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;

/* JADX INFO: loaded from: classes4.dex */
public final class j0 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f32912e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f32913f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f32914g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final kg.g3 f32915h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final pc.a<cc.r> f32916i;
    public TextView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public TextView f32917k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TextView f32918l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TextView f32919m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public TextView f32920n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public RecyclerView f32921o;

    public static final class a extends RecyclerView.d0 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final TextView f32922b;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(View view) {
            super(view);
            String[] strArr = xa.k.f36809a;
            ah.a.f(137035226546176L, strArr);
            View viewFindViewById = view.findViewById(R.id.title);
            ah.a.f(137056701382656L, strArr);
            this.f32922b = (TextView) viewFindViewById;
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ mh.p f32924b;

        public b(mh.p pVar) {
            this.f32924b = pVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            Object next;
            try {
                j0 j0Var = j0.this;
                boolean z10 = j0Var.f32912e;
                mh.p pVar = this.f32924b;
                if (z10) {
                    Iterator it = ((Iterable) kg.d3.f26534e.getValue()).iterator();
                    do {
                        if (!it.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it.next();
                    } while (!kotlin.jvm.internal.l.a(((kg.d3) next).f26537a, kg.g3.N1.y(true)));
                    kg.d3 d3Var = (kg.d3) next;
                    pVar.f(d3Var != null ? d3Var.f26540d : null, null);
                    return;
                }
                if (j0Var.f32913f) {
                    pVar.f(kg.g3.O1.y(true), null);
                    return;
                }
                if (j0Var.f32914g) {
                    pVar.f(kg.g3.P1.y(true), null);
                    return;
                }
                kg.g3 g3Var = j0Var.f32915h;
                if (g3Var != null) {
                    kg.g3.a aVar = kg.g3.f26686i;
                    pVar.f(g3Var.y(true), null);
                }
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class c implements mh.b<a, String> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Activity f32926b;

        public c(Activity activity) {
            this.f32926b = activity;
        }

        @Override // mh.b
        public final void a(RecyclerView.d0 d0Var, Object obj) {
            Integer numValueOf;
            Integer numValueOf2;
            String strConcat;
            a aVar = (a) d0Var;
            final String str = (String) obj;
            String[] strArr = xa.k.f36809a;
            ah.a.f(140028818751488L, strArr);
            ah.a.f(140058883522560L, strArr);
            final j0 j0Var = j0.this;
            boolean z10 = j0Var.f32912e;
            final Activity activity = this.f32926b;
            if (z10) {
                kg.d3 d3VarO = j0.o(str);
                if (d3VarO == null) {
                    return;
                }
                TypedArray typedArrayObtainStyledAttributes = activity.obtainStyledAttributes(d3VarO.f26538b, new int[]{R.attr.bg_normal, R.attr.fg_normal});
                ah.a.f(140080358359040L, strArr);
                numValueOf2 = Integer.valueOf(typedArrayObtainStyledAttributes.getColor(0, -16777216));
                numValueOf = Integer.valueOf(typedArrayObtainStyledAttributes.getColor(1, -1));
                typedArrayObtainStyledAttributes.recycle();
            } else {
                if (j0Var.f32913f) {
                    boolean z11 = vh.m1.f35931a;
                    Integer numValueOf3 = Integer.valueOf(vh.m1.c(R.attr.fg_normal, activity));
                    kg.d3.a.C0266a c0266a = (kg.d3.a.C0266a) ((Map) kg.d3.f26536g.getValue()).get(str);
                    if (c0266a != null) {
                        w4 w4Var = j0Var.f32751b;
                        if (w4Var == null) {
                            w4Var = null;
                        }
                        TypedArray typedArrayObtainStyledAttributes2 = w4Var.f33341a.obtainStyledAttributes(c0266a.f26542b, new int[]{R.attr.fg_normal});
                        ah.a.f(140200617443328L, strArr);
                        numValueOf = Integer.valueOf(typedArrayObtainStyledAttributes2.getColor(0, -1));
                        typedArrayObtainStyledAttributes2.recycle();
                    } else {
                        numValueOf = numValueOf3;
                    }
                } else if (j0Var.f32914g) {
                    boolean z12 = vh.m1.f35931a;
                    Integer numValueOf4 = Integer.valueOf(vh.m1.c(R.attr.fg_highlight, activity));
                    kg.d3.a.C0266a c0266a2 = (kg.d3.a.C0266a) ((Map) kg.d3.f26536g.getValue()).get(str);
                    if (c0266a2 != null) {
                        w4 w4Var2 = j0Var.f32751b;
                        if (w4Var2 == null) {
                            w4Var2 = null;
                        }
                        TypedArray typedArrayObtainStyledAttributes3 = w4Var2.f33341a.obtainStyledAttributes(c0266a2.f26543c, new int[]{R.attr.fg_highlight});
                        ah.a.f(140320876527616L, strArr);
                        numValueOf = Integer.valueOf(typedArrayObtainStyledAttributes3.getColor(0, -1));
                        typedArrayObtainStyledAttributes3.recycle();
                    } else {
                        numValueOf = numValueOf4;
                    }
                } else if (j0Var.f32915h != null) {
                    kg.d3.a.C0266a c0266a3 = (kg.d3.a.C0266a) ((Map) kg.d3.f26536g.getValue()).get(str);
                    numValueOf = Integer.valueOf(ag.h0.z(c0266a3 != null ? c0266a3.f26544d : 15790320));
                } else {
                    numValueOf = null;
                    numValueOf2 = null;
                }
                numValueOf2 = null;
            }
            if (numValueOf2 != null) {
                aVar.f32922b.setBackgroundColor(numValueOf2.intValue());
            }
            if (numValueOf != null) {
                aVar.f32922b.setTextColor(numValueOf.intValue());
            }
            TextView textView = aVar.f32922b;
            switch (str.hashCode()) {
                case 113064:
                    if (!str.equals(ah.a.f(140441135611904L, strArr))) {
                        strConcat = str;
                    } else {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                        ah.a.f(140527034957824L, strArr);
                        strConcat = string.concat(" *");
                    }
                    break;
                case 3505087:
                    if (!str.equals(ah.a.f(140479790317568L, strArr))) {
                        strConcat = str;
                    } else {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                        ah.a.f(140664473911296L, strArr);
                        strConcat = string2.concat(" glass");
                    }
                    break;
                case 3505099:
                    if (!str.equals(ah.a.f(140501265154048L, strArr))) {
                        strConcat = str;
                    } else {
                        studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                        String string3 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                        ah.a.f(140595754434560L, strArr);
                        strConcat = string3.concat(" solid");
                    }
                    break;
                case 3505100:
                    if (!str.equals(ah.a.f(140458315481088L, strArr))) {
                        strConcat = str;
                    } else {
                        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                        String string4 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.random_choice);
                        ah.a.f(140733193388032L, strArr);
                        strConcat = string4.concat(" transparent");
                    }
                    break;
                default:
                    strConcat = str;
                    break;
            }
            textView.setText(strConcat);
            aVar.itemView.setOnClickListener(new View.OnClickListener() { // from class: sh.k0
                @Override // android.view.View.OnClickListener
                public final void onClick(View view) {
                    j0 j0Var2 = j0Var;
                    boolean z13 = j0Var2.f32912e;
                    String str2 = str;
                    Activity activity2 = activity;
                    String[] strArr2 = xa.k.f36809a;
                    if (z13) {
                        kg.d3 d3VarO2 = j0.o(str2);
                        if (d3VarO2 == null) {
                            return;
                        }
                        if (!j0.p().contains(str2)) {
                            str2 = d3VarO2.f26537a;
                        }
                        kg.g3.a.c(kg.g3.f26686i, kg.g3.N1, str2);
                        boolean z14 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                        String string5 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_restart);
                        ah.a.f(140801912864768L, strArr2);
                        vh.m1.B(activity2, string5, null);
                    } else if (j0Var2.f32913f) {
                        kg.g3.a aVar2 = kg.g3.f26686i;
                        kg.g3 g3Var = kg.g3.O1;
                        if (!((Map) kg.d3.f26536g.getValue()).keySet().contains(str2)) {
                            str2 = null;
                        }
                        kg.g3.a.c(aVar2, g3Var, str2);
                        boolean z15 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar6 = studio.scillarium.ottnavigator.b.f33462g;
                        String string6 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_restart);
                        ah.a.f(140870632341504L, strArr2);
                        vh.m1.B(activity2, string6, null);
                    } else if (j0Var2.f32914g) {
                        kg.g3.a aVar3 = kg.g3.f26686i;
                        kg.g3 g3Var2 = kg.g3.P1;
                        if (!((Map) kg.d3.f26536g.getValue()).keySet().contains(str2)) {
                            str2 = null;
                        }
                        kg.g3.a.c(aVar3, g3Var2, str2);
                        boolean z16 = vh.m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar7 = studio.scillarium.ottnavigator.b.f33462g;
                        String string7 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.feature_requires_restart);
                        ah.a.f(140939351818240L, strArr2);
                        vh.m1.B(activity2, string7, null);
                    } else {
                        kg.g3 g3Var3 = j0Var2.f32915h;
                        if (g3Var3 != null) {
                            kg.g3.a aVar4 = kg.g3.f26686i;
                            if (!((Map) kg.d3.f26536g.getValue()).keySet().contains(str2)) {
                                str2 = null;
                            }
                            kg.g3.a.c(aVar4, g3Var3, str2);
                        }
                    }
                    int i10 = BaseTopLevelActivity.f33629l;
                    Resources.Theme theme = activity2.getTheme();
                    ah.a.f(141003776327680L, strArr2);
                    BaseTopLevelActivity.a.a(theme);
                    boolean z17 = vh.m1.f35931a;
                    vh.m1.f35934d.evictAll();
                    j0Var2.d();
                }
            });
        }

        @Override // mh.b
        public final int b() {
            return R.layout.palette_item;
        }

        @Override // mh.b
        public final RecyclerView.d0 c(View view) {
            ah.a.f(140007343915008L, xa.k.f36809a);
            return new a(view);
        }

        @Override // mh.b
        public final /* bridge */ /* synthetic */ void d(RecyclerView.d0 d0Var) {
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(kg.g3 g3Var, pc.a aVar, int i10) {
        super(7);
        boolean z10 = (i10 & 1) == 0;
        boolean z11 = (i10 & 2) == 0;
        boolean z12 = (i10 & 4) == 0;
        g3Var = (i10 & 8) != 0 ? null : g3Var;
        aVar = (i10 & 16) != 0 ? null : aVar;
        this.f32912e = z10;
        this.f32913f = z11;
        this.f32914g = z12;
        this.f32915h = g3Var;
        this.f32916i = aVar;
    }

    public static kg.d3 o(Object obj) {
        Object next;
        String[] strArr = xa.k.f36809a;
        if (kotlin.jvm.internal.l.a(obj, ah.a.f(138306536865792L, strArr))) {
            kg.g3.f26686i.getClass();
            return kg.g3.a.i(Integer.MIN_VALUE, false);
        }
        if (kotlin.jvm.internal.l.a(obj, ah.a.f(138323716734976L, strArr))) {
            kg.g3.f26686i.getClass();
            return kg.g3.a.i(-1, false);
        }
        if (kotlin.jvm.internal.l.a(obj, ah.a.f(138345191571456L, strArr))) {
            kg.g3.f26686i.getClass();
            return kg.g3.a.i(0, false);
        }
        if (kotlin.jvm.internal.l.a(obj, ah.a.f(138366666407936L, strArr))) {
            kg.g3.f26686i.getClass();
            return kg.g3.a.i(1, false);
        }
        Iterator it = ((Iterable) kg.d3.f26534e.getValue()).iterator();
        while (it.hasNext()) {
            next = it.next();
            if (kotlin.jvm.internal.l.a(((kg.d3) next).f26540d, obj)) {
                return (kg.d3) next;
            }
        }
        next = null;
        return (kg.d3) next;
    }

    public static List p() {
        String[] strArr = xa.k.f36809a;
        return Arrays.asList(ah.a.f(138224932487168L, strArr), ah.a.f(138242112356352L, strArr), ah.a.f(138263587192832L, strArr), ah.a.f(138285062029312L, strArr));
    }

    @Override // sh.d
    public final boolean b() {
        return false;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.palette_select;
    }

    @Override // sh.d
    public final void i() {
        int i10 = BaseTopLevelActivity.f33629l;
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        Resources.Theme theme = w4Var.f33341a.getTheme();
        ah.a.f(138388141244416L, xa.k.f36809a);
        BaseTopLevelActivity.a.a(theme);
        boolean z10 = vh.m1.f35931a;
        vh.m1.f35934d.evictAll();
        pc.a<cc.r> aVar = this.f32916i;
        if (aVar != null) {
            aVar.invoke();
        }
    }

    @Override // sh.d
    public final void m(Activity activity) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(137198435303424L, strArr);
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        View viewFindViewById = w4Var.findViewById(R.id.palette_select_darker);
        ah.a.f(137237090009088L, strArr);
        this.j = (TextView) viewFindViewById;
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        View viewFindViewById2 = w4Var2.findViewById(R.id.palette_select_highlight);
        ah.a.f(137314399420416L, strArr);
        this.f32917k = (TextView) viewFindViewById2;
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        View viewFindViewById3 = w4Var3.findViewById(R.id.palette_select_normal);
        ah.a.f(137391708831744L, strArr);
        this.f32918l = (TextView) viewFindViewById3;
        w4 w4Var4 = this.f32751b;
        if (w4Var4 == null) {
            w4Var4 = null;
        }
        View viewFindViewById4 = w4Var4.findViewById(R.id.palette_select_normal2);
        ah.a.f(137469018243072L, strArr);
        this.f32919m = (TextView) viewFindViewById4;
        w4 w4Var5 = this.f32751b;
        if (w4Var5 == null) {
            w4Var5 = null;
        }
        View viewFindViewById5 = w4Var5.findViewById(R.id.palette_select_on_background);
        ah.a.f(137546327654400L, strArr);
        this.f32920n = (TextView) viewFindViewById5;
        w4 w4Var6 = this.f32751b;
        if (w4Var6 == null) {
            w4Var6 = null;
        }
        View viewFindViewById6 = w4Var6.findViewById(R.id.palette_select_list);
        ah.a.f(137623637065728L, strArr);
        RecyclerView recyclerView = (RecyclerView) viewFindViewById6;
        this.f32921o = recyclerView;
        mh.p pVar = new mh.p(recyclerView, new c(activity), null, null, new ah.s4(this, 7), null, new kg.c2(28), 0, 0, 1772);
        RecyclerView recyclerView2 = this.f32921o;
        if (recyclerView2 == null) {
            ah.a.f(137722421313536L, strArr);
            recyclerView2 = null;
        }
        pVar.j(3, !recyclerView2.isInTouchMode());
        if (this.f32912e) {
            List listP = p();
            Iterable iterable = (Iterable) kg.d3.f26534e.getValue();
            ArrayList arrayList = new ArrayList(dc.m.O(iterable));
            Iterator it = iterable.iterator();
            while (it.hasNext()) {
                arrayList.add(((kg.d3) it.next()).f26540d);
            }
            pVar.i(dc.s.l0(dc.s.q0(arrayList), listP));
        } else {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.by_default);
            ah.a.f(137748191117312L, strArr);
            pVar.i(dc.s.l0(dc.s.q0(((Map) kg.d3.f26536g.getValue()).keySet()), Collections.singletonList(string)));
            TextView textView = this.j;
            if (textView == null) {
                ah.a.f(137812615626752L, strArr);
                textView = null;
            }
            boolean z10 = vh.m1.f35931a;
            textView.setBackgroundColor(vh.m1.c(R.attr.bg_dark, activity));
            TextView textView2 = this.j;
            if (textView2 == null) {
                ah.a.f(137859860267008L, strArr);
                textView2 = null;
            }
            textView2.setTextColor(vh.m1.c(R.attr.fg_normal, activity));
            TextView textView3 = this.f32918l;
            if (textView3 == null) {
                ah.a.f(137907104907264L, strArr);
                textView3 = null;
            }
            textView3.setBackgroundColor(vh.m1.c(R.attr.bg_normal, activity));
            TextView textView4 = this.f32918l;
            if (textView4 == null) {
                ah.a.f(137954349547520L, strArr);
                textView4 = null;
            }
            textView4.setTextColor(vh.m1.c(R.attr.fg_normal, activity));
            TextView textView5 = this.f32917k;
            if (textView5 == null) {
                ah.a.f(138001594187776L, strArr);
                textView5 = null;
            }
            textView5.setBackgroundColor(vh.m1.c(R.attr.bg_light, activity));
            TextView textView6 = this.f32917k;
            if (textView6 == null) {
                ah.a.f(138061723729920L, strArr);
                textView6 = null;
            }
            textView6.setTextColor(vh.m1.c(R.attr.fg_highlight, activity));
            TextView textView7 = this.f32919m;
            if (textView7 == null) {
                ah.a.f(138121853272064L, strArr);
                textView7 = null;
            }
            textView7.setBackgroundColor(vh.m1.c(R.attr.bg_normal, activity));
            TextView textView8 = this.f32919m;
            if (textView8 == null) {
                ah.a.f(138173392879616L, strArr);
                textView8 = null;
            }
            textView8.setTextColor(vh.m1.c(R.attr.fg_normal, activity));
        }
        cc.n nVar = ag.g0.f588c;
        Integer num = 50;
        long jLongValue = num.longValue();
        b bVar2 = new b(pVar);
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(bVar2);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar2, jLongValue);
        }
        w4 w4Var7 = this.f32751b;
        (w4Var7 != null ? w4Var7 : null).show();
    }
}
