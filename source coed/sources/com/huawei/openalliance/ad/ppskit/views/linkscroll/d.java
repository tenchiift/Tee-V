package com.huawei.openalliance.ad.ppskit.views.linkscroll;

import android.view.View;
import android.view.ViewParent;

/* JADX INFO: loaded from: classes3.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f19756a = "LinkScrollUtils";

    public static void a(ViewParent viewParent, View view) {
        if (viewParent instanceof b) {
            ((b) viewParent).a(view);
        }
    }

    public static void a(ViewParent viewParent, View view, int i10, int i11, int i12, int i13) {
        if (viewParent instanceof b) {
            ((b) viewParent).a(view, i10, i11, i12, i13);
        }
    }

    public static void a(ViewParent viewParent, View view, int i10, int i11, int[] iArr) {
        if (viewParent instanceof b) {
            ((b) viewParent).a(view, i10, i11, iArr);
        }
    }

    public static boolean a(ViewParent viewParent, View view, float f10, float f11) {
        if (viewParent instanceof b) {
            return ((b) viewParent).a(view, f10, f11);
        }
        return false;
    }

    public static boolean a(ViewParent viewParent, View view, float f10, float f11, boolean z10) {
        if (viewParent instanceof b) {
            return ((b) viewParent).a(view, f10, f11, z10);
        }
        return false;
    }

    public static boolean a(ViewParent viewParent, View view, View view2, int i10) {
        if (viewParent instanceof b) {
            return ((b) viewParent).a(view, view2, i10);
        }
        return false;
    }

    public static void b(ViewParent viewParent, View view, View view2, int i10) {
        if (viewParent instanceof b) {
            ((b) viewParent).b(view, view2, i10);
        }
    }
}
