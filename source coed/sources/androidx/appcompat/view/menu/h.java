package androidx.appcompat.view.menu;

import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.util.SparseArray;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;
import android.view.ViewConfiguration;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import t0.j0;

/* JADX INFO: loaded from: classes.dex */
public class h implements n0.a {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int[] f1597y = {1, 4, 5, 3, 2, 0};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f1598a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Resources f1599b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f1600c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f1601d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f1602e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList<j> f1603f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList<j> f1604g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1605h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList<j> f1606i;
    public final ArrayList<j> j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f1607k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CharSequence f1609m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Drawable f1610n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f1611o;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public j f1617v;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f1619x;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1608l = 0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f1612p = false;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1613q = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f1614r = false;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f1615s = false;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ArrayList<j> f1616t = new ArrayList<>();
    public final CopyOnWriteArrayList<WeakReference<m>> u = new CopyOnWriteArrayList<>();

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f1618w = false;

    public interface a {
        boolean a(h hVar, MenuItem menuItem);

        void b(h hVar);
    }

    public interface b {
        boolean b(j jVar);
    }

    public h(Context context) {
        boolean zB;
        boolean z10 = false;
        this.f1598a = context;
        Resources resources = context.getResources();
        this.f1599b = resources;
        this.f1603f = new ArrayList<>();
        this.f1604g = new ArrayList<>();
        this.f1605h = true;
        this.f1606i = new ArrayList<>();
        this.j = new ArrayList<>();
        this.f1607k = true;
        if (resources.getConfiguration().keyboard != 1) {
            ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
            Method method = j0.f33926a;
            if (Build.VERSION.SDK_INT >= 28) {
                zB = j0.b.b(viewConfiguration);
            } else {
                Resources resources2 = context.getResources();
                int identifier = resources2.getIdentifier("config_showMenuShortcutsWhenKeyboardPresent", "bool", "android");
                zB = identifier != 0 && resources2.getBoolean(identifier);
            }
            if (zB) {
                z10 = true;
            }
        }
        this.f1601d = z10;
    }

