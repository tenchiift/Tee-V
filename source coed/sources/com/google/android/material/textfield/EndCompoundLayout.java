package com.google.android.material.textfield;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.text.Editable;
import android.text.TextUtils;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.q0;
import com.google.android.material.internal.CheckableImageButton;
import java.util.Iterator;
import java.util.LinkedHashSet;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
class EndCompoundLayout extends LinearLayout {

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final /* synthetic */ int f12090w = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TextInputLayout f12091a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final FrameLayout f12092b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CheckableImageButton f12093c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ColorStateList f12094d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public PorterDuff.Mode f12095e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View.OnLongClickListener f12096f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final CheckableImageButton f12097g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d f12098h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f12099i;
    public final LinkedHashSet<TextInputLayout.h> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ColorStateList f12100k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public PorterDuff.Mode f12101l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12102m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ImageView.ScaleType f12103n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View.OnLongClickListener f12104o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f12105p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final AppCompatTextView f12106q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f12107r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public EditText f12108s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final AccessibilityManager f12109t;
    public AccessibilityManager.TouchExplorationStateChangeListener u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final a f12110v;

    public class a extends d9.h {
        public a() {
        }

        @Override // android.text.TextWatcher
        public final void afterTextChanged(Editable editable) {
            EndCompoundLayout.this.b().a();
        }

        @Override // d9.h, android.text.TextWatcher
        public final void beforeTextChanged(CharSequence charSequence, int i10, int i11, int i12) {
            EndCompoundLayout.this.b().b();
        }
    }

    public class b implements TextInputLayout.g {
        public b() {
        }

        @Override // com.google.android.material.textfield.TextInputLayout.g
        public final void a(TextInputLayout textInputLayout) {
            EndCompoundLayout endCompoundLayout = EndCompoundLayout.this;
            a aVar = endCompoundLayout.f12110v;
            if (endCompoundLayout.f12108s == textInputLayout.getEditText()) {
                return;
            }
            EditText editText = endCompoundLayout.f12108s;
            if (editText != null) {
                editText.removeTextChangedListener(aVar);
                if (endCompoundLayout.f12108s.getOnFocusChangeListener() == endCompoundLayout.b().e()) {
                    endCompoundLayout.f12108s.setOnFocusChangeListener(null);
                }
            }
            EditText editText2 = textInputLayout.getEditText();
            endCompoundLayout.f12108s = editText2;
            if (editText2 != null) {
                editText2.addTextChangedListener(aVar);
            }
            endCompoundLayout.b().l(endCompoundLayout.f12108s);
            endCompoundLayout.j(endCompoundLayout.b());
        }
    }

