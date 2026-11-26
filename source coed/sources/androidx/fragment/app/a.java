package androidx.fragment.app;

import android.util.Log;
import androidx.appcompat.app.q;
import j1.u;
import java.io.PrintWriter;
import java.lang.reflect.Modifier;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class a extends g implements FragmentManager.l {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final FragmentManager f2783q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f2784r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f2785s;

    public a(FragmentManager fragmentManager) {
        fragmentManager.I();
        j1.h<?> hVar = fragmentManager.f2741v;
        if (hVar != null) {
            hVar.f25461b.getClassLoader();
        }
        this.f2855a = new ArrayList<>();
        this.f2868o = false;
        this.f2785s = -1;
        this.f2783q = fragmentManager;
    }

    @Override // androidx.fragment.app.FragmentManager.l
    public final boolean a(ArrayList<a> arrayList, ArrayList<Boolean> arrayList2) {
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "Run: " + this);
        }
        arrayList.add(this);
        arrayList2.add(Boolean.FALSE);
        if (!this.f2861g) {
            return true;
        }
        this.f2783q.f2725d.add(this);
        return true;
    }

    @Override // androidx.fragment.app.g
    public final void c(int i10, c cVar, String str, int i11) {
        String str2 = cVar.M;
        if (str2 != null) {
            k1.b.c(cVar, str2);
        }
        Class<?> cls = cVar.getClass();
        int modifiers = cls.getModifiers();
        if (cls.isAnonymousClass() || !Modifier.isPublic(modifiers) || (cls.isMemberClass() && !Modifier.isStatic(modifiers))) {
            throw new IllegalStateException("Fragment " + cls.getCanonicalName() + " must be a public static class to be  properly recreated from instance state.");
        }
        if (str != null) {
            String str3 = cVar.f2827z;
            if (str3 != null && !str.equals(str3)) {
                StringBuilder sb2 = new StringBuilder("Can't change tag of fragment ");
                sb2.append(cVar);
                sb2.append(": was ");
                throw new IllegalStateException(q.c(sb2, cVar.f2827z, " now ", str));
            }
            cVar.f2827z = str;
        }
        if (i10 != 0) {
            if (i10 == -1) {
                throw new IllegalArgumentException("Can't add fragment " + cVar + " with tag " + str + " to container view with no id");
            }
            int i12 = cVar.f2825x;
            if (i12 != 0 && i12 != i10) {
                throw new IllegalStateException("Can't change container ID of fragment " + cVar + ": was " + cVar.f2825x + " now " + i10);
            }
            cVar.f2825x = i10;
            cVar.f2826y = i10;
        }
        b(new g.a(i11, cVar));
        cVar.f2822t = this.f2783q;
    }

    public final void e(int i10) {
        ArrayList<g.a> arrayList = this.f2855a;
        if (this.f2861g) {
            if (FragmentManager.L(2)) {
                Log.v("FragmentManager", "Bump nesting in " + this + " by " + i10);
            }
            int size = arrayList.size();
            for (int i11 = 0; i11 < size; i11++) {
                g.a aVar = arrayList.get(i11);
                c cVar = aVar.f2871b;
                if (cVar != null) {
                    cVar.f2821s += i10;
                    if (FragmentManager.L(2)) {
                        Log.v("FragmentManager", "Bump nesting of " + aVar.f2871b + " to " + aVar.f2871b.f2821s);
                    }
                }
            }
        }
    }

    public final int f(boolean z10) {
        if (this.f2784r) {
            throw new IllegalStateException("commit already called");
        }
        if (FragmentManager.L(2)) {
            Log.v("FragmentManager", "Commit: " + this);
            PrintWriter printWriter = new PrintWriter(new u());
            g("  ", printWriter, true);
            printWriter.close();
        }
        this.f2784r = true;
        boolean z11 = this.f2861g;
        FragmentManager fragmentManager = this.f2783q;
        if (z11) {
            this.f2785s = fragmentManager.j.getAndIncrement();
        } else {
            this.f2785s = -1;
        }
        fragmentManager.y(this, z10);
        return this.f2785s;
    }

    public final void g(String str, PrintWriter printWriter, boolean z10) {
        String str2;
        ArrayList<g.a> arrayList = this.f2855a;
        if (z10) {
            printWriter.print(str);
            printWriter.print("mName=");
            printWriter.print(this.f2862h);
            printWriter.print(" mIndex=");
            printWriter.print(this.f2785s);
            printWriter.print(" mCommitted=");
            printWriter.println(this.f2784r);
            if (this.f2860f != 0) {
                printWriter.print(str);
                printWriter.print("mTransition=#");
                printWriter.print(Integer.toHexString(this.f2860f));
            }
            if (this.f2856b != 0 || this.f2857c != 0) {
                printWriter.print(str);
                printWriter.print("mEnterAnim=#");
                printWriter.print(Integer.toHexString(this.f2856b));
                printWriter.print(" mExitAnim=#");
                printWriter.println(Integer.toHexString(this.f2857c));
            }
            if (this.f2858d != 0 || this.f2859e != 0) {
                printWriter.print(str);
                printWriter.print("mPopEnterAnim=#");
                printWriter.print(Integer.toHexString(this.f2858d));
                printWriter.print(" mPopExitAnim=#");
                printWriter.println(Integer.toHexString(this.f2859e));
            }
            if (this.f2863i != 0 || this.j != null) {
                printWriter.print(str);
                printWriter.print("mBreadCrumbTitleRes=#");
                printWriter.print(Integer.toHexString(this.f2863i));
                printWriter.print(" mBreadCrumbTitleText=");
                printWriter.println(this.j);
            }
            if (this.f2864k != 0 || this.f2865l != null) {
                printWriter.print(str);
                printWriter.print("mBreadCrumbShortTitleRes=#");
                printWriter.print(Integer.toHexString(this.f2864k));
                printWriter.print(" mBreadCrumbShortTitleText=");
                printWriter.println(this.f2865l);
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        printWriter.print(str);
        printWriter.println("Operations:");
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            g.a aVar = arrayList.get(i10);
            switch (aVar.f2870a) {
                case 0:
                    str2 = "NULL";
                    break;
                case 1:
                    str2 = "ADD";
                    break;
                case 2:
                    str2 = "REPLACE";
                    break;
                case 3:
                    str2 = "REMOVE";
                    break;
                case 4:
                    str2 = "HIDE";
                    break;
                case 5:
                    str2 = "SHOW";
                    break;
                case 6:
                    str2 = "DETACH";
                    break;
                case 7:
                    str2 = "ATTACH";
                    break;
                case 8:
                    str2 = "SET_PRIMARY_NAV";
                    break;
                case 9:
                    str2 = "UNSET_PRIMARY_NAV";
                    break;
                case 10:
                    str2 = "OP_SET_MAX_LIFECYCLE";
                    break;
                default:
                    str2 = "cmd=" + aVar.f2870a;
                    break;
            }
            printWriter.print(str);
            printWriter.print("  Op #");
            printWriter.print(i10);
            printWriter.print(": ");
            printWriter.print(str2);
            printWriter.print(" ");
            printWriter.println(aVar.f2871b);
            if (z10) {
                if (aVar.f2873d != 0 || aVar.f2874e != 0) {
                    printWriter.print(str);
                    printWriter.print("enterAnim=#");
                    printWriter.print(Integer.toHexString(aVar.f2873d));
                    printWriter.print(" exitAnim=#");
                    printWriter.println(Integer.toHexString(aVar.f2874e));
                }
                if (aVar.f2875f != 0 || aVar.f2876g != 0) {
                    printWriter.print(str);
                    printWriter.print("popEnterAnim=#");
                    printWriter.print(Integer.toHexString(aVar.f2875f));
                    printWriter.print(" popExitAnim=#");
                    printWriter.println(Integer.toHexString(aVar.f2876g));
                }
            }
        }
    }

    public final a h(c cVar) {
        FragmentManager fragmentManager = cVar.f2822t;
        if (fragmentManager == null || fragmentManager == this.f2783q) {
            b(new g.a(3, cVar));
            return this;
        }
        throw new IllegalStateException("Cannot remove Fragment attached to a different FragmentManager. Fragment " + cVar.toString() + " is already attached to a FragmentManager.");
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append("BackStackEntry{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        if (this.f2785s >= 0) {
            sb2.append(" #");
            sb2.append(this.f2785s);
        }
        if (this.f2862h != null) {
            sb2.append(" ");
            sb2.append(this.f2862h);
        }
        sb2.append("}");
        return sb2.toString();
    }
}
