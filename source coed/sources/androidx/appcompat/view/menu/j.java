package androidx.appcompat.view.menu;

import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.view.ActionProvider;
import android.view.ContextMenu;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;
import android.view.ViewDebug;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class j implements n0.b {
    public t0.b A;
    public MenuItem.OnActionExpandListener B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f1623a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f1624b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f1625c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f1626d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public CharSequence f1627e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public CharSequence f1628f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Intent f1629g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public char f1630h;
    public char j;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Drawable f1633l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final h f1635n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public s f1636o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public MenuItem.OnMenuItemClickListener f1637p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence f1638q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public CharSequence f1639r;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f1645y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public View f1646z;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1631i = 4096;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1632k = 4096;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f1634m = 0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public ColorStateList f1640s = null;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public PorterDuff.Mode f1641t = null;
    public boolean u = false;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f1642v = false;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f1643w = false;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f1644x = 16;
    public boolean C = false;

    public class a {
        public a() {
        }
    }

    public j(h hVar, int i10, int i11, int i12, int i13, CharSequence charSequence, int i14) {
        this.f1635n = hVar;
        this.f1623a = i11;
        this.f1624b = i10;
        this.f1625c = i12;
        this.f1626d = i13;
        this.f1627e = charSequence;
        this.f1645y = i14;
    }

    public static void c(int i10, int i11, String str, StringBuilder sb2) {
        if ((i10 & i11) == i11) {
            sb2.append(str);
        }
    }

    @Override // n0.b
    public final n0.b a(t0.b bVar) {
        t0.b bVar2 = this.A;
        if (bVar2 != null) {
            bVar2.f33869b = null;
        }
        this.f1646z = null;
        this.A = bVar;
        this.f1635n.p(true);
        t0.b bVar3 = this.A;
        if (bVar3 != null) {
            bVar3.h(new a());
        }
        return this;
    }

    @Override // n0.b
    public final t0.b b() {
        return this.A;
    }

    @Override // android.view.MenuItem
    public final boolean collapseActionView() {
        if ((this.f1645y & 8) == 0) {
            return false;
        }
        if (this.f1646z == null) {
            return true;
        }
        MenuItem.OnActionExpandListener onActionExpandListener = this.B;
        if (onActionExpandListener == null || onActionExpandListener.onMenuItemActionCollapse(this)) {
            return this.f1635n.d(this);
        }
        return false;
    }

    public final Drawable d(Drawable drawable) {
        if (drawable != null && this.f1643w && (this.u || this.f1642v)) {
            drawable = m0.a.g(drawable).mutate();
            if (this.u) {
                drawable.setTintList(this.f1640s);
            }
            if (this.f1642v) {
                drawable.setTintMode(this.f1641t);
            }
            this.f1643w = false;
        }
        return drawable;
    }

    public final boolean e() {
        t0.b bVar;
        if ((this.f1645y & 8) == 0) {
            return false;
        }
        if (this.f1646z == null && (bVar = this.A) != null) {
            this.f1646z = bVar.d(this);
        }
        return this.f1646z != null;
    }

    @Override // android.view.MenuItem
    public final boolean expandActionView() {
        if (!e()) {
            return false;
        }
        MenuItem.OnActionExpandListener onActionExpandListener = this.B;
        if (onActionExpandListener == null || onActionExpandListener.onMenuItemActionExpand(this)) {
            return this.f1635n.f(this);
        }
        return false;
    }

    public final void f(boolean z10) {
        if (z10) {
            this.f1644x |= 32;
        } else {
            this.f1644x &= -33;
        }
    }

    @Override // android.view.MenuItem
    public final ActionProvider getActionProvider() {
        throw new UnsupportedOperationException("This is not supported, use MenuItemCompat.getActionProvider()");
    }

    @Override // android.view.MenuItem
    public final View getActionView() {
        View view = this.f1646z;
        if (view != null) {
            return view;
        }
        t0.b bVar = this.A;
        if (bVar == null) {
            return null;
        }
        View viewD = bVar.d(this);
        this.f1646z = viewD;
        return viewD;
    }

    @Override // n0.b, android.view.MenuItem
    public final int getAlphabeticModifiers() {
        return this.f1632k;
    }

    @Override // android.view.MenuItem
    public final char getAlphabeticShortcut() {
        return this.j;
    }

    @Override // n0.b, android.view.MenuItem
    public final CharSequence getContentDescription() {
        return this.f1638q;
    }

    @Override // android.view.MenuItem
    public final int getGroupId() {
        return this.f1624b;
    }

    @Override // android.view.MenuItem
    public final Drawable getIcon() {
        Drawable drawable = this.f1633l;
        if (drawable != null) {
            return d(drawable);
        }
        int i10 = this.f1634m;
        if (i10 == 0) {
            return null;
        }
        Drawable drawableD = cc.f.d(i10, this.f1635n.f1598a);
        this.f1634m = 0;
        this.f1633l = drawableD;
        return d(drawableD);
    }

    @Override // n0.b, android.view.MenuItem
    public final ColorStateList getIconTintList() {
        return this.f1640s;
    }

    @Override // n0.b, android.view.MenuItem
    public final PorterDuff.Mode getIconTintMode() {
        return this.f1641t;
    }

    @Override // android.view.MenuItem
    public final Intent getIntent() {
        return this.f1629g;
    }

    @Override // android.view.MenuItem
    @ViewDebug.CapturedViewProperty
    public final int getItemId() {
        return this.f1623a;
    }

    @Override // android.view.MenuItem
    public final ContextMenu.ContextMenuInfo getMenuInfo() {
        return null;
    }

    @Override // n0.b, android.view.MenuItem
    public final int getNumericModifiers() {
        return this.f1631i;
    }

    @Override // android.view.MenuItem
    public final char getNumericShortcut() {
        return this.f1630h;
    }

    @Override // android.view.MenuItem
    public final int getOrder() {
        return this.f1625c;
    }

    @Override // android.view.MenuItem
    public final SubMenu getSubMenu() {
        return this.f1636o;
    }

    @Override // android.view.MenuItem
    @ViewDebug.CapturedViewProperty
    public final CharSequence getTitle() {
        return this.f1627e;
    }

    @Override // android.view.MenuItem
    public final CharSequence getTitleCondensed() {
        CharSequence charSequence = this.f1628f;
        return charSequence != null ? charSequence : this.f1627e;
    }

    @Override // n0.b, android.view.MenuItem
    public final CharSequence getTooltipText() {
        return this.f1639r;
    }

    @Override // android.view.MenuItem
    public final boolean hasSubMenu() {
        return this.f1636o != null;
    }

    @Override // android.view.MenuItem
    public final boolean isActionViewExpanded() {
        return this.C;
    }

    @Override // android.view.MenuItem
    public final boolean isCheckable() {
        return (this.f1644x & 1) == 1;
    }

    @Override // android.view.MenuItem
    public final boolean isChecked() {
        return (this.f1644x & 2) == 2;
    }

    @Override // android.view.MenuItem
    public final boolean isEnabled() {
        return (this.f1644x & 16) != 0;
    }

    @Override // android.view.MenuItem
    public final boolean isVisible() {
        t0.b bVar = this.A;
        if (bVar == null || !bVar.g()) {
            return (this.f1644x & 8) == 0;
        }
        return (this.f1644x & 8) == 0 && this.A.b();
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionProvider(ActionProvider actionProvider) {
        throw new UnsupportedOperationException("This is not supported, use MenuItemCompat.setActionProvider()");
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionView(int i10) {
        int i11;
        h hVar = this.f1635n;
        Context context = hVar.f1598a;
        View viewInflate = LayoutInflater.from(context).inflate(i10, (ViewGroup) new LinearLayout(context), false);
        this.f1646z = viewInflate;
        this.A = null;
        if (viewInflate != null && viewInflate.getId() == -1 && (i11 = this.f1623a) > 0) {
            viewInflate.setId(i11);
        }
        hVar.f1607k = true;
        hVar.p(true);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setActionView(View view) {
        int i10;
        this.f1646z = view;
        this.A = null;
        if (view != null && view.getId() == -1 && (i10 = this.f1623a) > 0) {
            view.setId(i10);
        }
        h hVar = this.f1635n;
        hVar.f1607k = true;
        hVar.p(true);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setAlphabeticShortcut(char c10) {
        if (this.j == c10) {
            return this;
        }
        this.j = Character.toLowerCase(c10);
        this.f1635n.p(false);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setAlphabeticShortcut(char c10, int i10) {
        if (this.j == c10 && this.f1632k == i10) {
            return this;
        }
        this.j = Character.toLowerCase(c10);
        this.f1632k = KeyEvent.normalizeMetaState(i10);
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setCheckable(boolean z10) {
        int i10 = this.f1644x;
        int i11 = (z10 ? 1 : 0) | (i10 & (-2));
        this.f1644x = i11;
        if (i10 != i11) {
            this.f1635n.p(false);
        }
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setChecked(boolean z10) {
        int i10 = this.f1644x;
        int i11 = i10 & 4;
        h hVar = this.f1635n;
        if (i11 == 0) {
            int i12 = (i10 & (-3)) | (z10 ? 2 : 0);
            this.f1644x = i12;
            if (i10 != i12) {
                hVar.p(false);
            }
            return this;
        }
        ArrayList<j> arrayList = hVar.f1603f;
        int size = arrayList.size();
        hVar.w();
        for (int i13 = 0; i13 < size; i13++) {
            j jVar = arrayList.get(i13);
            if (jVar.f1624b == this.f1624b && (jVar.f1644x & 4) != 0 && jVar.isCheckable()) {
                boolean z11 = jVar == this;
                int i14 = jVar.f1644x;
                int i15 = (z11 ? 2 : 0) | (i14 & (-3));
                jVar.f1644x = i15;
                if (i14 != i15) {
                    jVar.f1635n.p(false);
                }
            }
        }
        hVar.v();
        return this;
    }

    @Override // android.view.MenuItem
    public final /* bridge */ /* synthetic */ MenuItem setContentDescription(CharSequence charSequence) {
        setContentDescription(charSequence);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final n0.b setContentDescription(CharSequence charSequence) {
        this.f1638q = charSequence;
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setEnabled(boolean z10) {
        if (z10) {
            this.f1644x |= 16;
        } else {
            this.f1644x &= -17;
        }
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIcon(int i10) {
        this.f1633l = null;
        this.f1634m = i10;
        this.f1643w = true;
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIcon(Drawable drawable) {
        this.f1634m = 0;
        this.f1633l = drawable;
        this.f1643w = true;
        this.f1635n.p(false);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setIconTintList(ColorStateList colorStateList) {
        this.f1640s = colorStateList;
        this.u = true;
        this.f1643w = true;
        this.f1635n.p(false);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setIconTintMode(PorterDuff.Mode mode) {
        this.f1641t = mode;
        this.f1642v = true;
        this.f1643w = true;
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setIntent(Intent intent) {
        this.f1629g = intent;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setNumericShortcut(char c10) {
        if (this.f1630h == c10) {
            return this;
        }
        this.f1630h = c10;
        this.f1635n.p(false);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setNumericShortcut(char c10, int i10) {
        if (this.f1630h == c10 && this.f1631i == i10) {
            return this;
        }
        this.f1630h = c10;
        this.f1631i = KeyEvent.normalizeMetaState(i10);
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setOnActionExpandListener(MenuItem.OnActionExpandListener onActionExpandListener) {
        this.B = onActionExpandListener;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setOnMenuItemClickListener(MenuItem.OnMenuItemClickListener onMenuItemClickListener) {
        this.f1637p = onMenuItemClickListener;
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setShortcut(char c10, char c11) {
        this.f1630h = c10;
        this.j = Character.toLowerCase(c11);
        this.f1635n.p(false);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final MenuItem setShortcut(char c10, char c11, int i10, int i11) {
        this.f1630h = c10;
        this.f1631i = KeyEvent.normalizeMetaState(i10);
        this.j = Character.toLowerCase(c11);
        this.f1632k = KeyEvent.normalizeMetaState(i11);
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final void setShowAsAction(int i10) {
        int i11 = i10 & 3;
        if (i11 != 0 && i11 != 1 && i11 != 2) {
            throw new IllegalArgumentException("SHOW_AS_ACTION_ALWAYS, SHOW_AS_ACTION_IF_ROOM, and SHOW_AS_ACTION_NEVER are mutually exclusive.");
        }
        this.f1645y = i10;
        h hVar = this.f1635n;
        hVar.f1607k = true;
        hVar.p(true);
    }

    @Override // android.view.MenuItem
    public final MenuItem setShowAsActionFlags(int i10) {
        setShowAsAction(i10);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitle(int i10) {
        setTitle(this.f1635n.f1598a.getString(i10));
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitle(CharSequence charSequence) {
        this.f1627e = charSequence;
        this.f1635n.p(false);
        s sVar = this.f1636o;
        if (sVar != null) {
            sVar.setHeaderTitle(charSequence);
        }
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setTitleCondensed(CharSequence charSequence) {
        this.f1628f = charSequence;
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final /* bridge */ /* synthetic */ MenuItem setTooltipText(CharSequence charSequence) {
        setTooltipText(charSequence);
        return this;
    }

    @Override // n0.b, android.view.MenuItem
    public final n0.b setTooltipText(CharSequence charSequence) {
        this.f1639r = charSequence;
        this.f1635n.p(false);
        return this;
    }

    @Override // android.view.MenuItem
    public final MenuItem setVisible(boolean z10) {
        int i10 = this.f1644x;
        int i11 = (z10 ? 0 : 8) | (i10 & (-9));
        this.f1644x = i11;
        if (i10 != i11) {
            h hVar = this.f1635n;
            hVar.f1605h = true;
            hVar.p(true);
        }
        return this;
    }

    public final String toString() {
        CharSequence charSequence = this.f1627e;
        if (charSequence != null) {
            return charSequence.toString();
        }
        return null;
    }
}