    public class c implements View.OnAttachStateChangeListener {
        public c() {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewAttachedToWindow(View view) {
            int i10 = EndCompoundLayout.f12090w;
            EndCompoundLayout endCompoundLayout = EndCompoundLayout.this;
            AccessibilityManager accessibilityManager = endCompoundLayout.f12109t;
            if (endCompoundLayout.u == null || accessibilityManager == null || !endCompoundLayout.isAttachedToWindow()) {
                return;
            }
            accessibilityManager.addTouchExplorationStateChangeListener(endCompoundLayout.u);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewDetachedFromWindow(View view) {
            AccessibilityManager accessibilityManager;
            int i10 = EndCompoundLayout.f12090w;
            EndCompoundLayout endCompoundLayout = EndCompoundLayout.this;
            AccessibilityManager.TouchExplorationStateChangeListener touchExplorationStateChangeListener = endCompoundLayout.u;
            if (touchExplorationStateChangeListener == null || (accessibilityManager = endCompoundLayout.f12109t) == null) {
                return;
            }
            accessibilityManager.removeTouchExplorationStateChangeListener(touchExplorationStateChangeListener);
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final SparseArray<q> f12114a = new SparseArray<>();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final EndCompoundLayout f12115b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f12116c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f12117d;

        public d(EndCompoundLayout endCompoundLayout, q0 q0Var) {
            this.f12115b = endCompoundLayout;
            TypedArray typedArray = q0Var.f2114b;
            this.f12116c = typedArray.getResourceId(28, 0);
            this.f12117d = typedArray.getResourceId(53, 0);
        }
    }

    public EndCompoundLayout(TextInputLayout textInputLayout, q0 q0Var) {
        CharSequence text;
        super(textInputLayout.getContext());
        this.f12099i = 0;
        this.j = new LinkedHashSet<>();
        this.f12110v = new a();
        b bVar = new b();
        this.f12109t = (AccessibilityManager) getContext().getSystemService("accessibility");
        this.f12091a = textInputLayout;
        setVisibility(8);
        setOrientation(0);
        setLayoutParams(new FrameLayout.LayoutParams(-2, -1, 8388613));
        FrameLayout frameLayout = new FrameLayout(getContext());
        this.f12092b = frameLayout;
        frameLayout.setVisibility(8);
        frameLayout.setLayoutParams(new LinearLayout.LayoutParams(-2, -1));
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        CheckableImageButton checkableImageButtonA = a(this, layoutInflaterFrom, R.id.text_input_error_icon);
        this.f12093c = checkableImageButtonA;
        CheckableImageButton checkableImageButtonA2 = a(frameLayout, layoutInflaterFrom, R.id.text_input_end_icon);
        this.f12097g = checkableImageButtonA2;
        this.f12098h = new d(this, q0Var);
        AppCompatTextView appCompatTextView = new AppCompatTextView(getContext(), null);
        this.f12106q = appCompatTextView;
        TypedArray typedArray = q0Var.f2114b;
        if (typedArray.hasValue(38)) {
            this.f12094d = i9.c.b(getContext(), q0Var, 38);
        }
        if (typedArray.hasValue(39)) {
            this.f12095e = d9.m.b(typedArray.getInt(39, -1), null);
        }
        if (typedArray.hasValue(37)) {
            i(q0Var.b(37));
        }
        checkableImageButtonA.setContentDescription(getResources().getText(R.string.error_icon_content_description));
        checkableImageButtonA.setImportantForAccessibility(2);
        checkableImageButtonA.setClickable(false);
        checkableImageButtonA.setPressable(false);
        checkableImageButtonA.setCheckable(false);
        checkableImageButtonA.setFocusable(false);
        if (!typedArray.hasValue(54)) {
            if (typedArray.hasValue(32)) {
                this.f12100k = i9.c.b(getContext(), q0Var, 32);
            }
            if (typedArray.hasValue(33)) {
                this.f12101l = d9.m.b(typedArray.getInt(33, -1), null);
            }
        }
        if (typedArray.hasValue(30)) {
            g(typedArray.getInt(30, 0));
            if (typedArray.hasValue(27) && checkableImageButtonA2.getContentDescription() != (text = typedArray.getText(27))) {
                checkableImageButtonA2.setContentDescription(text);
            }
            checkableImageButtonA2.setCheckable(typedArray.getBoolean(26, true));
        } else if (typedArray.hasValue(54)) {
            if (typedArray.hasValue(55)) {
                this.f12100k = i9.c.b(getContext(), q0Var, 55);
            }
            if (typedArray.hasValue(56)) {
                this.f12101l = d9.m.b(typedArray.getInt(56, -1), null);
            }
            g(typedArray.getBoolean(54, false) ? 1 : 0);
            CharSequence text2 = typedArray.getText(52);
            if (checkableImageButtonA2.getContentDescription() != text2) {
                checkableImageButtonA2.setContentDescription(text2);
            }
        }
        int dimensionPixelSize = typedArray.getDimensionPixelSize(29, getResources().getDimensionPixelSize(R.dimen.mtrl_min_touch_target_size));
        if (dimensionPixelSize < 0) {
            throw new IllegalArgumentException("endIconSize cannot be less than 0");
        }
        if (dimensionPixelSize != this.f12102m) {
            this.f12102m = dimensionPixelSize;
            checkableImageButtonA2.setMinimumWidth(dimensionPixelSize);
            checkableImageButtonA2.setMinimumHeight(dimensionPixelSize);
            checkableImageButtonA.setMinimumWidth(dimensionPixelSize);
            checkableImageButtonA.setMinimumHeight(dimensionPixelSize);
        }
        if (typedArray.hasValue(31)) {
            ImageView.ScaleType scaleTypeB = r.b(typedArray.getInt(31, -1));
            this.f12103n = scaleTypeB;
            checkableImageButtonA2.setScaleType(scaleTypeB);
            checkableImageButtonA.setScaleType(scaleTypeB);
        }
        appCompatTextView.setVisibility(8);
        appCompatTextView.setId(R.id.textinput_suffix_text);
        appCompatTextView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2, 80.0f));
        appCompatTextView.setAccessibilityLiveRegion(1);
        w0.f.f(appCompatTextView, typedArray.getResourceId(73, 0));
        if (typedArray.hasValue(74)) {
            appCompatTextView.setTextColor(q0Var.a(74));
        }
        CharSequence text3 = typedArray.getText(72);
        this.f12105p = TextUtils.isEmpty(text3) ? null : text3;
        appCompatTextView.setText(text3);
        n();
        frameLayout.addView(checkableImageButtonA2);
        addView(appCompatTextView);
        addView(frameLayout);
        addView(checkableImageButtonA);
        textInputLayout.f12150f0.add(bVar);
        if (textInputLayout.f12147e != null) {
            bVar.a(textInputLayout);
        }
        addOnAttachStateChangeListener(new c());
    }

