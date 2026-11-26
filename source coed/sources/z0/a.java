package z0;

import android.graphics.Rect;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import com.google.android.material.chip.Chip;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.ArrayList;
import java.util.Collections;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;
import v.h;
import v.i;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends t0.a {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final Rect f37224n = new Rect(NetworkUtil.UNAVAILABLE, NetworkUtil.UNAVAILABLE, Integer.MIN_VALUE, Integer.MIN_VALUE);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final C0399a f37225o = new C0399a();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final b f37226p = new b();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AccessibilityManager f37231h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Chip f37232i;
    public c j;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f37227d = new Rect();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f37228e = new Rect();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Rect f37229f = new Rect();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int[] f37230g = new int[2];

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f37233k = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f37234l = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f37235m = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: z0.a$a, reason: collision with other inner class name */
    public class C0399a implements z0.b.a<u0.b> {
    }

    public class b {
    }

    public class c extends u0.c {
        public c() {
        }

        @Override // u0.c
        public final u0.b a(int i10) {
            return new u0.b(AccessibilityNodeInfo.obtain(a.this.n(i10).f34539a));
        }

        @Override // u0.c
        public final u0.b b(int i10) {
            a aVar = a.this;
            int i11 = i10 == 2 ? aVar.f37233k : aVar.f37234l;
            if (i11 == Integer.MIN_VALUE) {
                return null;
            }
            return a(i11);
        }

        @Override // u0.c
        public final boolean c(int i10, int i11, Bundle bundle) {
            int i12;
            a aVar = a.this;
            Chip chip = aVar.f37232i;
            if (i10 == -1) {
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                return chip.performAccessibilityAction(i11, bundle);
            }
            if (i11 == 1) {
                return aVar.q(i10);
            }
            if (i11 == 2) {
                return aVar.j(i10);
            }
            boolean z10 = false;
            if (i11 == 64) {
                AccessibilityManager accessibilityManager = aVar.f37231h;
                if (!accessibilityManager.isEnabled() || !accessibilityManager.isTouchExplorationEnabled() || (i12 = aVar.f37233k) == i10) {
                    return false;
                }
                if (i12 != Integer.MIN_VALUE) {
                    aVar.f37233k = Integer.MIN_VALUE;
                    chip.invalidate();
                    aVar.r(i12, 65536);
                }
                aVar.f37233k = i10;
                chip.invalidate();
                aVar.r(i10, 32768);
                return true;
            }
            if (i11 == 128) {
                if (aVar.f37233k != i10) {
                    return false;
                }
                aVar.f37233k = Integer.MIN_VALUE;
                chip.invalidate();
                aVar.r(i10, 65536);
                return true;
            }
            Chip chip2 = Chip.this;
            if (i11 == 16) {
                if (i10 == 0) {
                    return chip2.performClick();
                }
                if (i10 == 1) {
                    chip2.playSoundEffect(0);
                    View.OnClickListener onClickListener = chip2.f11598h;
                    if (onClickListener != null) {
                        onClickListener.onClick(chip2);
                        z10 = true;
                    }
                    if (chip2.f11608s) {
                        chip2.f11607r.r(1, 1);
                    }
                }
            }
            return z10;
        }
    }

    public a(Chip chip) {
        this.f37232i = chip;
        this.f37231h = (AccessibilityManager) chip.getContext().getSystemService("accessibility");
        chip.setFocusable(true);
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        if (chip.getImportantForAccessibility() == 0) {
            chip.setImportantForAccessibility(1);
        }
    }

    @Override // t0.a
    public final u0.c b(View view) {
        if (this.j == null) {
            this.j = new c();
        }
        return this.j;
    }

    @Override // t0.a
    public final void d(View view, u0.b bVar) {
        AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
        this.f33862a.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
        Chip chip = Chip.this;
        com.google.android.material.chip.a aVar = chip.f11595e;
        accessibilityNodeInfo.setCheckable(aVar != null && aVar.f11615a0);
        accessibilityNodeInfo.setClickable(chip.isClickable());
        bVar.j(chip.getAccessibilityClassName());
        CharSequence text = chip.getText();
        if (Build.VERSION.SDK_INT >= 23) {
            bVar.s(text);
        } else {
            accessibilityNodeInfo.setContentDescription(text);
        }
    }

    public final boolean j(int i10) {
        if (this.f37234l != i10) {
            return false;
        }
        this.f37234l = Integer.MIN_VALUE;
        p(i10, false);
        r(i10, 8);
        return true;
    }

    public final u0.b k(int i10) {
        AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain();
        u0.b bVar = new u0.b(accessibilityNodeInfoObtain);
        accessibilityNodeInfoObtain.setEnabled(true);
        accessibilityNodeInfoObtain.setFocusable(true);
        bVar.j("android.view.View");
        Rect rect = f37224n;
        accessibilityNodeInfoObtain.setBoundsInParent(rect);
        accessibilityNodeInfoObtain.setBoundsInScreen(rect);
        Chip chip = this.f37232i;
        accessibilityNodeInfoObtain.setParent(chip);
        o(i10, bVar);
        if (bVar.g() == null && accessibilityNodeInfoObtain.getContentDescription() == null) {
            throw new RuntimeException("Callbacks must add text or a content description in populateNodeForVirtualViewId()");
        }
        Rect rect2 = this.f37228e;
        bVar.f(rect2);
        if (rect2.equals(rect)) {
            throw new RuntimeException("Callbacks must set parent bounds in populateNodeForVirtualViewId()");
        }
        int actions = accessibilityNodeInfoObtain.getActions();
        if ((actions & 64) != 0) {
            throw new RuntimeException("Callbacks must not add ACTION_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()");
        }
        if ((actions & 128) != 0) {
            throw new RuntimeException("Callbacks must not add ACTION_CLEAR_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()");
        }
        accessibilityNodeInfoObtain.setPackageName(chip.getContext().getPackageName());
        bVar.f34540b = i10;
        accessibilityNodeInfoObtain.setSource(chip, i10);
        if (this.f37233k == i10) {
            accessibilityNodeInfoObtain.setAccessibilityFocused(true);
            bVar.a(128);
        } else {
            accessibilityNodeInfoObtain.setAccessibilityFocused(false);
            bVar.a(64);
        }
        boolean z10 = this.f37234l == i10;
        if (z10) {
            bVar.a(2);
        } else if (accessibilityNodeInfoObtain.isFocusable()) {
            bVar.a(1);
        }
        accessibilityNodeInfoObtain.setFocused(z10);
        int[] iArr = this.f37230g;
        chip.getLocationOnScreen(iArr);
        Rect rect3 = this.f37227d;
        accessibilityNodeInfoObtain.getBoundsInScreen(rect3);
        if (rect3.equals(rect)) {
            bVar.f(rect3);
            rect3.offset(iArr[0] - chip.getScrollX(), iArr[1] - chip.getScrollY());
        }
        Rect rect4 = this.f37229f;
        if (chip.getLocalVisibleRect(rect4)) {
            rect4.offset(iArr[0] - chip.getScrollX(), iArr[1] - chip.getScrollY());
            if (rect3.intersect(rect4)) {
                accessibilityNodeInfoObtain.setBoundsInScreen(rect3);
                if (!rect3.isEmpty() && chip.getWindowVisibility() == 0) {
                    Object parent = chip.getParent();
                    while (true) {
                        if (!(parent instanceof View)) {
                            if (parent == null) {
                                break;
                            }
                            bVar.f34539a.setVisibleToUser(true);
                            break;
                        }
                        View view = (View) parent;
                        if (view.getAlpha() <= 0.0f || view.getVisibility() != 0) {
                            break;
                        }
                        parent = view.getParent();
                    }
                }
            }
        }
        return bVar;
    }

    public abstract void l(ArrayList arrayList);

    /* JADX WARN: Code duplicated, block: B:118:0x0156 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:119:0x0156 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:120:0x0156 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:121:0x0156 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:40:0x00bb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:41:0x00bd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:42:0x00bf A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:43:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:44:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:46:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:47:0x00df  */
    /* JADX WARN: Code duplicated, block: B:48:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:51:0x0105  */
    /* JADX WARN: Code duplicated, block: B:54:0x010e  */
    /* JADX WARN: Code duplicated, block: B:57:0x011b  */
    /* JADX WARN: Code duplicated, block: B:66:0x0130  */
    /* JADX WARN: Code duplicated, block: B:68:0x0151  */
    /* JADX WARN: Code duplicated, block: B:89:0x01aa  */
    public final boolean m(int i10, Rect rect) {
        Object obj;
        u0.b bVar;
        int i11;
        int iD;
        Rect rect2;
        int iF;
        Rect rect3;
        int i12;
        u0.b bVar2;
        int i13;
        int iD2;
        int iE;
        ArrayList arrayList = new ArrayList();
        l(arrayList);
        h hVar = new h();
        for (int i14 = 0; i14 < arrayList.size(); i14++) {
            hVar.e(((Integer) arrayList.get(i14)).intValue(), k(((Integer) arrayList.get(i14)).intValue()));
        }
        int i15 = this.f37234l;
        u0.b bVar3 = i15 == Integer.MIN_VALUE ? null : (u0.b) hVar.c(i15);
        C0399a c0399a = f37225o;
        b bVar4 = f37226p;
        Chip chip = this.f37232i;
        if (i10 == 1 || i10 == 2) {
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            boolean z10 = chip.getLayoutDirection() == 1;
            bVar4.getClass();
            int iF2 = hVar.f();
            ArrayList arrayList2 = new ArrayList(iF2);
            for (int i16 = 0; i16 < iF2; i16++) {
                arrayList2.add((u0.b) hVar.g(i16));
            }
            Collections.sort(arrayList2, new z0.b.C0400b(z10, c0399a));
            if (i10 == 1) {
                int size = arrayList2.size();
                if (bVar3 != null) {
                    size = arrayList2.indexOf(bVar3);
                }
                int i17 = size - 1;
                if (i17 >= 0) {
                    obj = arrayList2.get(i17);
                } else {
                    obj = null;
                }
            } else {
                if (i10 != 2) {
                    throw new IllegalArgumentException("direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD}.");
                }
                int size2 = arrayList2.size();
                int iLastIndexOf = (bVar3 == null ? -1 : arrayList2.lastIndexOf(bVar3)) + 1;
                if (iLastIndexOf < size2) {
                    obj = arrayList2.get(iLastIndexOf);
                } else {
                    obj = null;
                }
            }
            bVar = (u0.b) obj;
        } else {
            if (i10 != 17 && i10 != 33 && i10 != 66 && i10 != 130) {
                throw new IllegalArgumentException("direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD, FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            Rect rect4 = new Rect();
            int i18 = this.f37234l;
            if (i18 != Integer.MIN_VALUE) {
                n(i18).f(rect4);
            } else {
                if (rect != null) {
                    rect4.set(rect);
                } else {
                    int width = chip.getWidth();
                    int height = chip.getHeight();
                    if (i10 == 17) {
                        rect4.set(width, 0, width, height);
                    } else if (i10 == 33) {
                        rect4.set(0, height, width, height);
                    } else if (i10 == 66) {
                        rect4.set(-1, 0, -1, height);
                    } else {
                        if (i10 != 130) {
                            throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                        }
                        rect4.set(0, -1, width, -1);
                    }
                }
                rect2 = new Rect(rect4);
                if (i10 != 17) {
                    rect2.offset(rect4.width() + 1, 0);
                } else if (i10 != 33) {
                    rect2.offset(0, rect4.height() + 1);
                } else if (i10 != 66) {
                    rect2.offset(-(rect4.width() + 1), 0);
                } else {
                    if (i10 == 130) {
                        throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                    }
                    rect2.offset(0, -(rect4.height() + 1));
                }
                bVar4.getClass();
                iF = hVar.f();
                rect3 = new Rect();
                bVar = null;
                for (i12 = 0; i12 < iF; i12++) {
                    bVar2 = (u0.b) hVar.g(i12);
                    if (bVar2 == bVar3) {
                        c0399a.getClass();
                        bVar2.f(rect3);
                        if (z0.b.c(i10, rect4, rect3)) {
                            if (z0.b.c(i10, rect4, rect2) || z0.b.a(i10, rect4, rect3, rect2)) {
                                rect2.set(rect3);
                                bVar = bVar2;
                            } else if (z0.b.a(i10, rect4, rect2, rect3)) {
                                int iD3 = z0.b.d(i10, rect4, rect3);
                                int iE2 = z0.b.e(i10, rect4, rect3);
                                i13 = (iE2 * iE2) + (iD3 * 13 * iD3);
                                iD2 = z0.b.d(i10, rect4, rect2);
                                iE = z0.b.e(i10, rect4, rect2);
                                if (i13 < (iE * iE) + (iD2 * 13 * iD2)) {
                                    rect2.set(rect3);
                                    bVar = bVar2;
                                }
                            }
                        }
                    }
                }
            }
            rect2 = new Rect(rect4);
            if (i10 != 17) {
                rect2.offset(rect4.width() + 1, 0);
            } else if (i10 != 33) {
                rect2.offset(0, rect4.height() + 1);
            } else if (i10 != 66) {
                rect2.offset(-(rect4.width() + 1), 0);
            } else {
                if (i10 == 130) {
                    throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
                }
                rect2.offset(0, -(rect4.height() + 1));
            }
            bVar4.getClass();
            iF = hVar.f();
            rect3 = new Rect();
            bVar = null;
            while (i12 < iF) {
                bVar2 = (u0.b) hVar.g(i12);
                if (bVar2 == bVar3) {
                    c0399a.getClass();
                    bVar2.f(rect3);
                    if (z0.b.c(i10, rect4, rect3)) {
                        if (z0.b.c(i10, rect4, rect2)) {
                            rect2.set(rect3);
                            bVar = bVar2;
                        } else if (z0.b.a(i10, rect4, rect2, rect3)) {
                            int iD4 = z0.b.d(i10, rect4, rect3);
                            int iE3 = z0.b.e(i10, rect4, rect3);
                            i13 = (iE3 * iE3) + (iD4 * 13 * iD4);
                            iD2 = z0.b.d(i10, rect4, rect2);
                            iE = z0.b.e(i10, rect4, rect2);
                            if (i13 < (iE * iE) + (iD2 * 13 * iD2)) {
                                rect2.set(rect3);
                                bVar = bVar2;
                            }
                        }
                    }
                }
            }
        }
        u0.b bVar5 = bVar;
        if (bVar5 == null) {
            iD = Integer.MIN_VALUE;
        } else {
            if (hVar.f34884a) {
                i.a(hVar);
            }
            int i19 = hVar.f34887d;
            int i20 = 0;
            while (true) {
                if (i20 >= i19) {
                    i11 = -1;
                    break;
                }
                if (hVar.f34886c[i20] == bVar5) {
                    i11 = i20;
                    break;
                }
                i20++;
            }
            iD = hVar.d(i11);
        }
        return q(iD);
    }

    public final u0.b n(int i10) {
        if (i10 != -1) {
            return k(i10);
        }
        Chip chip = this.f37232i;
        AccessibilityNodeInfo accessibilityNodeInfoObtain = AccessibilityNodeInfo.obtain(chip);
        u0.b bVar = new u0.b(accessibilityNodeInfoObtain);
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        chip.onInitializeAccessibilityNodeInfo(accessibilityNodeInfoObtain);
        ArrayList arrayList = new ArrayList();
        l(arrayList);
        if (accessibilityNodeInfoObtain.getChildCount() > 0 && arrayList.size() > 0) {
            throw new RuntimeException("Views cannot have both real and virtual children");
        }
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            bVar.f34539a.addChild(chip, ((Integer) arrayList.get(i11)).intValue());
        }
        return bVar;
    }

    public abstract void o(int i10, u0.b bVar);

    public abstract void p(int i10, boolean z10);

    public final boolean q(int i10) {
        int i11;
        Chip chip = this.f37232i;
        if ((!chip.isFocused() && !chip.requestFocus()) || (i11 = this.f37234l) == i10) {
            return false;
        }
        if (i11 != Integer.MIN_VALUE) {
            j(i11);
        }
        if (i10 == Integer.MIN_VALUE) {
            return false;
        }
        this.f37234l = i10;
        p(i10, true);
        r(i10, 8);
        return true;
    }

    public final void r(int i10, int i11) {
        View view;
        ViewParent parent;
        AccessibilityEvent accessibilityEventObtain;
        if (i10 == Integer.MIN_VALUE || !this.f37231h.isEnabled() || (parent = (view = this.f37232i).getParent()) == null) {
            return;
        }
        if (i10 != -1) {
            accessibilityEventObtain = AccessibilityEvent.obtain(i11);
            u0.b bVarN = n(i10);
            accessibilityEventObtain.getText().add(bVarN.g());
            AccessibilityNodeInfo accessibilityNodeInfo = bVarN.f34539a;
            accessibilityEventObtain.setContentDescription(accessibilityNodeInfo.getContentDescription());
            accessibilityEventObtain.setScrollable(accessibilityNodeInfo.isScrollable());
            accessibilityEventObtain.setPassword(accessibilityNodeInfo.isPassword());
            accessibilityEventObtain.setEnabled(accessibilityNodeInfo.isEnabled());
            accessibilityEventObtain.setChecked(accessibilityNodeInfo.isChecked());
            if (accessibilityEventObtain.getText().isEmpty() && accessibilityEventObtain.getContentDescription() == null) {
                throw new RuntimeException("Callbacks must add text or a content description in populateEventForVirtualViewId()");
            }
            accessibilityEventObtain.setClassName(accessibilityNodeInfo.getClassName());
            accessibilityEventObtain.setSource(view, i10);
            accessibilityEventObtain.setPackageName(view.getContext().getPackageName());
        } else {
            accessibilityEventObtain = AccessibilityEvent.obtain(i11);
            view.onInitializeAccessibilityEvent(accessibilityEventObtain);
        }
        parent.requestSendAccessibilityEvent(view, accessibilityEventObtain);
    }
}
