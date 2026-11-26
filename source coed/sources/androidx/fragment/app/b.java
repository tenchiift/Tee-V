package androidx.fragment.app;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.content.Context;
import android.content.res.Resources;
import android.os.Build;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import androidx.appcompat.view.menu.r;
import com.applovin.impl.adview.q;
import com.applovin.impl.mediation.u;
import dc.p;
import dc.s;
import java.util.ArrayList;
import java.util.ListIterator;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class b extends h {

    public static final class a extends h.a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final C0023b f2786c;

        /* JADX INFO: renamed from: androidx.fragment.app.b$a$a, reason: collision with other inner class name */
        public static final class AnimationAnimationListenerC0022a implements Animation.AnimationListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ h.c f2787a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ ViewGroup f2788b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ View f2789c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ a f2790d;

            public AnimationAnimationListenerC0022a(h.c cVar, ViewGroup viewGroup, View view, a aVar) {
                this.f2787a = cVar;
                this.f2788b = viewGroup;
                this.f2789c = view;
                this.f2790d = aVar;
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationEnd(Animation animation) {
                ViewGroup viewGroup = this.f2788b;
                viewGroup.post(new u(viewGroup, this.f2789c, this.f2790d, 2));
                if (FragmentManager.L(2)) {
                    Log.v("FragmentManager", "Animation from operation " + this.f2787a + " has ended.");
                }
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public final void onAnimationStart(Animation animation) {
                if (FragmentManager.L(2)) {
                    Log.v("FragmentManager", "Animation from operation " + this.f2787a + " has reached onAnimationStart.");
                }
            }
        }

        public a(C0023b c0023b) {
            this.f2786c = c0023b;
        }

        @Override // androidx.fragment.app.h.a
        public final void a(ViewGroup viewGroup) {
            C0023b c0023b = this.f2786c;
            h.c cVar = c0023b.f2803a;
            View view = cVar.f2889c.G;
            view.clearAnimation();
            viewGroup.endViewTransition(view);
            c0023b.f2803a.c(this);
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Animation from operation " + cVar + " has been cancelled.");
            }
        }

        @Override // androidx.fragment.app.h.a
        public final void b(ViewGroup viewGroup) {
            C0023b c0023b = this.f2786c;
            boolean zA = c0023b.a();
            h.c cVar = c0023b.f2803a;
            if (zA) {
                cVar.c(this);
                return;
            }
            Context context = viewGroup.getContext();
            View view = cVar.f2889c.G;
            androidx.fragment.app.d.a aVarB = c0023b.b(context);
            if (aVarB == null) {
                throw new IllegalStateException("Required value was null.");
            }
            Animation animation = aVarB.f2841a;
            if (animation == null) {
                throw new IllegalStateException("Required value was null.");
            }
            if (cVar.f2887a != h.c.b.f2901a) {
                view.startAnimation(animation);
                cVar.c(this);
                return;
            }
            viewGroup.startViewTransition(view);
            androidx.fragment.app.d.b bVar = new androidx.fragment.app.d.b(animation, viewGroup, view);
            bVar.setAnimationListener(new AnimationAnimationListenerC0022a(cVar, viewGroup, view, this));
            view.startAnimation(bVar);
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Animation from operation " + cVar + " has started.");
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.b$b, reason: collision with other inner class name */
    public static final class C0023b extends f {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f2791b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f2792c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public androidx.fragment.app.d.a f2793d;

        public C0023b(h.c cVar, boolean z10) {
            super(cVar);
            this.f2791b = z10;
        }

        /* JADX WARN: Code duplicated, block: B:18:0x0026  */
        /* JADX WARN: Code duplicated, block: B:80:0x00f6 A[Catch: RuntimeException -> 0x00fc, TRY_LEAVE, TryCatch #2 {RuntimeException -> 0x00fc, blocks: (B:78:0x00f0, B:80:0x00f6), top: B:91:0x00f0 }] */
        public final androidx.fragment.app.d.a b(Context context) {
            int i10;
            androidx.fragment.app.d.a aVar;
            Animator animatorLoadAnimator;
            int iA;
            if (this.f2792c) {
                return this.f2793d;
            }
            h.c cVar = this.f2803a;
            androidx.fragment.app.c cVar2 = cVar.f2889c;
            boolean z10 = cVar.f2887a == h.c.b.f2902b;
            androidx.fragment.app.c.d dVar = cVar2.J;
            int i11 = dVar == null ? 0 : dVar.f2836f;
            if (this.f2791b) {
                if (z10) {
                    if (dVar == null) {
                        i10 = 0;
                    } else {
                        i10 = dVar.f2834d;
                    }
                } else if (dVar == null) {
                    i10 = 0;
                } else {
                    i10 = dVar.f2835e;
                }
            } else if (z10) {
                if (dVar == null) {
                    i10 = 0;
                } else {
                    i10 = dVar.f2832b;
                }
            } else if (dVar == null) {
                i10 = 0;
            } else {
                i10 = dVar.f2833c;
            }
            cVar2.N(0, 0, 0, 0);
            ViewGroup viewGroup = cVar2.F;
            androidx.fragment.app.d.a aVar2 = null;
            if (viewGroup != null && viewGroup.getTag(R.id.visible_removing_fragment_view_tag) != null) {
                cVar2.F.setTag(R.id.visible_removing_fragment_view_tag, null);
            }
            ViewGroup viewGroup2 = cVar2.F;
            if (viewGroup2 == null || viewGroup2.getLayoutTransition() == null) {
                if (i10 == 0 && i11 != 0) {
                    if (i11 == 4097) {
                        i10 = z10 ? R.animator.fragment_open_enter : R.animator.fragment_open_exit;
                    } else if (i11 != 8194) {
                        if (i11 == 8197) {
                            iA = z10 ? androidx.fragment.app.d.a(android.R.attr.activityCloseEnterAnimation, context) : androidx.fragment.app.d.a(android.R.attr.activityCloseExitAnimation, context);
                        } else if (i11 == 4099) {
                            i10 = z10 ? R.animator.fragment_fade_enter : R.animator.fragment_fade_exit;
                        } else if (i11 != 4100) {
                            i10 = -1;
                        } else {
                            iA = z10 ? androidx.fragment.app.d.a(android.R.attr.activityOpenEnterAnimation, context) : androidx.fragment.app.d.a(android.R.attr.activityOpenExitAnimation, context);
                        }
                        i10 = iA;
                    } else {
                        i10 = z10 ? R.animator.fragment_close_enter : R.animator.fragment_close_exit;
                    }
                }
                if (i10 != 0) {
                    boolean zEquals = "anim".equals(context.getResources().getResourceTypeName(i10));
                    if (zEquals) {
                        try {
                            Animation animationLoadAnimation = AnimationUtils.loadAnimation(context, i10);
                            if (animationLoadAnimation != null) {
                                aVar = new androidx.fragment.app.d.a(animationLoadAnimation);
                                aVar2 = aVar;
                            }
                        } catch (Resources.NotFoundException e10) {
                            throw e10;
                        } catch (RuntimeException unused) {
                            try {
                                animatorLoadAnimator = AnimatorInflater.loadAnimator(context, i10);
                                if (animatorLoadAnimator != null) {
                                    aVar = new androidx.fragment.app.d.a(animatorLoadAnimator);
                                    aVar2 = aVar;
                                }
                            } catch (RuntimeException e11) {
                                if (zEquals) {
                                    throw e11;
                                }
                                Animation animationLoadAnimation2 = AnimationUtils.loadAnimation(context, i10);
                                if (animationLoadAnimation2 != null) {
                                    aVar2 = new androidx.fragment.app.d.a(animationLoadAnimation2);
                                }
                            }
                        }
                    } else {
                        animatorLoadAnimator = AnimatorInflater.loadAnimator(context, i10);
                        if (animatorLoadAnimator != null) {
                            aVar = new androidx.fragment.app.d.a(animatorLoadAnimator);
                            aVar2 = aVar;
                        }
                    }
                }
            }
            this.f2793d = aVar2;
            this.f2792c = true;
            return aVar2;
        }
    }

    public static final class c extends h.a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final C0023b f2794c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public AnimatorSet f2795d;

        public static final class a extends AnimatorListenerAdapter {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ ViewGroup f2796a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ View f2797b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ boolean f2798c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ h.c f2799d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final /* synthetic */ c f2800e;

            public a(ViewGroup viewGroup, View view, boolean z10, h.c cVar, c cVar2) {
                this.f2796a = viewGroup;
                this.f2797b = view;
                this.f2798c = z10;
                this.f2799d = cVar;
                this.f2800e = cVar2;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public final void onAnimationEnd(Animator animator) {
                ViewGroup viewGroup = this.f2796a;
                View view = this.f2797b;
                viewGroup.endViewTransition(view);
                boolean z10 = this.f2798c;
                h.c cVar = this.f2799d;
                if (z10) {
                    cVar.f2887a.a(viewGroup, view);
                }
                c cVar2 = this.f2800e;
                cVar2.f2794c.f2803a.c(cVar2);
                if (FragmentManager.L(2)) {
                    Log.v("FragmentManager", "Animator from operation " + cVar + " has ended.");
                }
            }
        }

        public c(C0023b c0023b) {
            this.f2794c = c0023b;
        }

        @Override // androidx.fragment.app.h.a
        public final void a(ViewGroup viewGroup) {
            AnimatorSet animatorSet = this.f2795d;
            C0023b c0023b = this.f2794c;
            if (animatorSet == null) {
                c0023b.f2803a.c(this);
                return;
            }
            h.c cVar = c0023b.f2803a;
            if (!cVar.f2893g) {
                animatorSet.end();
            } else if (Build.VERSION.SDK_INT >= 26) {
                e.f2802a.a(animatorSet);
            }
            if (FragmentManager.L(2)) {
                StringBuilder sb2 = new StringBuilder("Animator from operation ");
                sb2.append(cVar);
                sb2.append(" has been canceled");
                sb2.append(cVar.f2893g ? " with seeking." : ".");
                sb2.append(' ');
                Log.v("FragmentManager", sb2.toString());
            }
        }

        @Override // androidx.fragment.app.h.a
        public final void b(ViewGroup viewGroup) {
            h.c cVar = this.f2794c.f2803a;
            AnimatorSet animatorSet = this.f2795d;
            if (animatorSet == null) {
                cVar.c(this);
                return;
            }
            animatorSet.start();
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Animator from operation " + cVar + " has started.");
            }
        }

        @Override // androidx.fragment.app.h.a
        public final void c(e.b bVar) {
            h.c cVar = this.f2794c.f2803a;
            AnimatorSet animatorSet = this.f2795d;
            if (animatorSet == null) {
                cVar.c(this);
                return;
            }
            if (Build.VERSION.SDK_INT < 34 || !cVar.f2889c.f2815m) {
                return;
            }
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Adding BackProgressCallbacks for Animators to operation " + cVar);
            }
            long jA = d.f2801a.a(animatorSet);
            long j = (long) (bVar.f21863c * jA);
            if (j == 0) {
                j = 1;
            }
            if (j == jA) {
                j = jA - 1;
            }
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Setting currentPlayTime to " + j + " for Animator " + animatorSet + " on operation " + cVar);
            }
            e.f2802a.b(animatorSet, j);
        }

        @Override // androidx.fragment.app.h.a
        public final void d(ViewGroup viewGroup) {
            c cVar;
            C0023b c0023b = this.f2794c;
            if (c0023b.a()) {
                return;
            }
            androidx.fragment.app.d.a aVarB = c0023b.b(viewGroup.getContext());
            this.f2795d = aVarB != null ? aVarB.f2842b : null;
            h.c cVar2 = c0023b.f2803a;
            androidx.fragment.app.c cVar3 = cVar2.f2889c;
            boolean z10 = cVar2.f2887a == h.c.b.f2903c;
            View view = cVar3.G;
            viewGroup.startViewTransition(view);
            AnimatorSet animatorSet = this.f2795d;
            if (animatorSet != null) {
                cVar = this;
                animatorSet.addListener(new a(viewGroup, view, z10, cVar2, cVar));
            } else {
                cVar = this;
            }
            AnimatorSet animatorSet2 = cVar.f2795d;
            if (animatorSet2 != null) {
                animatorSet2.setTarget(view);
            }
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final d f2801a = new d();

        public final long a(AnimatorSet animatorSet) {
            return animatorSet.getTotalDuration();
        }
    }

    public static final class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final e f2802a = new e();

        public final void a(AnimatorSet animatorSet) {
            animatorSet.reverse();
        }

        public final void b(AnimatorSet animatorSet, long j) {
            animatorSet.setCurrentPlayTime(j);
        }
    }

    public static class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final h.c f2803a;

        public f(h.c cVar) {
            this.f2803a = cVar;
        }

        public final boolean a() {
            h.c.b bVar;
            h.c cVar = this.f2803a;
            View view = cVar.f2889c.G;
            h.c.b bVar2 = h.c.b.f2902b;
            if (view != null) {
                float alpha = view.getAlpha();
                bVar = h.c.b.f2904d;
                if (alpha != 0.0f || view.getVisibility() != 0) {
                    int visibility = view.getVisibility();
                    if (visibility == 0) {
                        bVar = bVar2;
                    } else if (visibility != 4) {
                        if (visibility != 8) {
                            throw new IllegalArgumentException(r.f(visibility, "Unknown visibility "));
                        }
                        bVar = h.c.b.f2903c;
                    }
                }
            } else {
                bVar = null;
            }
            h.c.b bVar3 = cVar.f2887a;
            if (bVar != bVar3) {
                return (bVar == bVar2 || bVar3 == bVar2) ? false : true;
            }
            return true;
        }
    }

    public static final class g extends f {
    }

    /* JADX WARN: Code duplicated, block: B:30:0x007e  */
    /* JADX WARN: Code duplicated, block: B:9:0x0034  */
    @Override // androidx.fragment.app.h
    public final void b(ArrayList arrayList, boolean z10) {
        h.c.b bVar;
        h.c.b bVar2;
        h.c.b bVar3;
        Object obj;
        Object obj2;
        h.c.b bVar4;
        h.c.b bVar5;
        ArrayList arrayList2 = arrayList;
        int size = arrayList2.size();
        int i10 = 0;
        while (true) {
            bVar = h.c.b.f2903c;
            bVar2 = h.c.b.f2902b;
            bVar3 = h.c.b.f2904d;
            if (i10 >= size) {
                obj = null;
                break;
            }
            obj = arrayList2.get(i10);
            i10++;
            h.c cVar = (h.c) obj;
            View view = cVar.f2889c.G;
            if (view.getAlpha() == 0.0f && view.getVisibility() == 0) {
                bVar5 = bVar3;
            } else {
                int visibility = view.getVisibility();
                if (visibility == 0) {
                    bVar5 = bVar2;
                } else if (visibility == 4) {
                    bVar5 = bVar3;
                } else {
                    if (visibility != 8) {
                        throw new IllegalArgumentException(r.f(visibility, "Unknown visibility "));
                    }
                    bVar5 = bVar;
                }
            }
            if (bVar5 == bVar2 && cVar.f2887a != bVar2) {
                break;
            }
        }
        h.c cVar2 = (h.c) obj;
        ListIterator listIterator = arrayList2.listIterator(arrayList2.size());
        while (true) {
            if (!listIterator.hasPrevious()) {
                obj2 = null;
                break;
            }
            Object objPrevious = listIterator.previous();
            h.c cVar3 = (h.c) objPrevious;
            View view2 = cVar3.f2889c.G;
            if (view2.getAlpha() == 0.0f && view2.getVisibility() == 0) {
                bVar4 = bVar3;
            } else {
                int visibility2 = view2.getVisibility();
                if (visibility2 == 0) {
                    bVar4 = bVar2;
                } else if (visibility2 == 4) {
                    bVar4 = bVar3;
                } else {
                    if (visibility2 != 8) {
                        throw new IllegalArgumentException(r.f(visibility2, "Unknown visibility "));
                    }
                    bVar4 = bVar;
                }
            }
            if (bVar4 != bVar2 && cVar3.f2887a == bVar2) {
                obj2 = objPrevious;
                break;
            }
        }
        h.c cVar4 = (h.c) obj2;
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "Executing operations from " + cVar2 + " to " + cVar4);
        }
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = new ArrayList();
        androidx.fragment.app.c cVar5 = ((h.c) s.i0(arrayList2)).f2889c;
        int size2 = arrayList2.size();
        int i11 = 0;
        while (i11 < size2) {
            Object obj3 = arrayList2.get(i11);
            i11++;
            androidx.fragment.app.c.d dVar = ((h.c) obj3).f2889c.J;
            androidx.fragment.app.c.d dVar2 = cVar5.J;
            dVar.f2832b = dVar2.f2832b;
            dVar.f2833c = dVar2.f2833c;
            dVar.f2834d = dVar2.f2834d;
            dVar.f2835e = dVar2.f2835e;
        }
        int size3 = arrayList2.size();
        int i12 = 0;
        while (true) {
            boolean z11 = true;
            if (i12 >= size3) {
                break;
            }
            Object obj4 = arrayList2.get(i12);
            i12++;
            h.c cVar6 = (h.c) obj4;
            arrayList3.add(new C0023b(cVar6, z10));
            if (!z10 ? cVar6 != cVar4 : cVar6 != cVar2) {
                z11 = false;
            }
            g gVar = new g(cVar6);
            h.c.b bVar6 = cVar6.f2887a;
            androidx.fragment.app.c cVar7 = cVar6.f2889c;
            if (bVar6 == bVar2) {
                if (z10) {
                    androidx.fragment.app.c.d dVar3 = cVar7.J;
                } else {
                    cVar7.getClass();
                }
            } else if (z10) {
                androidx.fragment.app.c.d dVar4 = cVar7.J;
            } else {
                cVar7.getClass();
            }
            if (cVar6.f2887a == bVar2) {
                if (z10) {
                    androidx.fragment.app.c.d dVar5 = cVar7.J;
                } else {
                    androidx.fragment.app.c.d dVar6 = cVar7.J;
                }
            }
            if (z11) {
                if (z10) {
                    androidx.fragment.app.c.d dVar7 = cVar7.J;
                } else {
                    cVar7.getClass();
                }
            }
            arrayList4.add(gVar);
            cVar6.f2890d.add(new q(5, this, cVar6));
            arrayList2 = arrayList;
        }
        ArrayList arrayList5 = new ArrayList();
        int size4 = arrayList4.size();
        int i13 = 0;
        while (i13 < size4) {
            Object obj5 = arrayList4.get(i13);
            i13++;
            if (!((g) obj5).a()) {
                arrayList5.add(obj5);
            }
        }
        ArrayList arrayList6 = new ArrayList();
        int size5 = arrayList5.size();
        int i14 = 0;
        while (i14 < size5) {
            Object obj6 = arrayList5.get(i14);
            i14++;
            ((g) obj6).getClass();
        }
        int size6 = arrayList6.size();
        int i15 = 0;
        while (i15 < size6) {
            Object obj7 = arrayList6.get(i15);
            i15++;
            ((g) obj7).getClass();
        }
        ArrayList arrayList7 = new ArrayList();
        ArrayList arrayList8 = new ArrayList();
        int size7 = arrayList3.size();
        int i16 = 0;
        while (i16 < size7) {
            Object obj8 = arrayList3.get(i16);
            i16++;
            p.P(((C0023b) obj8).f2803a.f2896k, arrayList8);
        }
        boolean zIsEmpty = arrayList8.isEmpty();
        int size8 = arrayList3.size();
        boolean z12 = false;
        int i17 = 0;
        while (i17 < size8) {
            Object obj9 = arrayList3.get(i17);
            i17++;
            C0023b c0023b = (C0023b) obj9;
            Context context = this.f2879a.getContext();
            h.c cVar8 = c0023b.f2803a;
            androidx.fragment.app.d.a aVarB = c0023b.b(context);
            if (aVarB != null) {
                if (aVarB.f2842b == null) {
                    arrayList7.add(c0023b);
                } else {
                    androidx.fragment.app.c cVar9 = cVar8.f2889c;
                    if (cVar8.f2896k.isEmpty()) {
                        if (cVar8.f2887a == bVar) {
                            cVar8.f2895i = false;
                        }
                        cVar8.j.add(new c(c0023b));
                        z12 = true;
                    } else if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "Ignoring Animator set on " + cVar9 + " as this Fragment was involved in a Transition.");
                    }
                }
            }
        }
        int i18 = 0;
        int size9 = arrayList7.size();
        while (i18 < size9) {
            Object obj10 = arrayList7.get(i18);
            i18++;
            C0023b c0023b2 = (C0023b) obj10;
            h.c cVar10 = c0023b2.f2803a;
            androidx.fragment.app.c cVar11 = cVar10.f2889c;
            if (zIsEmpty) {
                if (!z12) {
                    cVar10.j.add(new a(c0023b2));
                } else if (FragmentManager.L(2)) {
                    Log.v("FragmentManager", "Ignoring Animation set on " + cVar11 + " as Animations cannot run alongside Animators.");
                }
            } else if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Ignoring Animation set on " + cVar11 + " as Animations cannot run alongside Transitions.");
            }
        }
    }
}
