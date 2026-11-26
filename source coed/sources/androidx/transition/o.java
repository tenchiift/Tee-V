package androidx.transition;

import android.annotation.SuppressLint;
import android.view.View;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @SuppressLint({"UnknownNullness"})
    public final View f4161b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f4160a = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList<g> f4162c = new ArrayList<>();

    @Deprecated
    public o() {
    }

    public o(View view) {
        this.f4161b = view;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof o)) {
            return false;
        }
        o oVar = (o) obj;
        return this.f4161b == oVar.f4161b && this.f4160a.equals(oVar.f4160a);
    }

    public final int hashCode() {
        return this.f4160a.hashCode() + (this.f4161b.hashCode() * 31);
    }

    public final String toString() {
        StringBuilder sbF = androidx.appcompat.app.t.f("TransitionValues@" + Integer.toHexString(hashCode()) + ":\n", "    view = ");
        sbF.append(this.f4161b);
        sbF.append("\n");
        String strD = a9.a.d(sbF.toString(), "    values:");
        HashMap map = this.f4160a;
        for (String str : map.keySet()) {
            strD = strD + "    " + str + ": " + map.get(str) + "\n";
        }
        return strD;
    }
}
