package androidx.appcompat.view.menu;

import android.R;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.ActionProvider;
import android.view.ContextMenu;
import android.view.KeyEvent;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class a implements n0.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public CharSequence f1524a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public CharSequence f1525b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Intent f1526c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public char f1527d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1528e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public char f1529f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f1530g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Drawable f1531h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Context f1532i;
    public CharSequence j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CharSequence f1533k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ColorStateList f1534l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public PorterDuff.Mode f1535m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f1536n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f1537o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f1538p;

    @Override // n0.b
    public final n0.b a(t0.b bVar) {
        throw new UnsupportedOperationException();
    }

    @Override // n0.b
    public final t0.b b() {
        return null;
    }

    public final void c() {
        Drawable drawable = this.f1531h;
        if (drawable != null) {
            if (this.f1536n || this.f1537o) {
                Drawable drawableG = m0.a.g(drawable);
                this.f1531h = drawableG;
                Drawable drawableMutate = drawableG.mutate();
                this.f1531h = drawableMutate;
                if (this.f1536n) {
                    drawableMutate.setTintList(this.f1534l);
                }
                if (this.f1537o) {
                    this.f1531h.setTintMode(this.f1535m);
                }
            }
        }
    }

    @Override // android.view.MenuItem
    public final boolean collapseActionView() {
        return false;
    }

    @Override // android.view.MenuItem
    public final boolean expandActionView() {
        return false;
    }

    @Override // android.view.MenuItem
    public final ActionProvider getActionProvider() {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final View getActionView() {
        return null;
    }

    @Override // n0.b, android.view.MenuItem
    public final int getAlphabeticModifiers() {
        return this.f1530g;
    }

    @Override // android.view.MenuItem
    public final char getAlphabeticShortcut() {
        return this.f1529f;
    }

    @Override // n0.b, android.view.MenuItem
    public final CharSequence getContentDescription() {
        return this.j;
    }

    @Override // android.view.MenuItem
    public final int getGroupId() {
        return 0;
    }

    @Override // android.view.MenuItem
    public final Drawable getIcon() {
        return this.f1531h;
    }

    @Override // n0.b, android.view.MenuItem
    public final ColorStateList getIconTintList() {
        return this.f1534l;
    }

    @Override // n0.b, android.view.MenuItem
    public final PorterDuff.Mode getIconTintMode() {
        return this.f1535m;
    }

    @Override // android.view.MenuItem
    public final Intent getIntent() {
        return this.f1526c;
    }

    @Override // android.view.MenuItem
    public final int getItemId() {
        return R.id.home;
    }

    @Override // android.view.MenuItem
    public final ContextMenu.ContextMenuInfo getMenuInfo() {
        return null;
    }

    @Override // n0.b, android.view.MenuItem
    public final int getNumericModifiers() {
        return this.f1528e;
    }

    @Override // android.view.MenuItem
    public final char getNumericShortcut() {
        return this.f1527d;
    }

    @Override // android.view.MenuItem
    public final int getOrder() {
        return 0;
    }

    @Override // android.view.MenuItem
    public final SubMenu getSubMenu() {
        return null;
    }

    @Override // android.view.MenuItem
    public final CharSequence getTitle() {
        return this.f1524a;
    }

    @Override // android.view.MenuItem
    public final CharSequence getTitleCondensed() {
        CharSequence charSequence = this.f1525b;
        return charSequence != null ? charSequence : this.f1524a;
    }

    @Override // n0.b, android.view.MenuItem
    public final CharSequence getTooltipText() {
        return this.f1533k;
    }

    @Override // android.view.MenuItem
    public final boolean hasSubMenu() {
        return false;
    }

    @Override // android.view.MenuItem
    public final boolean isActionViewExpanded() {
        return false;
    }

    @Override // android.view.MenuItem
    public final boolean isCheckable() {
        return (this.f1538p & 1) != 0;
    }

    @Override // android.view.MenuItem
    public final boolean isChecked() {
        return (this.f1538p & 2) != 0;
    }

    @Override // android.view.MenuItem
    public final boolean isEnabled() {
        return (this.f1538p & 16) != 0;
    }

    @Override // android.view.MenuItem
    public final boolean isVisible() {
        return (this.f1538p & 8) == 0;
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionProvider(ActionProvider actionProvider) {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionView(int i10) {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionView(View view) {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final MenuItem setAlphabeticShortcut(char c10) {
        this.f1529f = Character.toLowerCase(c10);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setAlphabeticShortcut(char c10, int i10) {
        this.f1529f = Character.toLowerCase(c10);
        this.f1530g = KeyEvent.normalizeMetaState(i10);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setCheckable(boolean z10) {
        this.f1538p = (z10 ? 1 : 0) | (this.f1538p & (-2));
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setChecked(boolean z10) {
        this.f1538p = (z10 ? 2 : 0) | (this.f1538p & (-3));
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setContentDescription(CharSequence charSequence) {
        this.j = charSequence;
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final n0.b setContentDescription(CharSequence charSequence) {
        this.j = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setEnabled(boolean z10) {
        this.f1538p = (z10 ? 16 : 0) | (this.f1538p & (-17));
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIcon(int i10) {
        this.f1531h = this.f1532i.getDrawable(i10);
        c();
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIcon(Drawable drawable) {
        this.f1531h = drawable;
        c();
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setIconTintList(ColorStateList colorStateList) {
        this.f1534l = colorStateList;
        this.f1536n = true;
        c();
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setIconTintMode(PorterDuff.Mode mode) {
        this.f1535m = mode;
        this.f1537o = true;
        c();
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIntent(Intent intent) {
        this.f1526c = intent;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setNumericShortcut(char c10) {
        this.f1527d = c10;
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setNumericShortcut(char c10, int i10) {
        this.f1527d = c10;
        this.f1528e = KeyEvent.normalizeMetaState(i10);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setOnActionExpandListener(MenuItem.OnActionExpandListener onActionExpandListener) {
        throw new UnsupportedOperationException();
    }

    @Override // android.view.MenuItem
    public final MenuItem setOnMenuItemClickListener(MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setShortcut(char c10, char c11) {
        this.f1527d = c10;
        this.f1529f = Character.toLowerCase(c11);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setShortcut(char c10, char c11, int i10, int i11) {
        this.f1527d = c10;
        this.f1528e = KeyEvent.normalizeMetaState(i10);
        this.f1529f = Character.toLowerCase(c11);
        this.f1530g = KeyEvent.normalizeMetaState(i11);
        return this;
    }

    @Override // android.view.MenuItem
    public final void setShowAsAction(int i10) {
    }

    @Override // android.view.MenuItem
    public final MenuItem setShowAsActionFlags(int i10) {
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitle(int i10) {
        this.f1524a = this.f1532i.getResources().getString(i10);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitle(CharSequence charSequence) {
        this.f1524a = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitleCondensed(CharSequence charSequence) {
        this.f1525b = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTooltipText(CharSequence charSequence) {
        this.f1533k = charSequence;
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final n0.b setTooltipText(CharSequence charSequence) {
        this.f1533k = charSequence;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setVisible(boolean z10) {
        this.f1538p = (this.f1538p & 8) | (z10 ? 0 : 8);
        return this;
    }
}
