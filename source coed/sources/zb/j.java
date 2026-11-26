package zb;

/* JADX INFO: loaded from: classes3.dex */
public final class j extends h {
    @Override // zb.h
    public final int a() {
        return this.f37457b.length();
    }

    @Override // zb.h
    public final void b(a aVar) {
        int i10;
        String str = this.f37457b;
        int length = str.length();
        int i11 = 0;
        while (true) {
            i10 = i11 + 2;
            if (i10 >= length) {
                break;
            }
            int i12 = i11 + 3;
            aVar.a(Integer.parseInt(str.substring(i11, i12)), 10);
            i11 = i12;
        }
        if (i11 < length) {
            int i13 = length - i11;
            if (i13 == 1) {
                aVar.a(Integer.parseInt(str.substring(i11, i11 + 1)), 4);
            } else if (i13 == 2) {
                aVar.a(Integer.parseInt(str.substring(i11, i10)), 7);
            }
        }
    }
}
