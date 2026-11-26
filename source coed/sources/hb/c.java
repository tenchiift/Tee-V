package hb;

/* JADX INFO: loaded from: classes3.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f23961a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final db.b f23962b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f23963c;

    public c(int i10, db.b bVar) {
        this.f23961a = i10;
        this.f23962b = bVar;
    }

    public final boolean a() {
        int i10 = this.f23963c;
        if (i10 == 0) {
            return false;
        }
        if (i10 > 0) {
            this.f23963c = i10 - 1;
        } else {
            this.f23963c = i10 + 1;
        }
        return true;
    }

    public final boolean b() {
        return this.f23963c != 0;
    }

    public final boolean c() {
        if (!b()) {
            return true;
        }
        db.b bVar = this.f23962b;
        if (bVar.f21671i) {
            return false;
        }
        if (bVar.m()) {
            if (!bVar.j() || this.f23963c >= 0) {
                return bVar.i() && this.f23963c > 0;
            }
            return true;
        }
        if (!bVar.i() || this.f23963c >= 0) {
            return bVar.j() && this.f23963c > 0;
        }
        return true;
    }
}
