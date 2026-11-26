package gh;

import ag.g0;
import ah.e2;
import ah.i0;
import ah.m2;
import ah.w0;
import ah.z3;
import android.app.Activity;
import android.app.Dialog;
import android.content.res.ColorStateList;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.util.TypedValue;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.fragment.app.FragmentActivity;
import cc.r;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import kg.g3;
import lh.u;
import og.a0;
import oh.d4;
import oh.i2;
import oh.k4;
import oh.n1;
import pc.p;
import sh.q4;
import sh.x;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.OutlineTextView;
import vh.e1;
import vh.m1;
import vh.r0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23566a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23567b;

    public /* synthetic */ k(Object obj, int i10) {
        this.f23566a = i10;
        this.f23567b = obj;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f23566a;
        int i11 = 3;
        Object obj = null;
        int i12 = 0;
        Object obj2 = this.f23567b;
        switch (i10) {
            case 0:
                a0.a aVar = (a0.a) obj2;
                a0 a0Var = a0.f29882a;
                if (a0.d(aVar.f29886a, true) != null) {
                    new l(null, false, aVar, 29).run();
                }
                return r.f5602a;
            case 1:
                cc.j<Long, ? extends p<? super Activity, ? super studio.scillarium.ottnavigator.c, r>> jVar = studio.scillarium.ottnavigator.c.o0;
                boolean z10 = m1.f35931a;
                FragmentActivity fragmentActivityK = ((studio.scillarium.ottnavigator.c) obj2).K();
                g0.d(new u(fragmentActivityK, new x(fragmentActivityK), obj, 7));
                return r.f5602a;
            case 2:
                ((studio.scillarium.ottnavigator.f) obj2).f33545h = true;
                return r.f5602a;
            case 3:
                ((z3) obj2).invoke();
                return r.f5602a;
            case 4:
                int iOrdinal = ((ng.i) obj2).f29074i.ordinal();
                if (iOrdinal == 0) {
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    return studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_desc_movies);
                }
                if (iOrdinal == 1) {
                    studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                    return studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_desc_tv_series);
                }
                if (iOrdinal == 2) {
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    return studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_desc_tv_shows);
                }
                switch (iOrdinal) {
                    case 19:
                    case 20:
                    case 21:
                        studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                        return studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_desc_from_fav);
                    case 22:
                    case 23:
                        studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                        return studio.scillarium.ottnavigator.b.a.a().getString(R.string.cat_vr_continue_prem);
                    default:
                        return null;
                }
            case 5:
                n1 n1Var = (n1) obj2;
                e2.f761a.getClass();
                List listJ = i0.j(e2.f765e, 5);
                ArrayList arrayList = new ArrayList(dc.m.O(listJ));
                Iterator it = listJ.iterator();
                while (it.hasNext()) {
                    arrayList.add(((ng.c) it.next()).p());
                }
                int size = arrayList.size();
                while (i12 < size) {
                    Object obj3 = arrayList.get(i12);
                    i12++;
                    ah.r rVar = (ah.r) obj3;
                    Boolean bool = rVar.f989c;
                    Boolean bool2 = Boolean.TRUE;
                    if (!kotlin.jvm.internal.l.a(bool, bool2)) {
                        rVar.f989c = bool2;
                        r rVar2 = r.f5602a;
                        e2.f761a.getClass();
                        e2.f769i.m();
                    }
                }
                new n1(n1Var.f30450a, null, null, n1Var.f30453d, null, 32);
                return r.f5602a;
            case 6:
                i2 i2Var = (i2) obj2;
                g0.d(new w0(i11, i2Var, new x(i2Var.f30361a)));
                return r.f5602a;
            case 7:
                d4 d4Var = (d4) obj2;
                jh.j jVar2 = d4Var.f30236l0;
                if (jVar2 == null) {
                    jVar2 = null;
                }
                d4.V(d4Var, jVar2, null, 6);
                return r.f5602a;
            case 8:
                g3.a.c(g3.f26686i, g3.f26760u4, "hor");
                ((k4) obj2).f30410a.X(false);
                return r.f5602a;
            case 9:
                int i13 = OutlineTextView.f33746d;
                return ColorStateList.valueOf(l0.a.c(((OutlineTextView) obj2).getTextColors().getDefaultColor(), 0.75f, -1073741824));
            case 10:
                sh.r rVar3 = (sh.r) obj2;
                Activity activity = rVar3.f33211b;
                fg.c cVar = rVar3.f33210a.f29073k;
                if (cVar == null) {
                    return r.f5602a;
                }
                m2 m2Var = new m2(rVar3, 15);
                ch.l lVar = new ch.l(rVar3, i11);
                AtomicInteger atomicInteger = e1.f35834a;
                ArrayList arrayList2 = new ArrayList(e1.d(cVar.f22868a, true));
                cc.n nVar = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                sh.p pVar = new sh.p(arrayList2, activity, m2Var, cVar, lVar);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(pVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(pVar, jLongValue);
                }
                return r.f5602a;
            case 11:
                return ((Dialog) obj2).findViewById(R.id.content_wrapper);
            case 12:
                Activity activity2 = ((q4) obj2).f33202a;
                ImageView imageView = new ImageView(activity2);
                boolean z11 = m1.f35931a;
                int iM = m1.m(96);
                imageView.setLayoutParams(new FrameLayout.LayoutParams(iM, iM));
                td.a aVar2 = new td.a(activity2);
                aVar2.c(875);
                aVar2.b(-1);
                int iApplyDimension = (int) TypedValue.applyDimension(1, 48, activity2.getResources().getDisplayMetrics());
                aVar2.f34421d = iApplyDimension;
                aVar2.f34423f.set(0, 0, iApplyDimension, iApplyDimension);
                imageView.setImageDrawable(aVar2.a());
                imageView.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setShape(1);
                gradientDrawable.setColor(1157627903);
                imageView.setBackground(gradientDrawable);
                int iM2 = m1.m(24);
                imageView.setPadding(iM2, iM2, iM2, iM2);
                return imageView;
            default:
                ((r0) obj2).c();
                return r.f5602a;
        }
    }
}
