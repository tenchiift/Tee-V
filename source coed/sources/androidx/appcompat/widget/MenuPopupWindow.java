package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.transition.Transition;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.widget.HeaderViewListAdapter;
import android.widget.ListAdapter;
import android.widget.PopupWindow;
import androidx.appcompat.view.menu.ListMenuItemView;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class MenuPopupWindow extends f0 implements g0 {
    public static final Method E;
    public androidx.appcompat.view.menu.d.c D;

    public static class MenuDropDownListView extends DropDownListView {

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public final int f1895m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public final int f1896n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public g0 f1897o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public androidx.appcompat.view.menu.j f1898p;

        public MenuDropDownListView(Context context, boolean z10) {
            super(context, z10);
            if (1 == context.getResources().getConfiguration().getLayoutDirection()) {
                this.f1895m = 21;
                this.f1896n = 22;
            } else {
                this.f1895m = 22;
                this.f1896n = 21;
            }
        }

        @Override // androidx.appcompat.widget.DropDownListView, android.view.View
        public final boolean onHoverEvent(MotionEvent motionEvent) {
            androidx.appcompat.view.menu.g gVar;
            int headersCount;
            int iPointToPosition;
            int i10;
            if (this.f1897o != null) {
                ListAdapter adapter = getAdapter();
                if (adapter instanceof HeaderViewListAdapter) {
                    HeaderViewListAdapter headerViewListAdapter = (HeaderViewListAdapter) adapter;
                    headersCount = headerViewListAdapter.getHeadersCount();
                    gVar = (androidx.appcompat.view.menu.g) headerViewListAdapter.getWrappedAdapter();
                } else {
                    gVar = (androidx.appcompat.view.menu.g) adapter;
                    headersCount = 0;
                }
                androidx.appcompat.view.menu.j item = (motionEvent.getAction() == 10 || (iPointToPosition = pointToPosition((int) motionEvent.getX(), (int) motionEvent.getY())) == -1 || (i10 = iPointToPosition - headersCount) < 0 || i10 >= gVar.getCount()) ? null : gVar.getItem(i10);
                androidx.appcompat.view.menu.j jVar = this.f1898p;
                if (jVar != item) {
                    androidx.appcompat.view.menu.h hVar = gVar.f1591a;
                    if (jVar != null) {
                        this.f1897o.m(hVar, jVar);
                    }
                    this.f1898p = item;
                    if (item != null) {
                        this.f1897o.c(hVar, item);
                    }
                }
            }
            return super.onHoverEvent(motionEvent);
        }

        @Override // android.widget.ListView, android.widget.AbsListView, android.view.View, android.view.KeyEvent.Callback
        public final boolean onKeyDown(int i10, KeyEvent keyEvent) {
            ListMenuItemView listMenuItemView = (ListMenuItemView) getSelectedView();
            if (listMenuItemView != null && i10 == this.f1895m) {
                if (listMenuItemView.isEnabled() && listMenuItemView.getItemData().hasSubMenu()) {
                    performItemClick(listMenuItemView, getSelectedItemPosition(), getSelectedItemId());
                }
                return true;
            }
            if (listMenuItemView == null || i10 != this.f1896n) {
                return super.onKeyDown(i10, keyEvent);
            }
            setSelection(-1);
            ListAdapter adapter = getAdapter();
            (adapter instanceof HeaderViewListAdapter ? (androidx.appcompat.view.menu.g) ((HeaderViewListAdapter) adapter).getWrappedAdapter() : (androidx.appcompat.view.menu.g) adapter).f1591a.c(false);
            return true;
        }

        public void setHoverListener(g0 g0Var) {
            this.f1897o = g0Var;
        }

        @Override // androidx.appcompat.widget.DropDownListView, android.widget.AbsListView
        public /* bridge */ /* synthetic */ void setSelector(Drawable drawable) {
            super.setSelector(drawable);
        }
    }

    public static class a {
        public static void a(PopupWindow popupWindow, Transition transition) {
            popupWindow.setEnterTransition(transition);
        }

        public static void b(PopupWindow popupWindow, Transition transition) {
            popupWindow.setExitTransition(transition);
        }
    }

    public static class b {
        public static void a(PopupWindow popupWindow, boolean z10) {
            popupWindow.setTouchModal(z10);
        }
    }

    static {
        try {
            if (Build.VERSION.SDK_INT <= 28) {
                E = PopupWindow.class.getDeclaredMethod("setTouchModal", Boolean.TYPE);
            }
        } catch (NoSuchMethodException unused) {
            Log.i("MenuPopupWindow", "Could not find method setTouchModal() on PopupWindow. Oh well.");
        }
    }

    @Override // androidx.appcompat.widget.g0
    public final void c(androidx.appcompat.view.menu.h hVar, androidx.appcompat.view.menu.j jVar) {
        androidx.appcompat.view.menu.d.c cVar = this.D;
        if (cVar != null) {
            cVar.c(hVar, jVar);
        }
    }

    @Override // androidx.appcompat.widget.g0
    public final void m(androidx.appcompat.view.menu.h hVar, MenuItem menuItem) {
        androidx.appcompat.view.menu.d.c cVar = this.D;
        if (cVar != null) {
            cVar.m(hVar, menuItem);
        }
    }

    @Override // androidx.appcompat.widget.f0
    public final DropDownListView p(Context context, boolean z10) {
        MenuDropDownListView menuDropDownListView = new MenuDropDownListView(context, z10);
        menuDropDownListView.setHoverListener(this);
        return menuDropDownListView;
    }
}
