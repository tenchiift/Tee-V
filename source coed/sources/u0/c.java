package u0;

import android.os.Build;
import android.os.Bundle;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityNodeProvider;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AccessibilityNodeProvider f34558a;

    public static class a extends AccessibilityNodeProvider {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c f34559a;

        public a(c cVar) {
            this.f34559a = cVar;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public final AccessibilityNodeInfo createAccessibilityNodeInfo(int i10) {
            u0.b bVarA = this.f34559a.a(i10);
            if (bVarA == null) {
                return null;
            }
            return bVarA.f34539a;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public final List<AccessibilityNodeInfo> findAccessibilityNodeInfosByText(String str, int i10) {
            this.f34559a.getClass();
            return null;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public final AccessibilityNodeInfo findFocus(int i10) {
            u0.b bVarB = this.f34559a.b(i10);
            if (bVarB == null) {
                return null;
            }
            return bVarB.f34539a;
        }

        @Override // android.view.accessibility.AccessibilityNodeProvider
        public final boolean performAction(int i10, int i11, Bundle bundle) {
            return this.f34559a.c(i10, i11, bundle);
        }
    }

    public static class b extends a {
        @Override // android.view.accessibility.AccessibilityNodeProvider
        public final void addExtraDataToAccessibilityNodeInfo(int i10, AccessibilityNodeInfo accessibilityNodeInfo, String str, Bundle bundle) {
            this.f34559a.getClass();
        }
    }

    public c() {
        if (Build.VERSION.SDK_INT >= 26) {
            this.f34558a = new b(this);
        } else {
            this.f34558a = new a(this);
        }
    }

    public c(AccessibilityNodeProvider accessibilityNodeProvider) {
        this.f34558a = accessibilityNodeProvider;
    }

    public u0.b a(int i10) {
        return null;
    }

    public u0.b b(int i10) {
        return null;
    }

    public boolean c(int i10, int i11, Bundle bundle) {
        return false;
    }
}
