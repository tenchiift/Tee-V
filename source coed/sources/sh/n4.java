package sh;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.FragmentActivity;
import com.rubensousa.dpadrecyclerview.DpadRecyclerView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class n4 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final jh.j f33054e;

    public static final class a {
        /* JADX WARN: Multi-variable type inference failed */
        @SuppressLint({"SetTextI18n"})
        public static void a(FragmentActivity fragmentActivity, jh.j jVar, TextView textView, TextView textView2, LinearLayout linearLayout) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(143185619714048L, strArr);
            ah.a.f(143202799583232L, strArr);
            ah.a.f(143219979452416L, strArr);
            ah.a.f(143262929125376L, strArr);
            ah.a.f(143314468732928L, strArr);
            ArrayList arrayList = new ArrayList();
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.category_by_unsorted);
            ah.a.f(143340238536704L, strArr);
            ag.y<jh.j> yVar = jVar.f25968d;
            ArrayList arrayList2 = new ArrayList();
            Iterator it = yVar.iterator();
            while (true) {
                ag.y.a aVar = (ag.y.a) it;
                if (!aVar.hasNext()) {
                    break;
                }
                Object next = aVar.next();
                if (((jh.j) next).f25966b == ng.j.f29082g) {
                    arrayList2.add(next);
                }
            }
            cc.j jVar2 = new cc.j(string, arrayList2);
            boolean zIsEmpty = arrayList2.isEmpty();
            AttributeSet attributeSet = null;
            if (zIsEmpty) {
                jVar2 = null;
            }
            if (jVar2 != null) {
                arrayList.add(jVar2);
            }
            ag.y<jh.j> yVar2 = jVar.f25968d;
            ArrayList arrayList3 = new ArrayList();
            Iterator it2 = yVar2.iterator();
            while (true) {
                ag.y.a aVar2 = (ag.y.a) it2;
                if (!aVar2.hasNext()) {
                    break;
                }
                Object next2 = aVar2.next();
                if (((jh.j) next2).f25966b == ng.j.f29081f) {
                    arrayList3.add(next2);
                }
            }
            ArrayList arrayList4 = new ArrayList(dc.m.O(arrayList3));
            int size = arrayList3.size();
            int i10 = 0;
            while (i10 < size) {
                Object obj = arrayList3.get(i10);
                i10++;
                jh.j jVar3 = (jh.j) obj;
                arrayList4.add(new cc.j(jVar3.f25967c.f22868a, jVar3.f25968d));
            }
            arrayList.addAll(arrayList4);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            int size2 = arrayList.size();
            int i11 = 1;
            int i12 = 1;
            int i13 = 0;
            while (i13 < size2) {
                Object obj2 = arrayList.get(i13);
                i13++;
                cc.j jVar4 = (cc.j) obj2;
                String str = (String) jVar4.f5588a;
                List list = (List) jVar4.f5589b;
                final mh.p pVar = (mh.p) linkedHashMap.get(Integer.valueOf(i12 - 1));
                DpadRecyclerView dpadRecyclerView = new DpadRecyclerView(fragmentActivity, attributeSet, 6);
                dpadRecyclerView.setOrientation(0);
                dpadRecyclerView.setClipChildren(false);
                dpadRecyclerView.setClipToPadding(false);
                boolean z10 = vh.m1.f35931a;
                ViewGroup.MarginLayoutParams marginLayoutParams = new ViewGroup.MarginLayoutParams(-1, vh.m1.m(170));
                marginLayoutParams.setMargins(0, vh.m1.m(8), 0, vh.m1.m(8));
                cc.r rVar = cc.r.f5602a;
                linearLayout.addView(dpadRecyclerView, marginLayoutParams);
                mh.p pVar2 = new mh.p(dpadRecyclerView, new m4(fragmentActivity, textView, str, new og.t(4)), null, new View.OnKeyListener() { // from class: sh.j4
                    @Override // android.view.View.OnKeyListener
                    public final boolean onKey(View view, int i14, KeyEvent keyEvent) {
                        mh.p pVar3;
                        if (keyEvent.getAction() != 0 || i14 != 19 || (pVar3 = pVar) == null) {
                            return false;
                        }
                        pVar3.e();
                        return true;
                    }
                }, null, new lh.j(textView2, i11), null, 1, 0, 1492);
                pVar2.i(list);
                linkedHashMap.put(Integer.valueOf(i12), pVar2);
                i12++;
                attributeSet = null;
            }
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n4(jh.j jVar) {
        super(22);
        ah.a.f(137134010793984L, xa.k.f36809a);
        this.f33054e = jVar;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.vod_series_select_widget;
    }

    @Override // sh.d
    @SuppressLint({"SetTextI18n"})
    public final void m(Activity activity) {
        ah.a.f(137151190663168L, xa.k.f36809a);
        super.m(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        TextView textView = (TextView) w4Var.findViewById(R.id.item_category_title);
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        TextView textView2 = (TextView) w4Var2.findViewById(R.id.item_counter_hor);
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        a.a((FragmentActivity) activity, this.f33054e, textView, textView2, (LinearLayout) w4Var3.findViewById(R.id.list_holder));
        w4 w4Var4 = this.f32751b;
        (w4Var4 != null ? w4Var4 : null).show();
    }
}