    public final j a(int i10, int i11, int i12, CharSequence charSequence) {
        int i13;
        int i14 = ((-65536) & i12) >> 16;
        if (i14 < 0 || i14 >= 6) {
            throw new IllegalArgumentException("order does not contain a valid category.");
        }
        int i15 = (f1597y[i14] << 16) | (65535 & i12);
        j jVar = new j(this, i10, i11, i12, i15, charSequence, this.f1608l);
        ArrayList<j> arrayList = this.f1603f;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            if (arrayList.get(size).f1626d <= i15) {
                i13 = size + 1;
                arrayList.add(i13, jVar);
                p(true);
                return jVar;
            }
        }
        i13 = 0;
        arrayList.add(i13, jVar);
        p(true);
        return jVar;
    }

    @Override // android.view.Menu
    public final MenuItem add(int i10) {
        return a(0, 0, 0, this.f1599b.getString(i10));
    }

    @Override // android.view.Menu
    public final MenuItem add(int i10, int i11, int i12, int i13) {
        return a(i10, i11, i12, this.f1599b.getString(i13));
    }

    @Override // android.view.Menu
    public final MenuItem add(int i10, int i11, int i12, CharSequence charSequence) {
        return a(i10, i11, i12, charSequence);
    }

    @Override // android.view.Menu
    public final MenuItem add(CharSequence charSequence) {
        return a(0, 0, 0, charSequence);
    }

    @Override // android.view.Menu
    public final int addIntentOptions(int i10, int i11, int i12, ComponentName componentName, Intent[] intentArr, Intent intent, int i13, MenuItem[] menuItemArr) {
        int i14;
        PackageManager packageManager = this.f1598a.getPackageManager();
        List<ResolveInfo> listQueryIntentActivityOptions = packageManager.queryIntentActivityOptions(componentName, intentArr, intent, 0);
        int size = listQueryIntentActivityOptions != null ? listQueryIntentActivityOptions.size() : 0;
        if ((i13 & 1) == 0) {
            removeGroup(i10);
        }
        for (int i15 = 0; i15 < size; i15++) {
            ResolveInfo resolveInfo = listQueryIntentActivityOptions.get(i15);
            int i16 = resolveInfo.specificIndex;
            Intent intent2 = new Intent(i16 < 0 ? intent : intentArr[i16]);
            ActivityInfo activityInfo = resolveInfo.activityInfo;
            intent2.setComponent(new ComponentName(activityInfo.applicationInfo.packageName, activityInfo.name));
            j jVarA = a(i10, i11, i12, resolveInfo.loadLabel(packageManager));
            jVarA.setIcon(resolveInfo.loadIcon(packageManager));
            jVarA.f1629g = intent2;
            if (menuItemArr != null && (i14 = resolveInfo.specificIndex) >= 0) {
                menuItemArr[i14] = jVarA;
            }
        }
        return size;
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i10) {
        return addSubMenu(0, 0, 0, this.f1599b.getString(i10));
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i10, int i11, int i12, int i13) {
        return addSubMenu(i10, i11, i12, this.f1599b.getString(i13));
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i10, int i11, int i12, CharSequence charSequence) {
        j jVarA = a(i10, i11, i12, charSequence);
        s sVar = new s(this.f1598a, this, jVarA);
        jVarA.f1636o = sVar;
        sVar.setHeaderTitle(jVarA.f1627e);
        return sVar;
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(CharSequence charSequence) {
        return addSubMenu(0, 0, 0, charSequence);
    }

    public final void b(m mVar, Context context) {
        this.u.add(new WeakReference<>(mVar));
        mVar.i(context, this);
        this.f1607k = true;
    }

    public final void c(boolean z10) {
        if (this.f1615s) {
            return;
        }
        this.f1615s = true;
        CopyOnWriteArrayList<WeakReference<m>> copyOnWriteArrayList = this.u;
        for (WeakReference<m> weakReference : copyOnWriteArrayList) {
            m mVar = weakReference.get();
            if (mVar == null) {
                copyOnWriteArrayList.remove(weakReference);
            } else {
                mVar.b(this, z10);
            }
        }
        this.f1615s = false;
    }

    @Override // android.view.Menu
    public final void clear() {
        j jVar = this.f1617v;
        if (jVar != null) {
            d(jVar);
        }
        this.f1603f.clear();
        p(true);
    }

    public final void clearHeader() {
        this.f1610n = null;
        this.f1609m = null;
        this.f1611o = null;
        p(false);
    }

    @Override // android.view.Menu
    public final void close() {
        c(true);
    }

    public boolean d(j jVar) {
        CopyOnWriteArrayList<WeakReference<m>> copyOnWriteArrayList = this.u;
        boolean zD = false;
        if (!copyOnWriteArrayList.isEmpty() && this.f1617v == jVar) {
            w();
            for (WeakReference<m> weakReference : copyOnWriteArrayList) {
                m mVar = weakReference.get();
                if (mVar != null) {
                    zD = mVar.d(jVar);
                    if (zD) {
                        break;
                    }
                } else {
                    copyOnWriteArrayList.remove(weakReference);
                }
            }
            v();
            if (zD) {
                this.f1617v = null;
            }
        }
        return zD;
    }

    public boolean e(h hVar, MenuItem menuItem) {
        a aVar = this.f1602e;
        return aVar != null && aVar.a(hVar, menuItem);
    }

    public boolean f(j jVar) {
        CopyOnWriteArrayList<WeakReference<m>> copyOnWriteArrayList = this.u;
        boolean zG = false;
        if (copyOnWriteArrayList.isEmpty()) {
            return false;
        }
        w();
        for (WeakReference<m> weakReference : copyOnWriteArrayList) {
            m mVar = weakReference.get();
            if (mVar != null) {
                zG = mVar.g(jVar);
                if (zG) {
                    break;
                }
            } else {
                copyOnWriteArrayList.remove(weakReference);
            }
        }
        v();
        if (zG) {
            this.f1617v = jVar;
        }
        return zG;
    }

    @Override // android.view.Menu
    public final MenuItem findItem(int i10) {
        MenuItem menuItemFindItem;
        ArrayList<j> arrayList = this.f1603f;
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            j jVar = arrayList.get(i11);
            if (jVar.f1623a == i10) {
                return jVar;
            }
            if (jVar.hasSubMenu() && (menuItemFindItem = jVar.f1636o.findItem(i10)) != null) {
                return menuItemFindItem;
            }
        }
        return null;
    }

    public final j g(int i10, KeyEvent keyEvent) {
        ArrayList<j> arrayList = this.f1616t;
        arrayList.clear();
        h(arrayList, i10, keyEvent);
        if (arrayList.isEmpty()) {
            return null;
        }
        int metaState = keyEvent.getMetaState();
        KeyCharacterMap.KeyData keyData = new KeyCharacterMap.KeyData();
        keyEvent.getKeyData(keyData);
        int size = arrayList.size();
        if (size == 1) {
            return arrayList.get(0);
        }
        boolean zN = n();
        for (int i11 = 0; i11 < size; i11++) {
            j jVar = arrayList.get(i11);
            char c10 = zN ? jVar.j : jVar.f1630h;
            char[] cArr = keyData.meta;
            if ((c10 == cArr[0] && (metaState & 2) == 0) || ((c10 == cArr[2] && (metaState & 2) != 0) || (zN && c10 == '\b' && i10 == 67))) {
                return jVar;
            }
        }
        return null;
    }

    @Override // android.view.Menu
    public final MenuItem getItem(int i10) {
        return this.f1603f.get(i10);
    }

    public final void h(List<j> list, int i10, KeyEvent keyEvent) {
        boolean zN = n();
        int modifiers = keyEvent.getModifiers();
        KeyCharacterMap.KeyData keyData = new KeyCharacterMap.KeyData();
        if (keyEvent.getKeyData(keyData) || i10 == 67) {
            ArrayList<j> arrayList = this.f1603f;
            int size = arrayList.size();
            for (int i11 = 0; i11 < size; i11++) {
                j jVar = arrayList.get(i11);
                if (jVar.hasSubMenu()) {
                    jVar.f1636o.h(list, i10, keyEvent);
                }
                char c10 = zN ? jVar.j : jVar.f1630h;
                if ((modifiers & 69647) == ((zN ? jVar.f1632k : jVar.f1631i) & 69647) && c10 != 0) {
                    char[] cArr = keyData.meta;
                    if ((c10 == cArr[0] || c10 == cArr[2] || (zN && c10 == '\b' && i10 == 67)) && jVar.isEnabled()) {
                        list.add(jVar);
                    }
                }
            }
        }
    }

    @Override // android.view.Menu
    public final boolean hasVisibleItems() {
        if (this.f1619x) {
            return true;
        }
        ArrayList<j> arrayList = this.f1603f;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            if (arrayList.get(i10).isVisible()) {
                return true;
            }
        }
        return false;
    }

    public final void i() {
        ArrayList<j> arrayListL = l();
        if (this.f1607k) {
            CopyOnWriteArrayList<WeakReference<m>> copyOnWriteArrayList = this.u;
            boolean zH = false;
            for (WeakReference<m> weakReference : copyOnWriteArrayList) {
                m mVar = weakReference.get();
                if (mVar == null) {
                    copyOnWriteArrayList.remove(weakReference);
                } else {
                    zH |= mVar.h();
                }
            }
            ArrayList<j> arrayList = this.f1606i;
            ArrayList<j> arrayList2 = this.j;
            if (zH) {
                arrayList.clear();
                arrayList2.clear();
                int size = arrayListL.size();
                for (int i10 = 0; i10 < size; i10++) {
                    j jVar = arrayListL.get(i10);
                    if ((jVar.f1644x & 32) == 32) {
                        arrayList.add(jVar);
                    } else {
                        arrayList2.add(jVar);
                    }
                }
            } else {
                arrayList.clear();
                arrayList2.clear();
                arrayList2.addAll(l());
            }
            this.f1607k = false;
        }
    }

    @Override // android.view.Menu
    public final boolean isShortcutKey(int i10, KeyEvent keyEvent) {
        return g(i10, keyEvent) != null;
    }

    public String j() {
        return "android:menu:actionviewstates";
    }

    public h k() {
        return this;
    }

    public final ArrayList<j> l() {
        boolean z10 = this.f1605h;
        ArrayList<j> arrayList = this.f1604g;
        if (!z10) {
            return arrayList;
        }
        arrayList.clear();
        ArrayList<j> arrayList2 = this.f1603f;
        int size = arrayList2.size();
        for (int i10 = 0; i10 < size; i10++) {
            j jVar = arrayList2.get(i10);
            if (jVar.isVisible()) {
                arrayList.add(jVar);
            }
        }
        this.f1605h = false;
        this.f1607k = true;
        return arrayList;
    }

    public boolean m() {
        return this.f1618w;
    }

    public boolean n() {
        return this.f1600c;
    }

    public boolean o() {
        return this.f1601d;
    }

    public final void p(boolean z10) {
        if (this.f1612p) {
            this.f1613q = true;
            if (z10) {
                this.f1614r = true;
                return;
            }
            return;
        }
        if (z10) {
            this.f1605h = true;
            this.f1607k = true;
        }
        CopyOnWriteArrayList<WeakReference<m>> copyOnWriteArrayList = this.u;
        if (copyOnWriteArrayList.isEmpty()) {
            return;
        }
        w();
        for (WeakReference<m> weakReference : copyOnWriteArrayList) {
            m mVar = weakReference.get();
            if (mVar == null) {
                copyOnWriteArrayList.remove(weakReference);
            } else {
                mVar.e();
            }
        }
        v();
    }

    @Override // android.view.Menu
    public final boolean performIdentifierAction(int i10, int i11) {
        return q(findItem(i10), null, i11);
    }

    @Override // android.view.Menu
    public final boolean performShortcut(int i10, KeyEvent keyEvent, int i11) {
        j jVarG = g(i10, keyEvent);
        boolean zQ = jVarG != null ? q(jVarG, null, i11) : false;
        if ((i11 & 2) != 0) {
            c(true);
        }
        return zQ;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x001a  */
    /* JADX WARN: Code duplicated, block: B:32:0x004d  */
    /* JADX WARN: Code duplicated, block: B:35:0x0054  */
    /* JADX WARN: Code duplicated, block: B:37:0x005b  */
    /* JADX WARN: Code duplicated, block: B:38:0x0060  */
    /* JADX WARN: Code duplicated, block: B:45:0x0071  */
    /* JADX WARN: Code duplicated, block: B:47:0x0075  */
    /* JADX WARN: Code duplicated, block: B:50:0x007e  */
    /* JADX WARN: Code duplicated, block: B:53:0x0090  */
    /* JADX WARN: Code duplicated, block: B:57:0x009c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:58:0x009e  */
    /* JADX WARN: Code duplicated, block: B:62:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:69:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:75:0x00be A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x00c0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x00ba A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x00a6 A[SYNTHETIC] */
    public final boolean q(MenuItem menuItem, m mVar, int i10) {
        t0.b bVar;
        boolean zExpandActionView;
        t0.b bVar2;
        boolean z10;
        s sVar;
        CopyOnWriteArrayList<WeakReference<m>> copyOnWriteArrayList;
        m mVar2;
        j jVar = (j) menuItem;
        boolean zF = false;
        if (jVar == null || !jVar.isEnabled()) {
            return false;
        }
        h hVar = jVar.f1635n;
        MenuItem.OnMenuItemClickListener onMenuItemClickListener = jVar.f1637p;
        if ((onMenuItemClickListener == null || !onMenuItemClickListener.onMenuItemClick(jVar)) && !hVar.e(hVar, jVar)) {
            Intent intent = jVar.f1629g;
            if (intent != null) {
                try {
                    hVar.f1598a.startActivity(intent);
                } catch (ActivityNotFoundException e10) {
                    Log.e("MenuItemImpl", "Can't find activity to handle intent; ignoring", e10);
                    bVar = jVar.A;
                    if (bVar == null) {
                    }
                    zExpandActionView = false;
                    bVar2 = jVar.A;
                    if (bVar2 == null) {
                        z10 = false;
                    } else {
                        z10 = false;
                    }
                    if (jVar.e()) {
                        zExpandActionView |= jVar.expandActionView();
                        if (zExpandActionView) {
                            c(true);
                        }
                    } else if (jVar.hasSubMenu()) {
                        if ((i10 & 4) == 0) {
                            c(false);
                        }
                        if (!jVar.hasSubMenu()) {
                            s sVar2 = new s(this.f1598a, this, jVar);
                            jVar.f1636o = sVar2;
                            sVar2.setHeaderTitle(jVar.f1627e);
                        }
                        sVar = jVar.f1636o;
                        if (z10) {
                            bVar2.f(sVar);
                        }
                        copyOnWriteArrayList = this.u;
                        if (!copyOnWriteArrayList.isEmpty()) {
                            if (mVar != null) {
                            }
                            for (WeakReference<m> weakReference : copyOnWriteArrayList) {
                                mVar2 = weakReference.get();
                                if (mVar2 == null) {
                                    copyOnWriteArrayList.remove(weakReference);
                                } else if (!zF) {
                                    zF = mVar2.f(sVar);
                                }
                            }
                        }
                        zExpandActionView |= zF;
                        if (!zExpandActionView) {
                            c(true);
                        }
                    } else {
                        if ((i10 & 4) == 0) {
                            c(false);
                        }
                        if (!jVar.hasSubMenu()) {
                            s sVar3 = new s(this.f1598a, this, jVar);
                            jVar.f1636o = sVar3;
                            sVar3.setHeaderTitle(jVar.f1627e);
                        }
                        sVar = jVar.f1636o;
                        if (z10) {
                            bVar2.f(sVar);
                        }
                        copyOnWriteArrayList = this.u;
                        if (!copyOnWriteArrayList.isEmpty()) {
                            zF = mVar != null ? mVar.f(sVar) : false;
                            while (r8.hasNext()) {
                                mVar2 = weakReference.get();
                                if (mVar2 == null) {
                                    copyOnWriteArrayList.remove(weakReference);
                                } else if (!zF) {
                                    zF = mVar2.f(sVar);
                                }
                            }
                        }
                        zExpandActionView |= zF;
                        if (!zExpandActionView) {
                            c(true);
                        }
                    }
                    return zExpandActionView;
                }
                zExpandActionView = true;
            } else {
                bVar = jVar.A;
                if (bVar == null && bVar.e()) {
                    zExpandActionView = true;
                } else {
                    zExpandActionView = false;
                }
            }
        } else {
            zExpandActionView = true;
        }
        bVar2 = jVar.A;
        if (bVar2 == null && bVar2.a()) {
            z10 = true;
        } else {
            z10 = false;
        }
        if (jVar.e()) {
            zExpandActionView |= jVar.expandActionView();
            if (zExpandActionView) {
                c(true);
            }
        } else if (jVar.hasSubMenu() || z10) {
            if ((i10 & 4) == 0) {
                c(false);
            }
            if (!jVar.hasSubMenu()) {
                s sVar4 = new s(this.f1598a, this, jVar);
                jVar.f1636o = sVar4;
                sVar4.setHeaderTitle(jVar.f1627e);
            }
            sVar = jVar.f1636o;
            if (z10) {
                bVar2.f(sVar);
            }
            copyOnWriteArrayList = this.u;
            if (!copyOnWriteArrayList.isEmpty()) {
                if (mVar != null) {
                }
                while (r8.hasNext()) {
                    mVar2 = weakReference.get();
                    if (mVar2 == null) {
                        copyOnWriteArrayList.remove(weakReference);
                    } else if (!zF) {
                        zF = mVar2.f(sVar);
                    }
                }
            }
            zExpandActionView |= zF;
            if (!zExpandActionView) {
                c(true);
            }
        } else if ((i10 & 1) == 0) {
            c(true);
        }
        return zExpandActionView;
    }

    public final void r(m mVar) {
        CopyOnWriteArrayList<WeakReference<m>> copyOnWriteArrayList = this.u;
        for (WeakReference<m> weakReference : copyOnWriteArrayList) {
            m mVar2 = weakReference.get();
            if (mVar2 == null || mVar2 == mVar) {
                copyOnWriteArrayList.remove(weakReference);
            }
        }
    }

    @Override // android.view.Menu
    public final void removeGroup(int i10) {
        ArrayList<j> arrayList = this.f1603f;
        int size = arrayList.size();
        int i11 = 0;
        int i12 = 0;
        while (true) {
            if (i12 >= size) {
                i12 = -1;
                break;
            } else if (arrayList.get(i12).f1624b == i10) {
                break;
            } else {
                i12++;
            }
        }
        if (i12 >= 0) {
            int size2 = arrayList.size() - i12;
            while (true) {
                int i13 = i11 + 1;
                if (i11 >= size2 || arrayList.get(i12).f1624b != i10) {
                    break;
                }
                if (i12 >= 0 && i12 < arrayList.size()) {
                    arrayList.remove(i12);
                }
                i11 = i13;
            }
            p(true);
        }
    }

    @Override // android.view.Menu
    public final void removeItem(int i10) {
        ArrayList<j> arrayList = this.f1603f;
        int size = arrayList.size();
        int i11 = 0;
        while (true) {
            if (i11 >= size) {
                i11 = -1;
                break;
            } else if (arrayList.get(i11).f1623a == i10) {
                break;
            } else {
                i11++;
            }
        }
        if (i11 < 0 || i11 >= arrayList.size()) {
            return;
        }
        arrayList.remove(i11);
        p(true);
    }

    public final void s(Bundle bundle) {
        MenuItem menuItemFindItem;
        if (bundle == null) {
            return;
        }
        SparseArray<Parcelable> sparseParcelableArray = bundle.getSparseParcelableArray(j());
        int size = this.f1603f.size();
        for (int i10 = 0; i10 < size; i10++) {
            MenuItem item = getItem(i10);
            View actionView = item.getActionView();
            if (actionView != null && actionView.getId() != -1) {
                actionView.restoreHierarchyState(sparseParcelableArray);
            }
            if (item.hasSubMenu()) {
                ((s) item.getSubMenu()).s(bundle);
            }
        }
        int i11 = bundle.getInt("android:menu:expandedactionview");
        if (i11 <= 0 || (menuItemFindItem = findItem(i11)) == null) {
            return;
        }
        menuItemFindItem.expandActionView();
    }

    @Override // android.view.Menu
    public final void setGroupCheckable(int i10, boolean z10, boolean z11) {
        ArrayList<j> arrayList = this.f1603f;
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            j jVar = arrayList.get(i11);
            if (jVar.f1624b == i10) {
                jVar.f1644x = (jVar.f1644x & (-5)) | (z11 ? 4 : 0);
                jVar.setCheckable(z10);
            }
        }
    }

    @Override // android.view.Menu
    public void setGroupDividerEnabled(boolean z10) {
        this.f1618w = z10;
    }

    @Override // android.view.Menu
    public final void setGroupEnabled(int i10, boolean z10) {
        ArrayList<j> arrayList = this.f1603f;
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            j jVar = arrayList.get(i11);
            if (jVar.f1624b == i10) {
                jVar.setEnabled(z10);
            }
        }
    }

    @Override // android.view.Menu
    public final void setGroupVisible(int i10, boolean z10) {
        ArrayList<j> arrayList = this.f1603f;
        int size = arrayList.size();
        boolean z11 = false;
        for (int i11 = 0; i11 < size; i11++) {
            j jVar = arrayList.get(i11);
            if (jVar.f1624b == i10) {
                int i12 = jVar.f1644x;
                int i13 = (i12 & (-9)) | (z10 ? 0 : 8);
                jVar.f1644x = i13;
                if (i12 != i13) {
                    z11 = true;
                }
            }
        }
        if (z11) {
            p(true);
        }
    }

    @Override // android.view.Menu
    public void setQwertyMode(boolean z10) {
        this.f1600c = z10;
        p(false);
    }

    @Override // android.view.Menu
    public final int size() {
        return this.f1603f.size();
    }

    public final void t(Bundle bundle) {
        int size = this.f1603f.size();
        SparseArray<? extends Parcelable> sparseArray = null;
        for (int i10 = 0; i10 < size; i10++) {
            MenuItem item = getItem(i10);
            View actionView = item.getActionView();
            if (actionView != null && actionView.getId() != -1) {
                if (sparseArray == null) {
                    sparseArray = new SparseArray<>();
                }
                actionView.saveHierarchyState(sparseArray);
                if (item.isActionViewExpanded()) {
                    bundle.putInt("android:menu:expandedactionview", item.getItemId());
                }
            }
            if (item.hasSubMenu()) {
                ((s) item.getSubMenu()).t(bundle);
            }
        }
        if (sparseArray != null) {
            bundle.putSparseParcelableArray(j(), sparseArray);
        }
    }

    public final void u(int i10, CharSequence charSequence, int i11, Drawable drawable, View view) {
        if (view != null) {
            this.f1611o = view;
            this.f1609m = null;
            this.f1610n = null;
        } else {
            if (i10 > 0) {
                this.f1609m = this.f1599b.getText(i10);
            } else if (charSequence != null) {
                this.f1609m = charSequence;
            }
            if (i11 > 0) {
                this.f1610n = this.f1598a.getDrawable(i11);
            } else if (drawable != null) {
                this.f1610n = drawable;
            }
            this.f1611o = null;
        }
        p(false);
    }

    public final void v() {
        this.f1612p = false;
        if (this.f1613q) {
            this.f1613q = false;
            p(this.f1614r);
        }
    }

    public final void w() {
        if (this.f1612p) {
            return;
        }
        this.f1612p = true;
        this.f1613q = false;
        this.f1614r = false;
    }
}
