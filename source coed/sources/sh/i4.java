package sh;

import ah.k5;
import android.app.Activity;
import android.net.Uri;
import android.os.Handler;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedList;
import net.steamcrafted.materialiconlib.MaterialIconView;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.IconWithText;
import studio.scillarium.ottnavigator.ui.views.ShowDescriptionView;

/* JADX INFO: loaded from: classes4.dex */
public final class i4 extends sh.d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final jh.j f32905e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f32906f;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ View f32907a;

        public a(View view) {
            this.f32907a = view;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f32907a.requestFocus();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b<T> implements Comparator {
        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.util.Comparator
        public final int compare(T t10, T t11) {
            fg.c cVar = ((jh.j) t10).f25967c;
            Integer numValueOf = Integer.valueOf((cVar.j * 1000) + cVar.f22877k);
            fg.c cVar2 = ((jh.j) t11).f25967c;
            return com.google.android.gms.common.api.internal.n.b(numValueOf, Integer.valueOf((cVar2.j * 1000) + cVar2.f22877k));
        }
    }

    public static final class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ IconWithText f32908a;

        public c(IconWithText iconWithText) {
            this.f32908a = iconWithText;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f32908a.requestFocus();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ View f32909a;

        public d(View view) {
            this.f32909a = view;
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                this.f32909a.requestFocus();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i4(jh.j jVar, boolean z10) {
        super(16);
        ah.a.f(141566417043456L, xa.k.f36809a);
        this.f32905e = jVar;
        this.f32906f = z10;
    }

    @Override // sh.d
    public final int h() {
        return this.f32906f ? R.layout.plain_vod_info_widget : R.layout.vod_info_widget_fs;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v25, types: [T, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r6v29, types: [T, java.lang.Object] */
    @Override // sh.d
    public final void m(Activity activity) {
        char c10;
        int i10;
        int i11;
        w4 w4Var;
        int i12;
        String string;
        long j;
        int i13;
        Integer num = 20;
        jh.j jVar = this.f32905e;
        String[] strArr = xa.k.f36809a;
        ah.a.f(141583596912640L, strArr);
        super.m(activity);
        boolean z10 = this.f32906f;
        if (!z10 && !kg.g3.W0.l(true)) {
            w4 w4Var2 = this.f32751b;
            if (w4Var2 == null) {
                w4Var2 = null;
            }
            View viewFindViewById = w4Var2.findViewById(R.id.left_column);
            if (viewFindViewById != null) {
                viewFindViewById.setVisibility(8);
                cc.r rVar = cc.r.f5602a;
            }
        }
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        View viewFindViewById2 = w4Var3.findViewById(R.id.content);
        if (viewFindViewById2 != null) {
            boolean z11 = vh.m1.f35931a;
            viewFindViewById2.setBackgroundColor((int) (((long) vh.m1.c(R.attr.bg_dark, activity)) | 4278190080L));
            cc.r rVar2 = cc.r.f5602a;
        }
        int i14 = 3;
        if (!z10) {
            w4 w4Var4 = this.f32751b;
            if (w4Var4 == null) {
                w4Var4 = null;
            }
            View viewFindViewById3 = w4Var4.findViewById(R.id.click_catcher);
            if (viewFindViewById3 != null) {
                viewFindViewById3.setOnClickListener(new oh.y3(this, i14));
                cc.r rVar3 = cc.r.f5602a;
            }
            w4 w4Var5 = this.f32751b;
            if (w4Var5 == null) {
                w4Var5 = null;
            }
            View viewFindViewById4 = w4Var5.findViewById(R.id.back);
            if (viewFindViewById4 != null) {
                boolean z12 = vh.m1.f35931a;
                vh.m1.a(viewFindViewById4);
                viewFindViewById4.setOnClickListener(new com.google.android.material.textfield.a(this, 4));
            }
        }
        w4 w4Var6 = this.f32751b;
        if (w4Var6 == null) {
            w4Var6 = null;
        }
        MaterialIconView materialIconView = (MaterialIconView) w4Var6.findViewById(R.id.vod_poster_none);
        if (materialIconView != null) {
            materialIconView.setIcon(Integer.valueOf(jVar.f()));
            cc.r rVar4 = cc.r.f5602a;
        }
        w4 w4Var7 = this.f32751b;
        if (w4Var7 == null) {
            w4Var7 = null;
        }
        ImageView imageView = (ImageView) w4Var7.findViewById(R.id.vod_poster);
        if (imageView != null) {
            String str = jVar.f25967c.f22882p;
            if (str == null) {
                imageView.setVisibility(8);
                cc.r rVar5 = cc.r.f5602a;
            } else {
                y2.d dVarA = y2.a.a(imageView.getContext());
                h3.g.a aVar = new h3.g.a(imageView.getContext());
                aVar.f23766c = str;
                aVar.d(imageView);
                aVar.b(true);
                aVar.f23769f = m3.b.a(dc.k.C(new k3.b[]{new lh.c()}));
                dVarA.a(aVar.a());
            }
        }
        w4 w4Var8 = this.f32751b;
        if (w4Var8 == null) {
            w4Var8 = null;
        }
        ImageView imageView2 = (ImageView) w4Var8.findViewById(R.id.vod_list_bg);
        if (imageView2 != null) {
            if (jVar.a("bdi") == null) {
                String str2 = jVar.f25973i;
                if (str2 == null) {
                    str2 = jVar.f25967c.f22882p;
                }
                if (str2 == null) {
                    imageView2.setVisibility(8);
                    cc.r rVar6 = cc.r.f5602a;
                } else {
                    imageView2.setVisibility(0);
                    Uri uri = Uri.parse(str2);
                    y2.d dVarA2 = y2.a.a(imageView2.getContext());
                    h3.g.a aVar2 = new h3.g.a(imageView2.getContext());
                    aVar2.f23766c = uri;
                    aVar2.d(imageView2);
                    aVar2.b(true);
                    aVar2.f23769f = m3.b.a(dc.k.C(new k3.b[]{new lh.d()}));
                    dVarA2.a(aVar2.a());
                }
            }
            cc.r rVar7 = cc.r.f5602a;
        }
        w4 w4Var9 = this.f32751b;
        if (w4Var9 == null) {
            w4Var9 = null;
        }
        ImageView imageView3 = (ImageView) w4Var9.findViewById(R.id.vod_list_backdrop);
        if (imageView3 != null) {
            String strA = jVar.a("bdi");
            if (strA != null) {
                Uri uri2 = Uri.parse(strA);
                y2.d dVarA3 = y2.a.a(imageView3.getContext());
                h3.g.a aVar3 = new h3.g.a(imageView3.getContext());
                aVar3.f23766c = uri2;
                aVar3.d(imageView3);
                aVar3.b(true);
                dVarA3.a(aVar3.a());
            }
            cc.r rVar8 = cc.r.f5602a;
        }
        w4 w4Var10 = this.f32751b;
        if (w4Var10 == null) {
            w4Var10 = null;
        }
        ShowDescriptionView showDescriptionView = (ShowDescriptionView) w4Var10.findViewById(R.id.vod_info_desc);
        if (showDescriptionView != null) {
            ShowDescriptionView.h(showDescriptionView, false, 1);
            ShowDescriptionView.b(showDescriptionView, this.f32905e, null, 14);
            cc.r rVar9 = cc.r.f5602a;
        }
        if (!z10) {
            w4 w4Var11 = this.f32751b;
            if (w4Var11 == null) {
                w4Var11 = null;
            }
            TextView textView = (TextView) w4Var11.findViewById(R.id.vod_path);
            LinkedList linkedListL = jVar.l();
            ArrayList arrayList = new ArrayList();
            Iterator it = linkedListL.iterator();
            while (it.hasNext()) {
                String strE = ag.h0.E(((jh.j) it.next()).f25967c.f22868a);
                if (strE != null) {
                    arrayList.add(strE);
                }
            }
            textView.setText(dc.s.h0(arrayList, ah.a.f(141622251618304L, strArr), null, null, null, 62));
            w4 w4Var12 = this.f32751b;
            if (w4Var12 == null) {
                w4Var12 = null;
            }
            TextView textView2 = (TextView) w4Var12.findViewById(R.id.vod_title);
            if (textView2 != null) {
                textView2.setText(jVar.f25967c.f22868a);
                cc.r rVar10 = cc.r.f5602a;
            }
            w4 w4Var13 = this.f32751b;
            if (w4Var13 == null) {
                w4Var13 = null;
            }
            TextView textView3 = (TextView) w4Var13.findViewById(R.id.vod_episode);
            if (textView3 != null) {
                String strE2 = ag.h0.E(jVar.f25967c.c());
                if (strE2 == null) {
                    textView3.setVisibility(8);
                } else {
                    textView3.setText(strE2);
                }
                cc.r rVar11 = cc.r.f5602a;
            }
        }
        kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
        if (!jVar.f25968d.isEmpty()) {
            ArrayList arrayList2 = new ArrayList();
            ag.y<jh.j> yVar = jVar.f25968d;
            ArrayList arrayList3 = new ArrayList();
            Iterator it2 = yVar.iterator();
            while (true) {
                ag.y.a aVar4 = (ag.y.a) it2;
                if (!aVar4.hasNext()) {
                    break;
                }
                Object next = aVar4.next();
                jh.j jVar2 = (jh.j) next;
                if (jVar2.f25966b == ng.j.f29082g && jVar2.f25967c.f22877k > 0) {
                    arrayList3.add(next);
                }
            }
            int size = arrayList3.size();
            int i15 = 0;
            while (i15 < size) {
                Object obj = arrayList3.get(i15);
                i15++;
                arrayList2.add((jh.j) obj);
            }
            ag.y<jh.j> yVar2 = jVar.f25968d;
            ArrayList arrayList4 = new ArrayList();
            Iterator it3 = yVar2.iterator();
            while (true) {
                ag.y.a aVar5 = (ag.y.a) it3;
                if (!aVar5.hasNext()) {
                    break;
                }
                Object next2 = aVar5.next();
                if (((jh.j) next2).f25966b == ng.j.f29081f) {
                    arrayList4.add(next2);
                }
            }
            int size2 = arrayList4.size();
            int i16 = 0;
            while (i16 < size2) {
                Object obj2 = arrayList4.get(i16);
                i16++;
                ag.y<jh.j> yVar3 = ((jh.j) obj2).f25968d;
                ArrayList arrayList5 = new ArrayList();
                Iterator it4 = yVar3.iterator();
                while (true) {
                    ag.y.a aVar6 = (ag.y.a) it4;
                    if (!aVar6.hasNext()) {
                        break;
                    }
                    Object next3 = aVar6.next();
                    jh.j jVar3 = (jh.j) next3;
                    if (jVar3.f25966b == ng.j.f29082g && jVar3.f25967c.f22877k > 0) {
                        arrayList5.add(next3);
                    }
                }
                int size3 = arrayList5.size();
                int i17 = 0;
                while (i17 < size3) {
                    Object obj3 = arrayList5.get(i17);
                    i17++;
                    arrayList2.add((jh.j) obj3);
                }
            }
            if (arrayList2.size() > 1) {
                dc.p.S(arrayList2, new b());
            }
            a0Var.f27018a = dc.s.c0(arrayList2);
            dc.y yVar4 = new dc.y(arrayList2.iterator());
            Object obj4 = null;
            while (yVar4.f21760a.hasNext()) {
                Object next4 = yVar4.next();
                dc.x xVar = (dc.x) next4;
                Integer numE = k5.e((jh.j) xVar.f21759b, null, 2);
                if (numE != null) {
                    float fIntValue = numE.intValue();
                    fg.c cVar = ((jh.j) xVar.f21759b).f25967c;
                    if (fIntValue > (Math.abs(cVar.f22875h - cVar.f22874g) / ((long) 1000)) * 0.8f) {
                        obj4 = next4;
                    }
                }
            }
            dc.x xVar2 = (dc.x) obj4;
            if (xVar2 != null && (i13 = xVar2.f21758a + 1) >= 0 && i13 < arrayList2.size()) {
                a0Var.f27018a = arrayList2.get(i13);
            }
        }
        w4 w4Var14 = this.f32751b;
        if (w4Var14 == null) {
            w4Var14 = null;
        }
        IconWithText iconWithText = (IconWithText) w4Var14.findViewById(R.id.btn_vod_play);
        if (jVar.f25968d.isEmpty() || a0Var.f27018a != 0) {
            iconWithText.m471setIconQDZElBA(57);
            T t10 = a0Var.f27018a;
            if (t10 != 0) {
                c10 = 0;
                iconWithText.a(((jh.j) t10).f25967c.d(), false);
            } else {
                c10 = 0;
            }
            boolean z13 = vh.m1.f35931a;
            View[] viewArr = new View[1];
            viewArr[c10] = iconWithText;
            vh.m1.a(viewArr);
            cc.n nVar = ag.g0.f588c;
            long jLongValue = num.longValue();
            c cVar2 = new c(iconWithText);
            if (jLongValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(cVar2);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar2, jLongValue);
            }
            i10 = 1;
            iconWithText.setOnClickListener(new jg.n(this, (FragmentActivity) activity, a0Var, i10));
        } else {
            iconWithText.setVisibility(8);
            i10 = 1;
        }
        w4 w4Var15 = this.f32751b;
        if (w4Var15 == null) {
            w4Var15 = null;
        }
        View viewFindViewById5 = w4Var15.findViewById(R.id.btn_vod_more);
        boolean z14 = vh.m1.f35931a;
        View[] viewArr2 = new View[i10];
        viewArr2[0] = viewFindViewById5;
        vh.m1.a(viewArr2);
        FragmentActivity fragmentActivity = (FragmentActivity) activity;
        viewFindViewById5.setOnClickListener(new y3(i10, fragmentActivity, this));
        w4 w4Var16 = this.f32751b;
        if (w4Var16 == null) {
            w4Var16 = null;
        }
        IconWithText iconWithText2 = (IconWithText) w4Var16.findViewById(R.id.btn_vod_trailer);
        String strA2 = jVar.a("trl");
        if (strA2 == null) {
            iconWithText2.setVisibility(8);
        } else {
            iconWithText2.m471setIconQDZElBA(59);
            if (vh.m1.p(null)) {
                i11 = 1;
            } else {
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.watch_trailer);
                ah.a.f(141643726454784L, strArr);
                i11 = 1;
                iconWithText2.a(string2, true);
            }
            View[] viewArr3 = new View[i11];
            viewArr3[0] = iconWithText2;
            vh.m1.a(viewArr3);
            iconWithText2.setOnClickListener(new oh.p2(2, strA2, fragmentActivity));
        }
        w4 w4Var17 = this.f32751b;
        if (w4Var17 == null) {
            w4Var17 = null;
        }
        IconWithText iconWithText3 = (IconWithText) w4Var17.findViewById(R.id.btn_vod_favorite);
        if (iconWithText3 != null) {
            ah.e2.f761a.getClass();
            boolean zContains = ah.e2.f768h.f746g.contains(jVar.f25967c.f22868a);
            iconWithText3.m471setIconQDZElBA(zContains ? 99 : 100);
            w4Var = null;
            if (vh.m1.p(null)) {
                i12 = 1;
            } else {
                if (zContains) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_off_details);
                    j = 141712445931520L;
                } else {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.player_menu_favorite_on_details);
                    j = 141781165408256L;
                }
                ah.a.f(j, strArr);
                i12 = 1;
                iconWithText3.a(string, true);
            }
            View[] viewArr4 = new View[i12];
            viewArr4[0] = iconWithText3;
            vh.m1.a(viewArr4);
            iconWithText3.setOnClickListener(new p2(i12, this, iconWithText3));
        } else {
            w4Var = null;
        }
        w4 w4Var18 = this.f32751b;
        if (w4Var18 == null) {
            w4Var18 = w4Var;
        }
        View viewFindViewById6 = w4Var18.findViewById(R.id.series_select_block);
        w4 w4Var19 = this.f32751b;
        if (w4Var19 == null) {
            w4Var19 = w4Var;
        }
        View viewFindViewById7 = w4Var19.findViewById(R.id.btn_vod_list);
        if (viewFindViewById7 != null) {
            if (!jVar.f25968d.isEmpty() && viewFindViewById6 == null) {
                vh.m1.a(viewFindViewById7);
                if (a0Var.f27018a == 0) {
                    cc.n nVar2 = ag.g0.f588c;
                    long jLongValue2 = num.longValue();
                    d dVar = new d(viewFindViewById7);
                    if (jLongValue2 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(dVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(dVar, jLongValue2);
                    }
                }
                viewFindViewById7.setOnClickListener(new oh.q3(3, this, fragmentActivity));
            } else {
                viewFindViewById7.setVisibility(8);
            }
        }
        if (viewFindViewById6 != null) {
            if (jVar.f25968d.isEmpty()) {
                viewFindViewById6.setVisibility(8);
            } else {
                jh.j jVar4 = this.f32905e;
                w4 w4Var20 = this.f32751b;
                if (w4Var20 == null) {
                    w4Var20 = w4Var;
                }
                View viewFindViewById8 = w4Var20.findViewById(R.id.item_category_title);
                ah.a.f(141845589917696L, strArr);
                TextView textView4 = (TextView) viewFindViewById8;
                w4 w4Var21 = this.f32751b;
                if (w4Var21 == null) {
                    w4Var21 = w4Var;
                }
                View viewFindViewById9 = w4Var21.findViewById(R.id.item_counter_hor);
                ah.a.f(141922899329024L, strArr);
                TextView textView5 = (TextView) viewFindViewById9;
                w4 w4Var22 = this.f32751b;
                if (w4Var22 == null) {
                    w4Var22 = w4Var;
                }
                View viewFindViewById10 = w4Var22.findViewById(R.id.list_holder);
                ah.a.f(142000208740352L, strArr);
                n4.a.a(fragmentActivity, jVar4, textView4, textView5, (LinearLayout) viewFindViewById10);
                if (a0Var.f27018a == 0) {
                    cc.n nVar3 = ag.g0.f588c;
                    long jLongValue3 = num.longValue();
                    a aVar7 = new a(viewFindViewById6);
                    if (jLongValue3 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(aVar7);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar7, jLongValue3);
                    }
                }
            }
        }
        w4 w4Var23 = this.f32751b;
        (w4Var23 != null ? w4Var23 : w4Var).show();
    }

    @Override // sh.d
    public final int n() {
        return this.f32906f ? R.layout.plain_vod_info_widget : R.layout.vod_info_widget_vert;
    }
}
