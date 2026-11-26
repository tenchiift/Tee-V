package sh;

import android.app.Activity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.applovin.impl.v8;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class n2 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList<Object> f33046e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f33047f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final o3 f33048g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f33049h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public LayoutInflater f33050i;
    public LinearLayout j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public LinearLayout f33051k;

    public n2(ArrayList arrayList, Object obj, o3 o3Var) {
        super(10);
        this.f33046e = arrayList;
        this.f33047f = obj;
        this.f33048g = o3Var;
        this.f33049h = arrayList.indexOf(obj);
    }

    public static String q(Object obj, Integer num) {
        String str;
        String strC = num != null ? v8.c(num.intValue() + 1, ". ") : "";
        if (obj instanceof ng.e) {
            str = ((ng.e) obj).f29045c;
        } else {
            str = obj instanceof ng.c ? ((ng.c) obj).f29018b : "??";
        }
        return a9.a.d(strC, str);
    }

    @Override // sh.d
    public final int h() {
        return R.layout.reposition_widget;
    }

    @Override // sh.d
    public final void m(Activity activity) {
        ArrayList<Object> arrayList = this.f33046e;
        if (arrayList.isEmpty() || this.f33049h == -1) {
            return;
        }
        Object obj = this.f33047f;
        arrayList.remove(obj);
        boolean z10 = vh.m1.f35931a;
        vh.m1.y(activity);
        super.m(activity);
        this.f33050i = LayoutInflater.from(activity);
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        this.j = (LinearLayout) w4Var.findViewById(R.id.list_before);
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        ((TextView) w4Var2.findViewById(R.id.reposition_selected)).setText(q(obj, null));
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        this.f33051k = (LinearLayout) w4Var3.findViewById(R.id.list_after);
        o();
        w4 w4Var4 = this.f32751b;
        if (w4Var4 == null) {
            w4Var4 = null;
        }
        w4Var4.findViewById(R.id.btn_reposition_up).setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.c(this, 3));
        w4 w4Var5 = this.f32751b;
        if (w4Var5 == null) {
            w4Var5 = null;
        }
        w4Var5.findViewById(R.id.btn_reposition_top).setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.d(this, 5));
        w4 w4Var6 = this.f32751b;
        if (w4Var6 == null) {
            w4Var6 = null;
        }
        w4Var6.findViewById(R.id.btn_reposition_bottom).setOnClickListener(new com.applovin.impl.mediation.debugger.ui.testmode.e(this, 4));
        w4 w4Var7 = this.f32751b;
        if (w4Var7 == null) {
            w4Var7 = null;
        }
        w4Var7.findViewById(R.id.btn_reposition_down).setOnClickListener(new oh.q2(this, 1));
        w4 w4Var8 = this.f32751b;
        if (w4Var8 == null) {
            w4Var8 = null;
        }
        View viewFindViewById = w4Var8.findViewById(R.id.btn_reposition_ok);
        viewFindViewById.setOnClickListener(new oh.r2(this, 3));
        viewFindViewById.setOnKeyListener(new View.OnKeyListener() { // from class: sh.m2
            /* JADX WARN: Code duplicated, block: B:35:0x005b A[LOOP:0: B:34:0x0059->B:35:0x005b, LOOP_END] */
            /* JADX WARN: Code duplicated, block: B:37:0x0063  */
            /* JADX WARN: Code duplicated, block: B:39:0x0067  */
            /* JADX WARN: Code duplicated, block: B:43:? A[SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:46:0x006e A[SYNTHETIC] */
            /* JADX WARN: Code duplicated, block: B:47:? A[SYNTHETIC] */
            @Override // android.view.View.OnKeyListener
            public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
                int i11;
                int action = keyEvent.getAction();
                int i12 = 0;
                if (action == 0) {
                    n2 n2Var = this.f33027a;
                    if (i10 == 92) {
                        while (i12 < 5) {
                            i11 = n2Var.f33049h;
                            if (i11 > 0) {
                                n2Var.f33049h = i11 - 1;
                                n2Var.o();
                            }
                            i12++;
                        }
                    } else if (i10 == 93) {
                        while (i12 < 5) {
                            n2Var.p();
                            i12++;
                        }
                    } else if (i10 == 166) {
                        while (i12 < 5) {
                            i11 = n2Var.f33049h;
                            if (i11 > 0) {
                                n2Var.f33049h = i11 - 1;
                                n2Var.o();
                            }
                            i12++;
                        }
                    } else if (i10 == 167 || i10 == 274) {
                        while (i12 < 5) {
                            n2Var.p();
                            i12++;
                        }
                    } else if (i10 != 275) {
                        switch (i10) {
                            case 19:
                                int i13 = n2Var.f33049h;
                                if (i13 > 0) {
                                    n2Var.f33049h = i13 - 1;
                                    n2Var.o();
                                    return true;
                                }
                                break;
                            case 20:
                                n2Var.p();
                                return true;
                            case 21:
                                if (n2Var.f33049h > 0) {
                                    n2Var.f33049h = 0;
                                    n2Var.o();
                                    return true;
                                }
                                break;
                            case 22:
                                int i14 = n2Var.f33049h;
                                ArrayList<Object> arrayList2 = n2Var.f33046e;
                                if (i14 < arrayList2.size()) {
                                    n2Var.f33049h = arrayList2.size();
                                    n2Var.o();
                                    return true;
                                }
                                break;
                            default:
                                switch (i10) {
                                    case 87:
                                    case 90:
                                        while (i12 < 5) {
                                            n2Var.p();
                                            i12++;
                                        }
                                        break;
                                    case 88:
                                    case 89:
                                        while (i12 < 5) {
                                            i11 = n2Var.f33049h;
                                            if (i11 > 0) {
                                                n2Var.f33049h = i11 - 1;
                                                n2Var.o();
                                            }
                                            i12++;
                                        }
                                        break;
                                }
                                break;
                        }
                    } else {
                        while (i12 < 5) {
                            i11 = n2Var.f33049h;
                            if (i11 > 0) {
                                n2Var.f33049h = i11 - 1;
                                n2Var.o();
                            }
                            i12++;
                        }
                    }
                    return true;
                }
                return false;
            }
        });
        viewFindViewById.requestFocus();
        w4 w4Var9 = this.f32751b;
        (w4Var9 != null ? w4Var9 : null).show();
    }

    @Override // sh.d
    public final int n() {
        return R.layout.reposition_widget_vertical;
    }

    public final void o() {
        LinearLayout linearLayout = this.j;
        if (linearLayout == null) {
            linearLayout = null;
        }
        linearLayout.removeAllViews();
        LinearLayout linearLayout2 = this.f33051k;
        if (linearLayout2 == null) {
            linearLayout2 = null;
        }
        linearLayout2.removeAllViews();
        int i10 = this.f33049h;
        for (int iMax = Math.max(this.f33049h - 3, 0); iMax < i10; iMax++) {
            LinearLayout linearLayout3 = this.j;
            if (linearLayout3 == null) {
                linearLayout3 = null;
            }
            linearLayout3.addView(r(iMax));
        }
        int i11 = this.f33049h;
        int iMin = Math.min(i11 + 3, this.f33046e.size());
        while (i11 < iMin) {
            LinearLayout linearLayout4 = this.f33051k;
            if (linearLayout4 == null) {
                linearLayout4 = null;
            }
            linearLayout4.addView(r(i11));
            i11++;
        }
    }

    public final void p() {
        if (this.f33049h < this.f33046e.size()) {
            this.f33049h++;
            o();
        }
    }

    public final View r(int i10) {
        LayoutInflater layoutInflater = this.f33050i;
        if (layoutInflater == null) {
            layoutInflater = null;
        }
        LinearLayout linearLayout = this.j;
        View viewInflate = layoutInflater.inflate(R.layout.reposition_item_widget, (ViewGroup) (linearLayout != null ? linearLayout : null), false);
        ((TextView) viewInflate.findViewById(R.id.reposition_item)).setText(q(this.f33046e.get(i10), Integer.valueOf(i10)));
        return viewInflate;
    }
}
