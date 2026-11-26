package androidx.transition;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.view.ViewGroup;
import java.util.HashMap;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class x extends g {
    public static final String[] E = {"android:visibility:visibility", "android:visibility:parent"};
    public int D = 3;

    public static class a extends AnimatorListenerAdapter implements g.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final View f4179a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f4180b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ViewGroup f4181c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f4183e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f4184f = false;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f4182d = true;

        public a(int i10, View view) {
            this.f4179a = view;
            this.f4180b = i10;
            this.f4181c = (ViewGroup) view.getParent();
            h(true);
        }

        @Override // androidx.transition.g.f
        public final void a() {
            h(false);
            if (this.f4184f) {
                return;
            }
            r.b(this.f4179a, this.f4180b);
        }

        @Override // androidx.transition.g.f
        public final void b(g gVar) {
        }

        @Override // androidx.transition.g.f
        public final void c(g gVar) {
            gVar.z(this);
        }

        @Override // androidx.transition.g.f
        public final void d() {
            h(true);
            if (this.f4184f) {
                return;
            }
            r.b(this.f4179a, 0);
        }

        @Override // androidx.transition.g.f
        public final void e(g gVar) {
            throw null;
        }

        @Override // androidx.transition.g.f
        public final void f(g gVar) {
            gVar.z(this);
        }

        @Override // androidx.transition.g.f
        public final void g(g gVar) {
        }

        public final void h(boolean z10) {
            ViewGroup viewGroup;
            if (!this.f4182d || this.f4183e == z10 || (viewGroup = this.f4181c) == null) {
                return;
            }
            this.f4183e = z10;
            q.a(viewGroup, z10);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationCancel(Animator animator) {
            this.f4184f = true;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator) {
            if (!this.f4184f) {
                r.b(this.f4179a, this.f4180b);
                ViewGroup viewGroup = this.f4181c;
                if (viewGroup != null) {
                    viewGroup.invalidate();
                }
            }
            h(false);
        }

        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator, boolean z10) {
            if (z10) {
                return;
            }
            if (!this.f4184f) {
                r.b(this.f4179a, this.f4180b);
                ViewGroup viewGroup = this.f4181c;
                if (viewGroup != null) {
                    viewGroup.invalidate();
                }
            }
            h(false);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationRepeat(Animator animator) {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationStart(Animator animator) {
        }

        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationStart(Animator animator, boolean z10) {
            if (z10) {
                r.b(this.f4179a, 0);
                ViewGroup viewGroup = this.f4181c;
                if (viewGroup != null) {
                    viewGroup.invalidate();
                }
            }
        }
    }

    public class b extends AnimatorListenerAdapter implements g.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ViewGroup f4185a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final View f4186b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final View f4187c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f4188d = true;

        public b(ViewGroup viewGroup, View view, View view2) {
            this.f4185a = viewGroup;
            this.f4186b = view;
            this.f4187c = view2;
        }

        @Override // androidx.transition.g.f
        public final void a() {
        }

        @Override // androidx.transition.g.f
        public final void b(g gVar) {
        }

        @Override // androidx.transition.g.f
        public final void c(g gVar) {
            gVar.z(this);
        }

        @Override // androidx.transition.g.f
        public final void d() {
        }

        @Override // androidx.transition.g.f
        public final void e(g gVar) {
            throw null;
        }

        @Override // androidx.transition.g.f
        public final void f(g gVar) {
            gVar.z(this);
        }

        @Override // androidx.transition.g.f
        public final void g(g gVar) {
            if (this.f4188d) {
                h();
            }
        }

        public final void h() {
            this.f4187c.setTag(R.id.save_overlay_view, null);
            this.f4185a.getOverlay().remove(this.f4186b);
            this.f4188d = false;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator) {
            h();
        }

        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationEnd(Animator animator, boolean z10) {
            if (z10) {
                return;
            }
            h();
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorPauseListener
        public final void onAnimationPause(Animator animator) {
            this.f4185a.getOverlay().remove(this.f4186b);
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorPauseListener
        public final void onAnimationResume(Animator animator) {
            View view = this.f4186b;
            if (view.getParent() == null) {
                this.f4185a.getOverlay().add(view);
            } else {
                x.this.cancel();
            }
        }

        @Override // android.animation.Animator.AnimatorListener
        public final void onAnimationStart(Animator animator, boolean z10) {
            if (z10) {
                View view = this.f4187c;
                View view2 = this.f4186b;
                view.setTag(R.id.save_overlay_view, view2);
                this.f4185a.getOverlay().add(view2);
                this.f4188d = true;
            }
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f4190a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f4191b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f4192c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f4193d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public ViewGroup f4194e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public ViewGroup f4195f;
    }

    public static void L(o oVar) {
        View view = oVar.f4161b;
        int visibility = view.getVisibility();
        HashMap map = oVar.f4160a;
        map.put("android:visibility:visibility", Integer.valueOf(visibility));
        map.put("android:visibility:parent", view.getParent());
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        map.put("android:visibility:screenLocation", iArr);
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0052  */
    /* JADX WARN: Code duplicated, block: B:7:0x002f  */
    public static c M(o oVar, o oVar2) {
        c cVar = new c();
        cVar.f4190a = false;
        cVar.f4191b = false;
        if (oVar != null) {
            HashMap map = oVar.f4160a;
            if (map.containsKey("android:visibility:visibility")) {
                cVar.f4192c = ((Integer) map.get("android:visibility:visibility")).intValue();
                cVar.f4194e = (ViewGroup) map.get("android:visibility:parent");
            } else {
                cVar.f4192c = -1;
                cVar.f4194e = null;
            }
        } else {
            cVar.f4192c = -1;
            cVar.f4194e = null;
        }
        if (oVar2 != null) {
            HashMap map2 = oVar2.f4160a;
            if (map2.containsKey("android:visibility:visibility")) {
                cVar.f4193d = ((Integer) map2.get("android:visibility:visibility")).intValue();
                cVar.f4195f = (ViewGroup) map2.get("android:visibility:parent");
            } else {
                cVar.f4193d = -1;
                cVar.f4195f = null;
            }
        } else {
            cVar.f4193d = -1;
            cVar.f4195f = null;
        }
        if (oVar != null && oVar2 != null) {
            int i10 = cVar.f4192c;
            int i11 = cVar.f4193d;
            if (i10 != i11 || cVar.f4194e != cVar.f4195f) {
                if (i10 != i11) {
                    if (i10 == 0) {
                        cVar.f4191b = false;
                        cVar.f4190a = true;
                        return cVar;
                    }
                    if (i11 == 0) {
                        cVar.f4191b = true;
                        cVar.f4190a = true;
                        return cVar;
                    }
                } else {
                    if (cVar.f4195f == null) {
                        cVar.f4191b = false;
                        cVar.f4190a = true;
                        return cVar;
                    }
                    if (cVar.f4194e == null) {
                        cVar.f4191b = true;
                        cVar.f4190a = true;
                        return cVar;
                    }
                }
            }
        } else {
            if (oVar == null && cVar.f4193d == 0) {
                cVar.f4191b = true;
                cVar.f4190a = true;
                return cVar;
            }
            if (oVar2 == null && cVar.f4192c == 0) {
                cVar.f4191b = false;
                cVar.f4190a = true;
            }
        }
        return cVar;
    }

    @Override // androidx.transition.g
    public final void d(o oVar) {
        L(oVar);
    }

    /* JADX WARN: Code duplicated, block: B:45:0x0098  */
    /* JADX WARN: Code duplicated, block: B:78:0x01ea  */
    /* JADX WARN: Code duplicated, block: B:86:0x021d  */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0047, code lost:
    
        if (M(o(r3, false), s(r3, false)).f4190a != false) goto L9;
     */
    @Override // androidx.transition.g
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final android.animation.Animator k(android.view.ViewGroup r24, androidx.transition.o r25, androidx.transition.o r26) {
        /*
            Method dump skipped, instruction units count: 746
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.transition.x.k(android.view.ViewGroup, androidx.transition.o, androidx.transition.o):android.animation.Animator");
    }

    @Override // androidx.transition.g
    public final String[] r() {
        return E;
    }

    @Override // androidx.transition.g
    public final boolean u(o oVar, o oVar2) {
        if (oVar == null && oVar2 == null) {
            return false;
        }
        if (oVar != null && oVar2 != null && oVar2.f4160a.containsKey("android:visibility:visibility") != oVar.f4160a.containsKey("android:visibility:visibility")) {
            return false;
        }
        c cVarM = M(oVar, oVar2);
        if (cVarM.f4190a) {
            return cVarM.f4192c == 0 || cVarM.f4193d == 0;
        }
        return false;
    }
}
