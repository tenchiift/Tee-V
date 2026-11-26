package a0;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class p extends h {

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public ArrayList<h> f136r0 = new ArrayList<>();

    @Override // a0.h
    public void C() {
        this.f136r0.clear();
        super.C();
    }

    @Override // a0.h
    public final void F(y.c cVar) {
        super.F(cVar);
        int size = this.f136r0.size();
        for (int i10 = 0; i10 < size; i10++) {
            this.f136r0.get(i10).F(cVar);
        }
    }

    public void R() {
        ArrayList<h> arrayList = this.f136r0;
        if (arrayList == null) {
            return;
        }
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            h hVar = this.f136r0.get(i10);
            if (hVar instanceof p) {
                ((p) hVar).R();
            }
        }
    }
}
