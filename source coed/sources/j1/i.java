package j1;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.FragmentActivity;
import androidx.fragment.app.FragmentContainerView;
import androidx.fragment.app.FragmentManager;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class i implements LayoutInflater.Factory2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final FragmentManager f25464a;

    public class a implements View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ androidx.fragment.app.f f25465a;

        public a(androidx.fragment.app.f fVar) {
            this.f25465a = fVar;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewAttachedToWindow(View view) {
            androidx.fragment.app.h bVar;
            androidx.fragment.app.f fVar = this.f25465a;
            androidx.fragment.app.c cVar = fVar.f2851c;
            fVar.k();
            ViewGroup viewGroup = (ViewGroup) cVar.G.getParent();
            v vVarJ = i.this.f25464a.J();
            Object tag = viewGroup.getTag(R.id.special_effects_controller_view_tag);
            if (tag instanceof androidx.fragment.app.h) {
                bVar = (androidx.fragment.app.h) tag;
            } else {
                ((FragmentManager.e) vVarJ).getClass();
                bVar = new androidx.fragment.app.b(viewGroup);
                viewGroup.setTag(R.id.special_effects_controller_view_tag, bVar);
            }
            bVar.h();
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewDetachedFromWindow(View view) {
        }
    }

    public i(FragmentManager fragmentManager) {
        this.f25464a = fragmentManager;
    }

    @Override // android.view.LayoutInflater.Factory2
    public final View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        boolean zIsAssignableFrom;
        androidx.fragment.app.f fVarG;
        boolean zEquals = FragmentContainerView.class.getName().equals(str);
        FragmentManager fragmentManager = this.f25464a;
        if (zEquals) {
            return new FragmentContainerView(context, attributeSet, fragmentManager);
        }
        if ("fragment".equals(str)) {
            String attributeValue = attributeSet.getAttributeValue(null, "class");
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i1.a.f24182a);
            if (attributeValue == null) {
                attributeValue = typedArrayObtainStyledAttributes.getString(0);
            }
            int resourceId = typedArrayObtainStyledAttributes.getResourceId(1, -1);
            String string = typedArrayObtainStyledAttributes.getString(2);
            typedArrayObtainStyledAttributes.recycle();
            if (attributeValue != null) {
                try {
                    zIsAssignableFrom = androidx.fragment.app.c.class.isAssignableFrom(androidx.fragment.app.e.b(context.getClassLoader(), attributeValue));
                } catch (ClassNotFoundException unused) {
                    zIsAssignableFrom = false;
                }
                if (zIsAssignableFrom) {
                    int id2 = view != null ? view.getId() : 0;
                    if (id2 == -1 && resourceId == -1 && string == null) {
                        throw new IllegalArgumentException(attributeSet.getPositionDescription() + ": Must specify unique android:id, android:tag, or have a parent with an id for " + attributeValue);
                    }
                    androidx.fragment.app.c cVarD = resourceId != -1 ? fragmentManager.D(resourceId) : null;
                    if (cVarD == null && string != null) {
                        cVarD = fragmentManager.E(string);
                    }
                    if (cVarD == null && id2 != -1) {
                        cVarD = fragmentManager.D(id2);
                    }
                    if (cVarD == null) {
                        androidx.fragment.app.e eVarI = fragmentManager.I();
                        context.getClassLoader();
                        cVarD = eVarI.a(attributeValue);
                        cVarD.f2816n = true;
                        cVarD.f2825x = resourceId != 0 ? resourceId : id2;
                        cVarD.f2826y = id2;
                        cVarD.f2827z = string;
                        cVarD.f2817o = true;
                        cVarD.f2822t = fragmentManager;
                        h<?> hVar = fragmentManager.f2741v;
                        cVarD.u = hVar;
                        FragmentActivity fragmentActivity = hVar.f25461b;
                        cVarD.E = true;
                        if ((hVar != null ? hVar.f25460a : null) != null) {
                            cVarD.E = true;
                        }
                        fVarG = fragmentManager.a(cVarD);
                        if (FragmentManager.L(2)) {
                            Log.v("FragmentManager", "Fragment " + cVarD + " has been inflated via the <fragment> tag: id=0x" + Integer.toHexString(resourceId));
                        }
                    } else {
                        if (cVarD.f2817o) {
                            throw new IllegalArgumentException(attributeSet.getPositionDescription() + ": Duplicate id 0x" + Integer.toHexString(resourceId) + ", tag " + string + ", or parent id 0x" + Integer.toHexString(id2) + " with another fragment for " + attributeValue);
                        }
                        cVarD.f2817o = true;
                        cVarD.f2822t = fragmentManager;
                        h<?> hVar2 = fragmentManager.f2741v;
                        cVarD.u = hVar2;
                        FragmentActivity fragmentActivity2 = hVar2.f25461b;
                        cVarD.E = true;
                        if ((hVar2 != null ? hVar2.f25460a : null) != null) {
                            cVarD.E = true;
                        }
                        fVarG = fragmentManager.g(cVarD);
                        if (FragmentManager.L(2)) {
                            Log.v("FragmentManager", "Retained Fragment " + cVarD + " has been re-attached via the <fragment> tag: id=0x" + Integer.toHexString(resourceId));
                        }
                    }
                    ViewGroup viewGroup = (ViewGroup) view;
                    k1.b.a aVar = k1.b.f26141a;
                    k1.b.b(new k1.c(cVarD, "Attempting to use <fragment> tag to add fragment " + cVarD + " to container " + viewGroup));
                    k1.b.a(cVarD).getClass();
                    cVarD.F = viewGroup;
                    fVarG.k();
                    fVarG.j();
                    View view2 = cVarD.G;
                    if (view2 == null) {
                        throw new IllegalStateException(a0.a.b("Fragment ", attributeValue, " did not create a view."));
                    }
                    if (resourceId != 0) {
                        view2.setId(resourceId);
                    }
                    if (cVarD.G.getTag() == null) {
                        cVarD.G.setTag(string);
                    }
                    cVarD.G.addOnAttachStateChangeListener(new a(fVarG));
                    return cVarD.G;
                }
            }
        }
        return null;
    }

    @Override // android.view.LayoutInflater.Factory
    public final View onCreateView(String str, Context context, AttributeSet attributeSet) {
        return onCreateView(null, str, context, attributeSet);
    }
}
