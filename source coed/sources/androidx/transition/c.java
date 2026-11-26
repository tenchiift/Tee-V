package androidx.transition;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.graphics.PointF;
import android.graphics.Rect;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class c extends androidx.transition.g {
    public static final String[] D = {"android:changeBounds:bounds", "android:changeBounds:clip", "android:changeBounds:parent", "android:changeBounds:windowX", "android:changeBounds:windowY"};
    public static final a E = new a(PointF.class, "topLeft");
    public static final b F = new b(PointF.class, "bottomRight");
    public static final C0039c G = new C0039c(PointF.class, "bottomRight");
    public static final d H = new d(PointF.class, "topLeft");
    public static final e I = new e(PointF.class, "position");

    public class a extends Property<h, PointF> {
        @Override // android.util.Property
        public final /* bridge */ /* synthetic */ PointF get(h hVar) {
            return null;
        }

        @Override // android.util.Property
        public final void set(h hVar, PointF pointF) {
            h hVar2 = hVar;
            PointF pointF2 = pointF;
            hVar2.getClass();
            hVar2.f4104a = Math.round(pointF2.x);
            int iRound = Math.round(pointF2.y);
            hVar2.f4105b = iRound;
            int i10 = hVar2.f4109f + 1;
            hVar2.f4109f = i10;
            if (i10 == hVar2.f4110g) {
                r.a(hVar2.f4108e, hVar2.f4104a, iRound, hVar2.f4106c, hVar2.f4107d);
                hVar2.f4109f = 0;
                hVar2.f4110g = 0;
            }
        }
    }

    public class b extends Property<h, PointF> {
        @Override // android.util.Property
        public final /* bridge */ /* synthetic */ PointF get(h hVar) {
            return null;
        }

        @Override // android.util.Property
        public final void set(h hVar, PointF pointF) {
            h hVar2 = hVar;
            PointF pointF2 = pointF;
            hVar2.getClass();
            hVar2.f4106c = Math.round(pointF2.x);
            int iRound = Math.round(pointF2.y);
            hVar2.f4107d = iRound;
            int i10 = hVar2.f4110g + 1;
            hVar2.f4110g = i10;
            if (hVar2.f4109f == i10) {
                r.a(hVar2.f4108e, hVar2.f4104a, hVar2.f4105b, hVar2.f4106c, iRound);
                hVar2.f4109f = 0;
                hVar2.f4110g = 0;
            }
        }
    }

    /* JADX INFO: renamed from: androidx.transition.c$c, reason: collision with other inner class name */
    public class C0039c extends Property<View, PointF> {
        @Override // android.util.Property
        public final /* bridge */ /* synthetic */ PointF get(View view) {
            return null;
        }

        @Override // android.util.Property
        public final void set(View view, PointF pointF) {
            View view2 = view;
            PointF pointF2 = pointF;
            r.a(view2, view2.getLeft(), view2.getTop(), Math.round(pointF2.x), Math.round(pointF2.y));
        }
    }

    public class d extends Property<View, PointF> {
        @Override // android.util.Property
        public final /* bridge */ /* synthetic */ PointF get(View view) {
            return null;
        }

        @Override // android.util.Property
        public final void set(View view, PointF pointF) {
            View view2 = view;
            PointF pointF2 = pointF;
            r.a(view2, Math.round(pointF2.x), Math.round(pointF2.y), view2.getRight(), view2.getBottom());
        }
    }

    public class e extends Property<View, PointF> {
        @Override // android.util.Property
        public final /* bridge */ /* synthetic */ PointF get(View view) {
            return null;
        }

        @Override // android.util.Property
        public final void set(View view, PointF pointF) {
            View view2 = view;
            PointF pointF2 = pointF;
            int iRound = Math.round(pointF2.x);
            int iRound2 = Math.round(pointF2.y);
            r.a(view2, iRound, iRound2, view2.getWidth() + iRound, view2.getHeight() + iRound2);
        }
    }

    public class f extends AnimatorListenerAdapter {
        private final h mViewBounds;

        public f(h hVar) {
            this.mViewBounds = hVar;
        }
    }

    public static class g extends k {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f4102a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ViewGroup f4103b;

        public g(ViewGroup viewGroup) {
            this.f4103b = viewGroup;
        }

        @Override // androidx.transition.k, androidx.transition.g.f
        public final void a() {
            q.a(this.f4103b, false);
        }

        @Override // androidx.transition.k, androidx.transition.g.f
        public final void d() {
            q.a(this.f4103b, true);
        }

        @Override // androidx.transition.k, androidx.transition.g.f
        public final void f(androidx.transition.g gVar) {
            if (!this.f4102a) {
                q.a(this.f4103b, false);
            }
            gVar.z(this);
        }

        @Override // androidx.transition.k, androidx.transition.g.f
        public final void g(androidx.transition.g gVar) {
            q.a(this.f4103b, false);
            this.f4102a = true;
        }
    }

    public static class h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f4104a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f4105b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f4106c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f4107d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final View f4108e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f4109f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f4110g;

        public h(View view) {
            this.f4108e = view;
        }
    }

    public static void L(o oVar) {
        View view = oVar.f4161b;
        HashMap map = oVar.f4160a;
        if (!view.isLaidOut() && view.getWidth() == 0 && view.getHeight() == 0) {
            return;
        }
        map.put("android:changeBounds:bounds", new Rect(view.getLeft(), view.getTop(), view.getRight(), view.getBottom()));
        map.put("android:changeBounds:parent", view.getParent());
    }

    @Override // androidx.transition.g
    public final void d(o oVar) {
        L(oVar);
    }

    @Override // androidx.transition.g
    public final void g(o oVar) {
        L(oVar);
    }

    @Override // androidx.transition.g
    public final Animator k(ViewGroup viewGroup, o oVar, o oVar2) {
        int i10;
        c cVar;
        Animator animatorA;
        if (oVar != null) {
            HashMap map = oVar.f4160a;
            if (oVar2 != null) {
                HashMap map2 = oVar2.f4160a;
                ViewGroup viewGroup2 = (ViewGroup) map.get("android:changeBounds:parent");
                ViewGroup viewGroup3 = (ViewGroup) map2.get("android:changeBounds:parent");
                if (viewGroup2 != null && viewGroup3 != null) {
                    View view = oVar2.f4161b;
                    Rect rect = (Rect) map.get("android:changeBounds:bounds");
                    Rect rect2 = (Rect) map2.get("android:changeBounds:bounds");
                    int i11 = rect.left;
                    int i12 = rect2.left;
                    int i13 = rect.top;
                    int i14 = rect2.top;
                    int i15 = rect.right;
                    int i16 = rect2.right;
                    int i17 = rect.bottom;
                    int i18 = rect2.bottom;
                    int i19 = i15 - i11;
                    int i20 = i17 - i13;
                    int i21 = i16 - i12;
                    int i22 = i18 - i14;
                    Rect rect3 = (Rect) map.get("android:changeBounds:clip");
                    Rect rect4 = (Rect) map2.get("android:changeBounds:clip");
                    if ((i19 == 0 || i20 == 0) && (i21 == 0 || i22 == 0)) {
                        i10 = 0;
                    } else {
                        i10 = (i11 == i12 && i13 == i14) ? 0 : 1;
                        if (i15 != i16 || i17 != i18) {
                            i10++;
                        }
                    }
                    if ((rect3 != null && !rect3.equals(rect4)) || (rect3 == null && rect4 != null)) {
                        i10++;
                    }
                    int i23 = i10;
                    if (i23 > 0) {
                        r.a(view, i11, i13, i15, i17);
                        if (i23 != 2) {
                            cVar = this;
                            animatorA = (i11 == i12 && i13 == i14) ? androidx.transition.e.a(view, G, cVar.f4134w.k(i15, i17, i16, i18)) : androidx.transition.e.a(view, H, cVar.f4134w.k(i11, i13, i12, i14));
                        } else if (i19 == i21 && i20 == i22) {
                            cVar = this;
                            animatorA = androidx.transition.e.a(view, I, cVar.f4134w.k(i11, i13, i12, i14));
                        } else {
                            cVar = this;
                            h hVar = new h(view);
                            ObjectAnimator objectAnimatorA = androidx.transition.e.a(hVar, E, cVar.f4134w.k(i11, i13, i12, i14));
                            ObjectAnimator objectAnimatorA2 = androidx.transition.e.a(hVar, F, cVar.f4134w.k(i15, i17, i16, i18));
                            AnimatorSet animatorSet = new AnimatorSet();
                            animatorSet.playTogether(objectAnimatorA, objectAnimatorA2);
                            animatorSet.addListener(new f(hVar));
                            animatorA = animatorSet;
                        }
                        if (view.getParent() instanceof ViewGroup) {
                            ViewGroup viewGroup4 = (ViewGroup) view.getParent();
                            q.a(viewGroup4, true);
                            cVar.p().a(new g(viewGroup4));
                        }
                        return animatorA;
                    }
                }
            }
        }
        return null;
    }

    @Override // androidx.transition.g
    public final String[] r() {
        return D;
    }
}