    public final CheckableImageButton a(ViewGroup viewGroup, LayoutInflater layoutInflater, int i10) {
        CheckableImageButton checkableImageButton = (CheckableImageButton) layoutInflater.inflate(R.layout.design_text_input_end_icon, viewGroup, false);
        checkableImageButton.setId(i10);
        if (Build.VERSION.SDK_INT < 23) {
            Context context = checkableImageButton.getContext();
            int iA = (int) d9.m.a(4, checkableImageButton.getContext());
            int[] iArr = j9.a.f25622a;
            checkableImageButton.setBackground(j9.a.C0256a.b(context, iA));
        }
        if (i9.c.f(getContext())) {
            ((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams()).setMarginStart(0);
        }
        return checkableImageButton;
    }

    public final q b() {
        q hVar;
        int i10 = this.f12099i;
        d dVar = this.f12098h;
        SparseArray<q> sparseArray = dVar.f12114a;
        q qVar = sparseArray.get(i10);
        if (qVar != null) {
            return qVar;
        }
        EndCompoundLayout endCompoundLayout = dVar.f12115b;
        if (i10 == -1) {
            hVar = new h(endCompoundLayout);
        } else if (i10 == 0) {
            hVar = new v(endCompoundLayout);
        } else if (i10 == 1) {
            hVar = new w(endCompoundLayout, dVar.f12117d);
        } else if (i10 == 2) {
            hVar = new g(endCompoundLayout);
        } else {
            if (i10 != 3) {
                throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i10, "Invalid end icon mode: "));
            }
            hVar = new p(endCompoundLayout);
        }
        sparseArray.append(i10, hVar);
        return hVar;
    }

