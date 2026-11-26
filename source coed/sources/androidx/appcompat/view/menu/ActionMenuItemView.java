package androidx.appcompat.view.menu;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import androidx.appcompat.widget.ActionMenuPresenter;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.d0;
import androidx.appcompat.widget.w0;

/* JADX INFO: loaded from: classes.dex */
public class ActionMenuItemView extends AppCompatTextView implements n.a, View.OnClickListener, ActionMenuView.a {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public j f1486h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f1487i;
    public Drawable j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public h.b f1488k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public a f1489l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public b f1490m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f1491n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f1492o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f1493p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f1494q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f1495r;

    public class a extends d0 {
        public a() {
            super(ActionMenuItemView.this);
        }

        @Override // androidx.appcompat.widget.d0
        public final p b() {
            ActionMenuPresenter.a aVar;
            b bVar = ActionMenuItemView.this.f1490m;
            if (bVar == null || (aVar = ActionMenuPresenter.this.f1752t) == null) {
                return null;
            }
            return aVar.a();
        }

        @Override // androidx.appcompat.widget.d0
        public final boolean c() {
            p pVarB;
            ActionMenuItemView actionMenuItemView = ActionMenuItemView.this;
            h.b bVar = actionMenuItemView.f1488k;
            return bVar != null && bVar.b(actionMenuItemView.f1486h) && (pVarB = b()) != null && pVarB.a();
        }
    }

    public static abstract class b {
    }

    public ActionMenuItemView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        Resources resources = context.getResources();
        this.f1491n = g();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.a.f24159c, 0, 0);
        this.f1493p = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        typedArrayObtainStyledAttributes.recycle();
        this.f1495r = (int) ((resources.getDisplayMetrics().density * 32.0f) + 0.5f);
        setOnClickListener(this);
        this.f1494q = -1;
        setSaveEnabled(false);
    }

    @Override // androidx.appcompat.widget.ActionMenuView.a
    public final boolean a() {
        return !TextUtils.isEmpty(getText());
    }

    @Override // androidx.appcompat.widget.ActionMenuView.a
    public final boolean b() {
        return !TextUtils.isEmpty(getText()) && this.f1486h.getIcon() == null;
    }

    @Override // androidx.appcompat.view.menu.n.a
    public final void c(j jVar) {
        this.f1486h = jVar;
        setIcon(jVar.getIcon());
        setTitle(jVar.getTitleCondensed());
        setId(jVar.f1623a);
        setVisibility(jVar.isVisible() ? 0 : 8);
        setEnabled(jVar.isEnabled());
        if (jVar.hasSubMenu() && this.f1489l == null) {
            this.f1489l = new a();
        }
    }

    public final boolean g() {
        Configuration configuration = getContext().getResources().getConfiguration();
        int i10 = configuration.screenWidthDp;
        int i11 = configuration.screenHeightDp;
        if (i10 < 480) {
            return (i10 >= 640 && i11 >= 480) || configuration.orientation == 2;
        }
        return true;
    }

    @Override // android.widget.TextView, android.view.View
    public CharSequence getAccessibilityClassName() {
        return Button.class.getName();
    }

    @Override // androidx.appcompat.view.menu.n.a
    public j getItemData() {
        return this.f1486h;
    }

    public final void h() {
        boolean z10 = true;
        boolean z11 = !TextUtils.isEmpty(this.f1487i);
        if (this.j != null && ((this.f1486h.f1645y & 4) != 4 || (!this.f1491n && !this.f1492o))) {
            z10 = false;
        }
        boolean z12 = z11 & z10;
        setText(z12 ? this.f1487i : null);
        CharSequence charSequence = this.f1486h.f1638q;
        if (TextUtils.isEmpty(charSequence)) {
            setContentDescription(z12 ? null : this.f1486h.f1627e);
        } else {
            setContentDescription(charSequence);
        }
        CharSequence charSequence2 = this.f1486h.f1639r;
        if (TextUtils.isEmpty(charSequence2)) {
            w0.a(this, z12 ? null : this.f1486h.f1627e);
        } else {
            w0.a(this, charSequence2);
        }
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        h.b bVar = this.f1488k;
        if (bVar != null) {
            bVar.b(this.f1486h);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f1491n = g();
        h();
    }

    @Override // androidx.appcompat.widget.AppCompatTextView, android.widget.TextView, android.view.View
    public final void onMeasure(int i10, int i11) {
        int i12;
        boolean zIsEmpty = TextUtils.isEmpty(getText());
        if (!zIsEmpty && (i12 = this.f1494q) >= 0) {
            super.setPadding(i12, getPaddingTop(), getPaddingRight(), getPaddingBottom());
        }
        super.onMeasure(i10, i11);
        int mode = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        int measuredWidth = getMeasuredWidth();
        int i13 = this.f1493p;
        int iMin = mode == Integer.MIN_VALUE ? Math.min(size, i13) : i13;
        if (mode != 1073741824 && i13 > 0 && measuredWidth < iMin) {
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(iMin, 1073741824), i11);
        }
        if (!zIsEmpty || this.j == null) {
            return;
        }
        super.setPadding((getMeasuredWidth() - this.j.getBounds().width()) / 2, getPaddingTop(), getPaddingRight(), getPaddingBottom());
    }

    @Override // android.widget.TextView, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        super.onRestoreInstanceState(null);
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        a aVar;
        if (this.f1486h.hasSubMenu() && (aVar = this.f1489l) != null && aVar.onTouch(this, motionEvent)) {
            return true;
        }
        return super.onTouchEvent(motionEvent);
    }

    public void setCheckable(boolean z10) {
    }

    public void setChecked(boolean z10) {
    }

    public void setExpandedFormat(boolean z10) {
        if (this.f1492o != z10) {
            this.f1492o = z10;
            j jVar = this.f1486h;
            if (jVar != null) {
                h hVar = jVar.f1635n;
                hVar.f1607k = true;
                hVar.p(true);
            }
        }
    }

    public void setIcon(Drawable drawable) {
        this.j = drawable;
        if (drawable != null) {
            int intrinsicWidth = drawable.getIntrinsicWidth();
            int intrinsicHeight = drawable.getIntrinsicHeight();
            int i10 = this.f1495r;
            if (intrinsicWidth > i10) {
                intrinsicHeight = (int) (intrinsicHeight * (i10 / intrinsicWidth));
                intrinsicWidth = i10;
            }
            if (intrinsicHeight > i10) {
                intrinsicWidth = (int) (intrinsicWidth * (i10 / intrinsicHeight));
            } else {
                i10 = intrinsicHeight;
            }
            drawable.setBounds(0, 0, intrinsicWidth, i10);
        }
        setCompoundDrawables(drawable, null, null, null);
        h();
    }

    public void setItemInvoker(h.b bVar) {
        this.f1488k = bVar;
    }

    @Override // android.widget.TextView, android.view.View
    public final void setPadding(int i10, int i11, int i12, int i13) {
        this.f1494q = i10;
        super.setPadding(i10, i11, i12, i13);
    }

    public void setPopupCallback(b bVar) {
        this.f1490m = bVar;
    }

    public void setTitle(CharSequence charSequence) {
        this.f1487i = charSequence;
        h();
    }
}
