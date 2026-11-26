package bb;

import android.content.SharedPreferences;
import android.graphics.Rect;
import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.gms.internal.cast.a2;
import com.google.android.gms.internal.cast.b2;
import com.google.android.gms.internal.cast.o2;
import com.google.android.gms.internal.cast.p2;
import com.google.android.gms.internal.cast.w2;
import com.google.android.gms.internal.cast.x2;
import com.google.android.gms.internal.cast.z1;
import j$.util.DesugarCollections;
import j7.f;
import j7.h;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import n4.m;
import t7.g;
import u4.e;
import za.r;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements h, e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f4584a;

    public a(int i10) {
        switch (i10) {
            case 2:
                this.f4584a = new SparseArray();
                break;
            default:
                this.f4584a = new Rect();
                break;
        }
    }

    public a(ArrayList arrayList) {
        this.f4584a = DesugarCollections.unmodifiableList(arrayList);
    }

    @Override // u4.e
    public int a(long j) {
        return j < 0 ? 0 : -1;
    }

    @Override // u4.e
    public List b(long j) {
        return j >= 0 ? (List) this.f4584a : Collections.EMPTY_LIST;
    }

    @Override // j7.h
    public void c(f fVar) {
        j7.c cVar = (j7.c) fVar;
        z1 z1Var = (z1) this.f4584a;
        if (z1Var.f11253f != null) {
            o7.b bVar = z1.f11247g;
            Log.w(bVar.f29671a, bVar.d("Start a session while there's already an active session. Create a new one.", new Object[0]));
        }
        z1Var.e(cVar);
        b2 b2Var = z1Var.f11249b;
        a2 a2Var = z1Var.f11253f;
        w2 w2VarB = b2Var.b(a2Var);
        if (a2Var.f10896h == 1) {
            o2 o2VarJ = p2.j(((x2) w2VarB.f11005b).i());
            o2VarJ.g(17);
            w2VarB.g((p2) o2VarJ.d());
        }
        z1Var.f11248a.a((x2) w2VarB.d(), 221);
    }

    @Override // u4.e
    public long d(int i10) {
        a1.h.d(i10 == 0);
        return 0L;
    }

    @Override // u4.e
    public int e() {
        return 1;
    }

    @Override // j7.h
    public void f(f fVar, int i10) {
        z1 z1Var = (z1) this.f4584a;
        z1Var.d((j7.c) fVar);
        g.f(z1Var.f11253f);
        z1Var.f11248a.a(z1Var.f11249b.a(z1Var.f11253f, i10), 225);
        z1.b(z1Var);
        z1Var.f11251d.removeCallbacks(z1Var.f11250c);
    }

    @Override // j7.h
    public /* synthetic */ void g(f fVar, int i10) {
        z1.a((z1) this.f4584a, (j7.c) fVar, i10);
    }

    @Override // j7.h
    public void h(f fVar, String str) {
        z1 z1Var = (z1) this.f4584a;
        z1Var.d((j7.c) fVar);
        a2 a2Var = z1Var.f11253f;
        a2Var.f10893e = str;
        z1Var.f11248a.a((x2) z1Var.f11249b.b(a2Var).d(), 222);
        z1.b(z1Var);
        z1Var.f();
    }

    @Override // j7.h
    public /* synthetic */ void i(f fVar, int i10) {
        z1.a((z1) this.f4584a, (j7.c) fVar, i10);
    }

    @Override // j7.h
    public void j(f fVar, boolean z10) {
        z1 z1Var = (z1) this.f4584a;
        z1Var.d((j7.c) fVar);
        g.f(z1Var.f11253f);
        w2 w2VarB = z1Var.f11249b.b(z1Var.f11253f);
        o2 o2VarJ = p2.j(((x2) w2VarB.f11005b).i());
        if (o2VarJ.f11006c) {
            o2VarJ.f();
            o2VarJ.f11006c = false;
        }
        p2.p((p2) o2VarJ.f11005b, z10);
        if (w2VarB.f11006c) {
            w2VarB.f();
            w2VarB.f11006c = false;
        }
        x2.p((x2) w2VarB.f11005b, (p2) o2VarJ.d());
        z1Var.f11248a.a((x2) w2VarB.d(), 227);
        z1.b(z1Var);
        z1Var.f();
    }

    @Override // j7.h
    public /* bridge */ /* synthetic */ void k(f fVar) {
    }

    public int l(View view, View view2, r rVar, boolean z10, boolean z11) {
        int width;
        int height;
        Rect rect = (Rect) this.f4584a;
        int paddingLeft = 0;
        if (!z10) {
            if (view2 == view) {
                width = view.isLaidOut() ? view.getWidth() : view.getMeasuredWidth();
            } else {
                width = view2.getWidth();
            }
            if (z11) {
                if (rVar.a()) {
                    paddingLeft = (int) ((1.0f - rVar.f()) * width);
                }
                if (rVar.c()) {
                    if (rVar.f() == 0.0f) {
                        paddingLeft -= view2.getPaddingRight();
                    } else if (rVar.f() == 1.0f) {
                        paddingLeft += view2.getPaddingLeft();
                    }
                }
                int offset = paddingLeft - rVar.getOffset();
                if (view == view2) {
                    return offset;
                }
                rect.right = offset;
                ((ViewGroup) view).offsetDescendantRectToMyCoords(view2, rect);
                return rect.right;
            }
            if (rVar.a()) {
                paddingLeft = (int) (rVar.f() * width);
            }
            if (rVar.c()) {
                if (rVar.f() == 0.0f) {
                    paddingLeft += view2.getPaddingLeft();
                } else if (rVar.f() == 1.0f) {
                    paddingLeft -= view2.getPaddingRight();
                }
            }
            int offset2 = rVar.getOffset() + paddingLeft;
            if (view == view2) {
                return offset2;
            }
            rect.left = offset2;
            ((ViewGroup) view).offsetDescendantRectToMyCoords(view2, rect);
            return rect.left;
        }
        if (view2 == view) {
            height = view.isLaidOut() ? view.getHeight() : view.getMeasuredHeight();
        } else {
            height = view2.getHeight();
        }
        if (rVar.e() && view2.getBaseline() != -1) {
            paddingLeft = view2.getBaseline();
        }
        if (z11) {
            if (rVar.a()) {
                paddingLeft = (int) ((1.0f - rVar.f()) * height);
            }
            if (rVar.c()) {
                if (rVar.f() == 0.0f) {
                    paddingLeft -= view2.getPaddingBottom();
                } else if (rVar.f() == 1.0f) {
                    paddingLeft += view2.getPaddingTop();
                }
            }
            int offset3 = paddingLeft - rVar.getOffset();
            if (view == view2) {
                return offset3;
            }
            rect.bottom = offset3;
            ((ViewGroup) view).offsetDescendantRectToMyCoords(view2, rect);
            return rect.bottom;
        }
        if (rVar.a()) {
            paddingLeft = (int) (rVar.f() * height);
        }
        if (rVar.c()) {
            if (rVar.f() == 0.0f) {
                paddingLeft += view2.getPaddingTop();
            } else if (rVar.f() == 1.0f) {
                paddingLeft -= view2.getPaddingBottom();
            }
        }
        int offset4 = rVar.getOffset() + paddingLeft;
        if (view == view2) {
            return offset4;
        }
        rect.top = offset4;
        ((ViewGroup) view).offsetDescendantRectToMyCoords(view2, rect);
        return rect.top;
    }

    @Override // j7.h
    public /* synthetic */ void m(f fVar, int i10) {
        z1.a((z1) this.f4584a, (j7.c) fVar, i10);
    }

    public m n(int i10, long j, boolean z10) {
        m mVar = (m) ((SparseArray) this.f4584a).get(i10);
        if (z10 && mVar == null) {
            mVar = new m(j);
            ((SparseArray) this.f4584a).put(i10, mVar);
        }
        if (z10) {
            return mVar;
        }
        if (mVar == null || mVar.f28758c == Long.MIN_VALUE) {
            return null;
        }
        return mVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x002d  */
    @Override // j7.h
    public void o(f fVar, String str) {
        z1 z1Var = (z1) this.f4584a;
        SharedPreferences sharedPreferences = z1Var.f11252e;
        o7.b bVar = z1.f11247g;
        if (z1Var.h(str)) {
            bVar.a("Use the existing ApplicationAnalyticsSession if it is available and valid.", new Object[0]);
            g.f(z1Var.f11253f);
        } else {
            a2 a2Var = new a2();
            if (sharedPreferences.contains("application_id")) {
                a2Var.f10889a = sharedPreferences.getString("application_id", "");
                if (sharedPreferences.contains("receiver_metrics_id")) {
                    a2Var.f10890b = sharedPreferences.getString("receiver_metrics_id", "");
                    if (sharedPreferences.contains("analytics_session_id")) {
                        a2Var.f10891c = sharedPreferences.getLong("analytics_session_id", 0L);
                        if (sharedPreferences.contains("event_sequence_number")) {
                            a2Var.f10892d = sharedPreferences.getInt("event_sequence_number", 0);
                            if (sharedPreferences.contains("receiver_session_id")) {
                                a2Var.f10893e = sharedPreferences.getString("receiver_session_id", "");
                                a2Var.f10894f = sharedPreferences.getInt("device_capabilities", 0);
                                a2Var.f10895g = sharedPreferences.getString("device_model_name", "");
                                a2Var.f10896h = sharedPreferences.getInt("analytics_session_start_type", 0);
                            } else {
                                a2Var = null;
                            }
                        } else {
                            a2Var = null;
                        }
                    } else {
                        a2Var = null;
                    }
                } else {
                    a2Var = null;
                }
            } else {
                a2Var = null;
            }
            z1Var.f11253f = a2Var;
            if (z1Var.h(str)) {
                bVar.a("Use the restored ApplicationAnalyticsSession if it is valid.", new Object[0]);
                g.f(z1Var.f11253f);
                a2.j = z1Var.f11253f.f10891c + 1;
            } else {
                bVar.a("The restored ApplicationAnalyticsSession is not valid, create a new one.", new Object[0]);
                a2 a2Var2 = new a2();
                a2.j++;
                z1Var.f11253f = a2Var2;
                a2Var2.f10889a = z1.c();
                z1Var.f11253f.f10893e = str;
            }
        }
        g.f(z1Var.f11253f);
        w2 w2VarB = z1Var.f11249b.b(z1Var.f11253f);
        o2 o2VarJ = p2.j(((x2) w2VarB.f11005b).i());
        o2VarJ.g(10);
        w2VarB.g((p2) o2VarJ.d());
        o2 o2VarJ2 = p2.j(((x2) w2VarB.f11005b).i());
        if (o2VarJ2.f11006c) {
            o2VarJ2.f();
            o2VarJ2.f11006c = false;
        }
        p2.p((p2) o2VarJ2.f11005b, true);
        if (w2VarB.f11006c) {
            w2VarB.f();
            w2VarB.f11006c = false;
        }
        x2.p((x2) w2VarB.f11005b, (p2) o2VarJ2.d());
        z1Var.f11248a.a((x2) w2VarB.d(), 226);
    }
}
