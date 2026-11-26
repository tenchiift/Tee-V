package b0;

/* JADX INFO: loaded from: classes.dex */
public abstract class p implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4390a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public a0.h f4391b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public m f4392c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a0.h.a f4393d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f4394e = new g(this);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4395f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f4396g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final f f4397h = new f(this);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final f f4398i = new f(this);
    public a j = a.f4399a;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f4399a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f4400b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ a[] f4401c;

        static {
            a aVar = new a("NONE", 0);
            f4399a = aVar;
            a aVar2 = new a("START", 1);
            a aVar3 = new a("END", 2);
            a aVar4 = new a("CENTER", 3);
            f4400b = aVar4;
            f4401c = new a[]{aVar, aVar2, aVar3, aVar4};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f4401c.clone();
        }
    }

    public p(a0.h hVar) {
        this.f4391b = hVar;
    }

    public static void b(f fVar, f fVar2, int i10) {
        fVar.f4367l.add(fVar2);
        fVar.f4362f = i10;
        fVar2.f4366k.add(fVar);
    }

    public static f h(a0.e eVar) {
        a0.e eVar2 = eVar.f32f;
        if (eVar2 == null) {
            return null;
        }
        a0.h hVar = eVar2.f30d;
        int iOrdinal = eVar2.f31e.ordinal();
        if (iOrdinal == 1) {
            return hVar.f53d.f4397h;
        }
        if (iOrdinal == 2) {
            return hVar.f55e.f4397h;
        }
        if (iOrdinal == 3) {
            return hVar.f53d.f4398i;
        }
        if (iOrdinal == 4) {
            return hVar.f55e.f4398i;
        }
        if (iOrdinal != 5) {
            return null;
        }
        return hVar.f55e.f4382k;
    }

    public static f i(a0.e eVar, int i10) {
        a0.e eVar2 = eVar.f32f;
        if (eVar2 == null) {
            return null;
        }
        a0.h hVar = eVar2.f30d;
        p pVar = i10 == 0 ? hVar.f53d : hVar.f55e;
        int iOrdinal = eVar2.f31e.ordinal();
        if (iOrdinal == 1 || iOrdinal == 2) {
            return pVar.f4397h;
        }
        if (iOrdinal == 3 || iOrdinal == 4) {
            return pVar.f4398i;
        }
        return null;
    }

    @Override // b0.d
    public void a(d dVar) {
    }

    public final void c(f fVar, f fVar2, int i10, g gVar) {
        fVar.f4367l.add(fVar2);
        fVar.f4367l.add(this.f4394e);
        fVar.f4364h = i10;
        fVar.f4365i = gVar;
        fVar2.f4366k.add(fVar);
        gVar.f4366k.add(fVar);
    }

    public abstract void d();

    public abstract void e();

    public abstract void f();

    public final int g(int i10, int i11) {
        if (i11 == 0) {
            a0.h hVar = this.f4391b;
            int i12 = hVar.f82v;
            int iMax = Math.max(hVar.u, i10);
            if (i12 > 0) {
                iMax = Math.min(i12, i10);
            }
            if (iMax != i10) {
                return iMax;
            }
        } else {
            a0.h hVar2 = this.f4391b;
            int i13 = hVar2.f85y;
            int iMax2 = Math.max(hVar2.f84x, i10);
            if (i13 > 0) {
                iMax2 = Math.min(i13, i10);
            }
            if (iMax2 != i10) {
                return iMax2;
            }
        }
        return i10;
    }

    public long j() {
        g gVar = this.f4394e;
        if (gVar.j) {
            return gVar.f4363g;
        }
        return 0L;
    }

    public abstract boolean k();

    /* JADX WARN: Code duplicated, block: B:29:0x0056 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:30:0x0058  */
    /* JADX WARN: Code duplicated, block: B:33:0x0060  */
    /* JADX WARN: Code duplicated, block: B:35:0x0064  */
    /* JADX WARN: Code duplicated, block: B:36:0x006b  */
    public final void l(a0.e eVar, a0.e eVar2, int i10) {
        g gVar;
        float f10;
        int i11;
        f fVarH = h(eVar);
        f fVarH2 = h(eVar2);
        if (fVarH.j && fVarH2.j) {
            int iE = eVar.e() + fVarH.f4363g;
            int iE2 = fVarH2.f4363g - eVar2.e();
            int i12 = iE2 - iE;
            g gVar2 = this.f4394e;
            if (!gVar2.j) {
                a0.h.a aVar = this.f4393d;
                a0.h.a aVar2 = a0.h.a.f89c;
                if (aVar == aVar2) {
                    int i13 = this.f4390a;
                    if (i13 == 0) {
                        gVar2.d(g(i12, i10));
                    } else if (i13 == 1) {
                        gVar2.d(Math.min(g(gVar2.f4377m, i10), i12));
                    } else if (i13 == 2) {
                        a0.h hVar = this.f4391b;
                        a0.h hVar2 = hVar.V;
                        if (hVar2 != null) {
                            g gVar3 = (i10 == 0 ? hVar2.f53d : hVar2.f55e).f4394e;
                            if (gVar3.j) {
                                gVar2.d(g((int) ((gVar3.f4363g * (i10 == 0 ? hVar.f83w : hVar.f86z)) + 0.5f), i10));
                            }
                        }
                    } else if (i13 == 3) {
                        a0.h hVar3 = this.f4391b;
                        p pVar = hVar3.f53d;
                        if (pVar.f4393d == aVar2 && pVar.f4390a == 3) {
                            n nVar = hVar3.f55e;
                            if (nVar.f4393d != aVar2 || nVar.f4390a != 3) {
                                if (i10 == 0) {
                                    pVar = hVar3.f55e;
                                }
                                gVar = pVar.f4394e;
                                if (gVar.j) {
                                    f10 = hVar3.Y;
                                    if (i10 == 1) {
                                        i11 = (int) ((gVar.f4363g / f10) + 0.5f);
                                    } else {
                                        i11 = (int) ((f10 * gVar.f4363g) + 0.5f);
                                    }
                                    gVar2.d(i11);
                                }
                            }
                        } else {
                            if (i10 == 0) {
                                pVar = hVar3.f55e;
                            }
                            gVar = pVar.f4394e;
                            if (gVar.j) {
                                f10 = hVar3.Y;
                                if (i10 == 1) {
                                    i11 = (int) ((gVar.f4363g / f10) + 0.5f);
                                } else {
                                    i11 = (int) ((f10 * gVar.f4363g) + 0.5f);
                                }
                                gVar2.d(i11);
                            }
                        }
                    }
                }
            }
            if (gVar2.j) {
                int i14 = gVar2.f4363g;
                f fVar = this.f4398i;
                f fVar2 = this.f4397h;
                if (i14 == i12) {
                    fVar2.d(iE);
                    fVar.d(iE2);
                    return;
                }
                float f11 = i10 == 0 ? this.f4391b.f58f0 : this.f4391b.f60g0;
                if (fVarH == fVarH2) {
                    iE = fVarH.f4363g;
                    iE2 = fVarH2.f4363g;
                    f11 = 0.5f;
                }
                fVar2.d((int) ((((iE2 - iE) - i14) * f11) + iE + 0.5f));
                fVar.d(fVar2.f4363g + gVar2.f4363g);
            }
        }
    }
}