    public final int c() {
        int marginStart;
        if (d() || e()) {
            CheckableImageButton checkableImageButton = this.f12097g;
            marginStart = ((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams()).getMarginStart() + checkableImageButton.getMeasuredWidth();
        } else {
            marginStart = 0;
        }
        return this.f12106q.getPaddingEnd() + getPaddingEnd() + marginStart;
    }

    public final boolean d() {
        return this.f12092b.getVisibility() == 0 && this.f12097g.getVisibility() == 0;
    }

    public final boolean e() {
        return this.f12093c.getVisibility() == 0;
    }

    public final void f(boolean z10) {
        boolean z11;
        boolean zIsActivated;
        boolean z12;
        q qVarB = b();
        boolean zJ = qVarB.j();
        CheckableImageButton checkableImageButton = this.f12097g;
        boolean z13 = true;
        if (!zJ || (z12 = checkableImageButton.f11804d) == qVarB.k()) {
            z11 = false;
        } else {
            checkableImageButton.setChecked(!z12);
            z11 = true;
        }
        if (!(qVarB instanceof p) || (zIsActivated = checkableImageButton.isActivated()) == ((p) qVarB).f12225l) {
            z13 = z11;
        } else {
            checkableImageButton.setActivated(!zIsActivated);
        }
        if (z10 || z13) {
            r.c(this.f12091a, checkableImageButton, this.f12100k);
        }
    }

    public final void g(int i10) {
        if (this.f12099i == i10) {
            return;
        }
        q qVarB = b();
        AccessibilityManager.TouchExplorationStateChangeListener touchExplorationStateChangeListener = this.u;
        AccessibilityManager accessibilityManager = this.f12109t;
        if (touchExplorationStateChangeListener != null && accessibilityManager != null) {
            accessibilityManager.removeTouchExplorationStateChangeListener(touchExplorationStateChangeListener);
        }
        this.u = null;
        qVarB.r();
        this.f12099i = i10;
        Iterator<TextInputLayout.h> it = this.j.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        h(i10 != 0);
        q qVarB2 = b();
        int iD = this.f12098h.f12116c;
        if (iD == 0) {
            iD = qVarB2.d();
        }
        Drawable drawableD = iD != 0 ? cc.f.d(iD, getContext()) : null;
        CheckableImageButton checkableImageButton = this.f12097g;
        checkableImageButton.setImageDrawable(drawableD);
        TextInputLayout textInputLayout = this.f12091a;
        if (drawableD != null) {
            r.a(textInputLayout, checkableImageButton, this.f12100k, this.f12101l);
            r.c(textInputLayout, checkableImageButton, this.f12100k);
        }
        int iC = qVarB2.c();
        CharSequence text = iC != 0 ? getResources().getText(iC) : null;
        if (checkableImageButton.getContentDescription() != text) {
            checkableImageButton.setContentDescription(text);
        }
        checkableImageButton.setCheckable(qVarB2.j());
        if (!qVarB2.i(textInputLayout.getBoxBackgroundMode())) {
            throw new IllegalStateException("The current box background mode " + textInputLayout.getBoxBackgroundMode() + " is not supported by the end icon mode " + i10);
        }
        qVarB2.q();
        AccessibilityManager.TouchExplorationStateChangeListener touchExplorationStateChangeListenerH = qVarB2.h();
        this.u = touchExplorationStateChangeListenerH;
        if (touchExplorationStateChangeListenerH != null && accessibilityManager != null && isAttachedToWindow()) {
            accessibilityManager.addTouchExplorationStateChangeListener(this.u);
        }
        View.OnClickListener onClickListenerF = qVarB2.f();
        View.OnLongClickListener onLongClickListener = this.f12104o;
        checkableImageButton.setOnClickListener(onClickListenerF);
        r.d(checkableImageButton, onLongClickListener);
        EditText editText = this.f12108s;
        if (editText != null) {
            qVarB2.l(editText);
            j(qVarB2);
        }
        r.a(textInputLayout, checkableImageButton, this.f12100k, this.f12101l);
        f(true);
    }

    public final void h(boolean z10) {
        if (d() != z10) {
            this.f12097g.setVisibility(z10 ? 0 : 8);
            k();
            m();
            this.f12091a.s();
        }
    }

    public final void i(Drawable drawable) {
        CheckableImageButton checkableImageButton = this.f12093c;
        checkableImageButton.setImageDrawable(drawable);
        l();
        r.a(this.f12091a, checkableImageButton, this.f12094d, this.f12095e);
    }

    public final void j(q qVar) {
        if (this.f12108s == null) {
            return;
        }
        if (qVar.e() != null) {
            this.f12108s.setOnFocusChangeListener(qVar.e());
        }
        if (qVar.g() != null) {
            this.f12097g.setOnFocusChangeListener(qVar.g());
        }
    }

    public final void k() {
        this.f12092b.setVisibility((this.f12097g.getVisibility() != 0 || e()) ? 8 : 0);
        setVisibility((d() || e() || ((this.f12105p == null || this.f12107r) ? '\b' : (char) 0) == 0) ? 0 : 8);
    }

    public final void l() {
        CheckableImageButton checkableImageButton = this.f12093c;
        Drawable drawable = checkableImageButton.getDrawable();
        TextInputLayout textInputLayout = this.f12091a;
        checkableImageButton.setVisibility((drawable != null && textInputLayout.f12158k.f12251q && textInputLayout.o()) ? 0 : 8);
        k();
        m();
        if (this.f12099i != 0) {
            return;
        }
        textInputLayout.s();
    }

    public final void m() {
        TextInputLayout textInputLayout = this.f12091a;
        if (textInputLayout.f12147e == null) {
            return;
        }
        this.f12106q.setPaddingRelative(getContext().getResources().getDimensionPixelSize(R.dimen.material_input_text_to_prefix_suffix_padding), textInputLayout.f12147e.getPaddingTop(), (d() || e()) ? 0 : textInputLayout.f12147e.getPaddingEnd(), textInputLayout.f12147e.getPaddingBottom());
    }

    public final void n() {
        AppCompatTextView appCompatTextView = this.f12106q;
        int visibility = appCompatTextView.getVisibility();
        int i10 = (this.f12105p == null || this.f12107r) ? 8 : 0;
        if (visibility != i10) {
            b().o(i10 == 0);
        }
        k();
        appCompatTextView.setVisibility(i10);
        this.f12091a.s();
    }
}
