package g4;

import b5.r;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f23114a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final UUID f23115b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final h4.a.b f23116c;

    public b(String str, UUID uuid, h4.a.b bVar) {
        str.getClass();
        this.f23114a = str;
        this.f23115b = uuid;
        this.f23116c = bVar;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof b)) {
            return false;
        }
        if (obj == this) {
            return true;
        }
        b bVar = (b) obj;
        return this.f23114a.equals(bVar.f23114a) && r.a(this.f23115b, bVar.f23115b) && r.a(this.f23116c, bVar.f23116c);
    }

    public final int hashCode() {
        int iHashCode = this.f23114a.hashCode() * 37;
        UUID uuid = this.f23115b;
        int iHashCode2 = (iHashCode + (uuid != null ? uuid.hashCode() : 0)) * 37;
        h4.a.b bVar = this.f23116c;
        return iHashCode2 + (bVar != null ? bVar.hashCode() : 0);
    }
}
