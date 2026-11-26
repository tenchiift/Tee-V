package androidx.mediarouter.media;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Bundle f3437a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public v f3438b;

    public o(Bundle bundle) {
        this.f3437a = bundle;
    }

    public o(v vVar, boolean z10) {
        if (vVar == null) {
            throw new IllegalArgumentException("selector must not be null");
        }
        Bundle bundle = new Bundle();
        this.f3437a = bundle;
        this.f3438b = vVar;
        bundle.putBundle("selector", vVar.f3535a);
        bundle.putBoolean("activeScan", z10);
    }

    public final void a() {
        if (this.f3438b == null) {
            v vVarB = v.b(this.f3437a.getBundle("selector"));
            this.f3438b = vVarB;
            if (vVarB == null) {
                this.f3438b = v.f3534c;
            }
        }
    }

    public final boolean b() {
        return this.f3437a.getBoolean("activeScan");
    }

    public final boolean equals(Object obj) {
        if (obj instanceof o) {
            o oVar = (o) obj;
            a();
            v vVar = this.f3438b;
            oVar.a();
            if (vVar.equals(oVar.f3438b) && b() == oVar.b()) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        a();
        return (this.f3438b.hashCode() ^ (b() ? 1 : 0)) == true ? 1 : 0;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("DiscoveryRequest{ selector=");
        a();
        sb2.append(this.f3438b);
        sb2.append(", activeScan=");
        sb2.append(b());
        sb2.append(", isValid=");
        a();
        v vVar = this.f3438b;
        vVar.a();
        sb2.append(!vVar.f3536b.contains(null));
        sb2.append(" }");
        return sb2.toString();
    }
}
