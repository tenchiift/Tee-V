package j$.util.concurrent;

/* JADX INFO: loaded from: classes2.dex */
public class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public l[] f24894a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public l f24895b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public o f24896c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public o f24897d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24898e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f24899f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f24900g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f24901h;

    public p(l[] lVarArr, int i10, int i11, int i12) {
        this.f24894a = lVarArr;
        this.f24901h = i10;
        this.f24898e = i11;
        this.f24899f = i11;
        this.f24900g = i12;
    }

    /* JADX WARN: Code duplicated, block: B:36:0x0063  */
    /* JADX WARN: Code duplicated, block: B:38:0x006c A[LOOP:1: B:34:0x005f->B:38:0x006c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:57:0x0097 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:58:0x0084 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:59:0x008d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:60:0x005f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:61:0x009e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x0006 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x0082 A[EDGE_INSN: B:70:0x0082->B:39:0x0082 BREAK  A[LOOP:1: B:34:0x005f->B:38:0x006c], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:71:0x0082 A[EDGE_INSN: B:71:0x0082->B:39:0x0082 BREAK  A[LOOP:1: B:34:0x005f->B:38:0x006c], SYNTHETIC] */
    public final l a() {
        l[] lVarArr;
        int length;
        int i10;
        o oVar;
        int i11;
        int i12;
        int i13;
        int i14;
        l lVar = this.f24895b;
        if (lVar != null) {
            lVar = lVar.f24889d;
        }
        while (lVar == null) {
            if (this.f24899f >= this.f24900g || (lVarArr = this.f24894a) == null || (length = lVarArr.length) <= (i10 = this.f24898e) || i10 < 0) {
                this.f24895b = null;
                return null;
            }
            l lVarK = ConcurrentHashMap.k(lVarArr, i10);
            if (lVarK == null || lVarK.f24886a >= 0) {
                lVar = lVarK;
                if (this.f24896c != null) {
                    while (true) {
                        oVar = this.f24896c;
                        if (oVar != null) {
                            break;
                        }
                        int i15 = this.f24898e;
                        i12 = oVar.f24890a;
                        i13 = i15 + i12;
                        this.f24898e = i13;
                        if (i13 >= length) {
                            break;
                        }
                        this.f24898e = oVar.f24891b;
                        this.f24894a = oVar.f24892c;
                        oVar.f24892c = null;
                        o oVar2 = oVar.f24893d;
                        oVar.f24893d = this.f24897d;
                        this.f24896c = oVar2;
                        this.f24897d = oVar;
                        length = i12;
                    }
                    if (oVar == null) {
                        i11 = this.f24898e + this.f24901h;
                        this.f24898e = i11;
                        if (i11 >= length) {
                            int i16 = this.f24899f + 1;
                            this.f24899f = i16;
                            this.f24898e = i16;
                        }
                    }
                } else {
                    i14 = i10 + this.f24901h;
                    this.f24898e = i14;
                    if (i14 >= length) {
                        int i17 = this.f24899f + 1;
                        this.f24899f = i17;
                        this.f24898e = i17;
                    }
                }
            } else if (lVarK instanceof g) {
                this.f24894a = ((g) lVarK).f24880e;
                o oVar3 = this.f24897d;
                if (oVar3 != null) {
                    this.f24897d = oVar3.f24893d;
                } else {
                    oVar3 = new o();
                }
                oVar3.f24892c = lVarArr;
                oVar3.f24890a = length;
                oVar3.f24891b = i10;
                oVar3.f24893d = this.f24896c;
                this.f24896c = oVar3;
                lVar = null;
            } else {
                lVar = lVarK instanceof q ? ((q) lVarK).f24905f : null;
                if (this.f24896c != null) {
                    while (true) {
                        oVar = this.f24896c;
                        if (oVar != null) {
                            break;
                            break;
                        }
                        int i18 = this.f24898e;
                        i12 = oVar.f24890a;
                        i13 = i18 + i12;
                        this.f24898e = i13;
                        if (i13 >= length) {
                            break;
                            break;
                        }
                        this.f24898e = oVar.f24891b;
                        this.f24894a = oVar.f24892c;
                        oVar.f24892c = null;
                        o oVar4 = oVar.f24893d;
                        oVar.f24893d = this.f24897d;
                        this.f24896c = oVar4;
                        this.f24897d = oVar;
                        length = i12;
                    }
                    if (oVar == null) {
                        i11 = this.f24898e + this.f24901h;
                        this.f24898e = i11;
                        if (i11 >= length) {
                            int i19 = this.f24899f + 1;
                            this.f24899f = i19;
                            this.f24898e = i19;
                        }
                    }
                } else {
                    i14 = i10 + this.f24901h;
                    this.f24898e = i14;
                    if (i14 >= length) {
                        int i110 = this.f24899f + 1;
                        this.f24899f = i110;
                        this.f24898e = i110;
                    }
                }
            }
        }
        this.f24895b = lVar;
        return lVar;
    }
}
