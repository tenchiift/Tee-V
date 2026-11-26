package j$.util.concurrent;

import java.util.concurrent.locks.LockSupport;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends l {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final j$.sun.misc.a f24902h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final long f24903i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public r f24904e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile r f24905f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public volatile Thread f24906g;
    volatile int lockState;

    static {
        j$.sun.misc.a aVar = j$.sun.misc.a.f24594b;
        f24902h = aVar;
        f24903i = aVar.h(q.class, "lockState");
    }

    /* JADX WARN: Code duplicated, block: B:25:0x004b A[PHI: r7
      0x004b: PHI (r7v3 java.lang.Class<?>) = (r7v2 java.lang.Class<?>), (r7v4 java.lang.Class<?>) binds: [B:24:0x0049, B:16:0x0033] A[DONT_GENERATE, DONT_INLINE]] */
    public q(r rVar) {
        int i10;
        super(-2, null, null);
        this.f24905f = rVar;
        r rVar2 = null;
        while (rVar != null) {
            r rVar3 = (r) rVar.f24889d;
            rVar.f24909g = null;
            rVar.f24908f = null;
            if (rVar2 == null) {
                rVar.f24907e = null;
                rVar.f24911i = false;
            } else {
                Object obj = rVar.f24887b;
                int i11 = rVar.f24886a;
                r rVar4 = rVar2;
                Class<?> clsC = null;
                while (true) {
                    Object obj2 = rVar4.f24887b;
                    int i12 = rVar4.f24886a;
                    if (i12 > i11) {
                        i10 = -1;
                    } else if (i12 < i11) {
                        i10 = 1;
                    } else if (clsC == null && (clsC = ConcurrentHashMap.c(obj)) == null) {
                        i10 = i(obj, obj2);
                    } else {
                        int i13 = ConcurrentHashMap.f24856g;
                        int iCompareTo = (obj2 == null || obj2.getClass() != clsC) ? 0 : ((Comparable) obj).compareTo(obj2);
                        if (iCompareTo == 0) {
                            i10 = i(obj, obj2);
                        } else {
                            i10 = iCompareTo;
                        }
                    }
                    r rVar5 = i10 <= 0 ? rVar4.f24908f : rVar4.f24909g;
                    if (rVar5 == null) {
                        break;
                    } else {
                        rVar4 = rVar5;
                    }
                }
                rVar.f24907e = rVar4;
                if (i10 <= 0) {
                    rVar4.f24908f = rVar;
                } else {
                    rVar4.f24909g = rVar;
                }
                rVar = c(rVar2, rVar);
            }
            rVar2 = rVar;
            rVar = rVar3;
        }
        this.f24904e = rVar2;
    }

    public static r b(r rVar, r rVar2) {
        while (rVar2 != null && rVar2 != rVar) {
            r rVar3 = rVar2.f24907e;
            if (rVar3 == null) {
                rVar2.f24911i = false;
                return rVar2;
            }
            if (rVar2.f24911i) {
                rVar2.f24911i = false;
                return rVar;
            }
            r rVar4 = rVar3.f24908f;
            if (rVar4 == rVar2) {
                r rVar5 = rVar3.f24909g;
                if (rVar5 != null && rVar5.f24911i) {
                    rVar5.f24911i = false;
                    rVar3.f24911i = true;
                    rVar = g(rVar, rVar3);
                    rVar3 = rVar2.f24907e;
                    rVar5 = rVar3 == null ? null : rVar3.f24909g;
                }
                if (rVar5 != null) {
                    r rVar6 = rVar5.f24908f;
                    r rVar7 = rVar5.f24909g;
                    if ((rVar7 == null || !rVar7.f24911i) && (rVar6 == null || !rVar6.f24911i)) {
                        rVar5.f24911i = true;
                    } else {
                        if (rVar7 == null || !rVar7.f24911i) {
                            if (rVar6 != null) {
                                rVar6.f24911i = false;
                            }
                            rVar5.f24911i = true;
                            rVar = h(rVar, rVar5);
                            rVar3 = rVar2.f24907e;
                            rVar5 = rVar3 != null ? rVar3.f24909g : null;
                        }
                        if (rVar5 != null) {
                            rVar5.f24911i = rVar3 == null ? false : rVar3.f24911i;
                            r rVar8 = rVar5.f24909g;
                            if (rVar8 != null) {
                                rVar8.f24911i = false;
                            }
                        }
                        if (rVar3 != null) {
                            rVar3.f24911i = false;
                            rVar = g(rVar, rVar3);
                        }
                        rVar2 = rVar;
                    }
                }
                rVar2 = rVar3;
            } else {
                if (rVar4 != null && rVar4.f24911i) {
                    rVar4.f24911i = false;
                    rVar3.f24911i = true;
                    rVar = h(rVar, rVar3);
                    rVar3 = rVar2.f24907e;
                    rVar4 = rVar3 == null ? null : rVar3.f24908f;
                }
                if (rVar4 != null) {
                    r rVar9 = rVar4.f24908f;
                    r rVar10 = rVar4.f24909g;
                    if ((rVar9 == null || !rVar9.f24911i) && (rVar10 == null || !rVar10.f24911i)) {
                        rVar4.f24911i = true;
                    } else {
                        if (rVar9 == null || !rVar9.f24911i) {
                            if (rVar10 != null) {
                                rVar10.f24911i = false;
                            }
                            rVar4.f24911i = true;
                            rVar = g(rVar, rVar4);
                            rVar3 = rVar2.f24907e;
                            rVar4 = rVar3 != null ? rVar3.f24908f : null;
                        }
                        if (rVar4 != null) {
                            rVar4.f24911i = rVar3 == null ? false : rVar3.f24911i;
                            r rVar11 = rVar4.f24908f;
                            if (rVar11 != null) {
                                rVar11.f24911i = false;
                            }
                        }
                        if (rVar3 != null) {
                            rVar3.f24911i = false;
                            rVar = h(rVar, rVar3);
                        }
                        rVar2 = rVar;
                    }
                }
                rVar2 = rVar3;
            }
        }
        return rVar;
    }

    public static r c(r rVar, r rVar2) {
        r rVar3;
        rVar2.f24911i = true;
        while (true) {
            r rVar4 = rVar2.f24907e;
            if (rVar4 == null) {
                rVar2.f24911i = false;
                return rVar2;
            }
            if (!rVar4.f24911i || (rVar3 = rVar4.f24907e) == null) {
                return rVar;
            }
            r rVar5 = rVar3.f24908f;
            if (rVar4 == rVar5) {
                r rVar6 = rVar3.f24909g;
                if (rVar6 == null || !rVar6.f24911i) {
                    if (rVar2 == rVar4.f24909g) {
                        rVar = g(rVar, rVar4);
                        r rVar7 = rVar4.f24907e;
                        rVar3 = rVar7 == null ? null : rVar7.f24907e;
                        rVar4 = rVar7;
                        rVar2 = rVar4;
                    }
                    if (rVar4 != null) {
                        rVar4.f24911i = false;
                        if (rVar3 != null) {
                            rVar3.f24911i = true;
                            rVar = h(rVar, rVar3);
                        }
                    }
                } else {
                    rVar6.f24911i = false;
                    rVar4.f24911i = false;
                    rVar3.f24911i = true;
                    rVar2 = rVar3;
                }
            } else if (rVar5 == null || !rVar5.f24911i) {
                if (rVar2 == rVar4.f24908f) {
                    rVar = h(rVar, rVar4);
                    r rVar8 = rVar4.f24907e;
                    rVar3 = rVar8 == null ? null : rVar8.f24907e;
                    rVar4 = rVar8;
                    rVar2 = rVar4;
                }
                if (rVar4 != null) {
                    rVar4.f24911i = false;
                    if (rVar3 != null) {
                        rVar3.f24911i = true;
                        rVar = g(rVar, rVar3);
                    }
                }
            } else {
                rVar5.f24911i = false;
                rVar4.f24911i = false;
                rVar3.f24911i = true;
                rVar2 = rVar3;
            }
        }
    }

    public static r g(r rVar, r rVar2) {
        r rVar3;
        if (rVar2 != null && (rVar3 = rVar2.f24909g) != null) {
            r rVar4 = rVar3.f24908f;
            rVar2.f24909g = rVar4;
            if (rVar4 != null) {
                rVar4.f24907e = rVar2;
            }
            r rVar5 = rVar2.f24907e;
            rVar3.f24907e = rVar5;
            if (rVar5 == null) {
                rVar3.f24911i = false;
                rVar = rVar3;
            } else if (rVar5.f24908f == rVar2) {
                rVar5.f24908f = rVar3;
            } else {
                rVar5.f24909g = rVar3;
            }
            rVar3.f24908f = rVar2;
            rVar2.f24907e = rVar3;
        }
        return rVar;
    }

    public static r h(r rVar, r rVar2) {
        r rVar3;
        if (rVar2 != null && (rVar3 = rVar2.f24908f) != null) {
            r rVar4 = rVar3.f24909g;
            rVar2.f24908f = rVar4;
            if (rVar4 != null) {
                rVar4.f24907e = rVar2;
            }
            r rVar5 = rVar2.f24907e;
            rVar3.f24907e = rVar5;
            if (rVar5 == null) {
                rVar3.f24911i = false;
                rVar = rVar3;
            } else if (rVar5.f24909g == rVar2) {
                rVar5.f24909g = rVar3;
            } else {
                rVar5.f24908f = rVar3;
            }
            rVar3.f24909g = rVar2;
            rVar2.f24907e = rVar3;
        }
        return rVar;
    }

    public static int i(Object obj, Object obj2) {
        int iCompareTo;
        if (obj == null || obj2 == null || (iCompareTo = obj.getClass().getName().compareTo(obj2.getClass().getName())) == 0) {
            return System.identityHashCode(obj) <= System.identityHashCode(obj2) ? -1 : 1;
        }
        return iCompareTo;
    }

    @Override // j$.util.concurrent.l
    public final l a(int i10, Object obj) {
        Object obj2;
        Thread thread;
        l lVar = this.f24905f;
        while (true) {
            r rVarB = null;
            if (lVar == null) {
                return null;
            }
            int i11 = this.lockState;
            if ((i11 & 3) != 0) {
                if (lVar.f24886a == i10 && ((obj2 = lVar.f24887b) == obj || (obj2 != null && obj.equals(obj2)))) {
                    return lVar;
                }
                lVar = lVar.f24889d;
            } else if (f24902h.c(this, f24903i, i11, i11 + 4)) {
                try {
                    r rVar = this.f24904e;
                    if (rVar != null) {
                        rVarB = rVar.b(i10, obj, null);
                    }
                    return rVarB;
                } finally {
                    if (f24902h.e(this, f24903i) == 6 && (thread = this.f24906g) != null) {
                        LockSupport.unpark(thread);
                    }
                }
            }
        }
    }

    public final void d() {
        if (f24902h.c(this, f24903i, 0, 1)) {
            return;
        }
        boolean z10 = false;
        while (true) {
            int i10 = this.lockState;
            if ((i10 & (-3)) == 0) {
                if (f24902h.c(this, f24903i, i10, 1)) {
                    break;
                }
            } else if ((i10 & 2) == 0) {
                if (f24902h.c(this, f24903i, i10, i10 | 2)) {
                    this.f24906g = Thread.currentThread();
                    z10 = true;
                }
            } else if (z10) {
                LockSupport.park(this);
            }
        }
        if (z10) {
            this.f24906g = null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0050 A[PHI: r0
      0x0050: PHI (r0v4 java.lang.Class<?>) = (r0v3 java.lang.Class<?>), (r0v5 java.lang.Class<?>) binds: [B:27:0x004e, B:19:0x0038] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:29:0x0052  */
    public final r e(int i10, Object obj, Object obj2) {
        int i11;
        r rVar;
        r rVar2;
        r rVarB;
        r rVarB2;
        r rVar3 = this.f24904e;
        Class<?> clsC = null;
        boolean z10 = false;
        while (rVar3 != null) {
            int i12 = rVar3.f24886a;
            if (i12 > i10) {
                i11 = -1;
            } else if (i12 < i10) {
                i11 = 1;
            } else {
                Object obj3 = rVar3.f24887b;
                if (obj3 == obj || (obj3 != null && obj.equals(obj3))) {
                    return rVar3;
                }
                if (clsC == null && (clsC = ConcurrentHashMap.c(obj)) == null) {
                    if (!z10) {
                        rVar = rVar3.f24908f;
                        if (rVar == null) {
                        }
                        rVar2 = rVar3.f24909g;
                        if (rVar2 == null) {
                        }
                        z10 = true;
                    }
                    i11 = i(obj, obj3);
                } else {
                    int i13 = ConcurrentHashMap.f24856g;
                    int iCompareTo = (obj3 == null || obj3.getClass() != clsC) ? 0 : ((Comparable) obj).compareTo(obj3);
                    if (iCompareTo == 0) {
                        if (!z10) {
                            rVar = rVar3.f24908f;
                            if (rVar == null && (rVarB2 = rVar.b(i10, obj, clsC)) != null) {
                                return rVarB2;
                            }
                            rVar2 = rVar3.f24909g;
                            if (rVar2 == null && (rVarB = rVar2.b(i10, obj, clsC)) != null) {
                                return rVarB;
                            }
                            z10 = true;
                        }
                        i11 = i(obj, obj3);
                    } else {
                        i11 = iCompareTo;
                    }
                }
            }
            r rVar4 = i11 <= 0 ? rVar3.f24908f : rVar3.f24909g;
            if (rVar4 == null) {
                r rVar5 = this.f24905f;
                r rVar6 = new r(i10, obj, obj2, rVar5, rVar3);
                this.f24905f = rVar6;
                if (rVar5 != null) {
                    rVar5.f24910h = rVar6;
                }
                if (i11 <= 0) {
                    rVar3.f24908f = rVar6;
                } else {
                    rVar3.f24909g = rVar6;
                }
                if (!rVar3.f24911i) {
                    rVar6.f24911i = true;
                    return null;
                }
                d();
                try {
                    this.f24904e = c(this.f24904e, rVar6);
                    return null;
                } finally {
                    this.lockState = 0;
                }
            }
            rVar3 = rVar4;
        }
        r rVar7 = new r(i10, obj, obj2, null, null);
        this.f24904e = rVar7;
        this.f24905f = rVar7;
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:57:0x008e A[PHI: r0
      0x008e: PHI (r0v4 j$.util.concurrent.r) = (r0v3 j$.util.concurrent.r), (r0v12 j$.util.concurrent.r) binds: [B:55:0x008a, B:51:0x0083] A[DONT_GENERATE, DONT_INLINE]] */
    public final boolean f(r rVar) {
        r rVar2;
        r rVar3;
        r rVar4 = (r) rVar.f24889d;
        r rVar5 = rVar.f24910h;
        if (rVar5 == null) {
            this.f24905f = rVar4;
        } else {
            rVar5.f24889d = rVar4;
        }
        if (rVar4 != null) {
            rVar4.f24910h = rVar5;
        }
        if (this.f24905f == null) {
            this.f24904e = null;
            return true;
        }
        r rVarB = this.f24904e;
        if (rVarB == null || rVarB.f24909g == null || (rVar2 = rVarB.f24908f) == null || rVar2.f24908f == null) {
            return true;
        }
        d();
        try {
            r rVar6 = rVar.f24908f;
            r rVar7 = rVar.f24909g;
            if (rVar6 != null && rVar7 != null) {
                r rVar8 = rVar7;
                while (true) {
                    r rVar9 = rVar8.f24908f;
                    if (rVar9 == null) {
                        break;
                    }
                    rVar8 = rVar9;
                }
                boolean z10 = rVar8.f24911i;
                rVar8.f24911i = rVar.f24911i;
                rVar.f24911i = z10;
                r rVar10 = rVar8.f24909g;
                r rVar11 = rVar.f24907e;
                if (rVar8 == rVar7) {
                    rVar.f24907e = rVar8;
                    rVar8.f24909g = rVar;
                } else {
                    r rVar12 = rVar8.f24907e;
                    rVar.f24907e = rVar12;
                    if (rVar12 != null) {
                        if (rVar8 == rVar12.f24908f) {
                            rVar12.f24908f = rVar;
                        } else {
                            rVar12.f24909g = rVar;
                        }
                    }
                    rVar8.f24909g = rVar7;
                    rVar7.f24907e = rVar8;
                }
                rVar.f24908f = null;
                rVar.f24909g = rVar10;
                if (rVar10 != null) {
                    rVar10.f24907e = rVar;
                }
                rVar8.f24908f = rVar6;
                rVar6.f24907e = rVar8;
                rVar8.f24907e = rVar11;
                if (rVar11 == null) {
                    rVarB = rVar8;
                } else if (rVar == rVar11.f24908f) {
                    rVar11.f24908f = rVar8;
                } else {
                    rVar11.f24909g = rVar8;
                }
                if (rVar10 != null) {
                    rVar6 = rVar10;
                } else {
                    rVar6 = rVar;
                }
            } else if (rVar6 == null) {
                if (rVar7 != null) {
                    rVar6 = rVar7;
                } else {
                    rVar6 = rVar;
                }
            }
            if (rVar6 != rVar) {
                r rVar13 = rVar.f24907e;
                rVar6.f24907e = rVar13;
                if (rVar13 == null) {
                    rVarB = rVar6;
                } else if (rVar == rVar13.f24908f) {
                    rVar13.f24908f = rVar6;
                } else {
                    rVar13.f24909g = rVar6;
                }
                rVar.f24907e = null;
                rVar.f24909g = null;
                rVar.f24908f = null;
            }
            if (!rVar.f24911i) {
                rVarB = b(rVarB, rVar6);
            }
            this.f24904e = rVarB;
            if (rVar == rVar6 && (rVar3 = rVar.f24907e) != null) {
                if (rVar == rVar3.f24908f) {
                    rVar3.f24908f = null;
                } else if (rVar == rVar3.f24909g) {
                    rVar3.f24909g = null;
                }
                rVar.f24907e = null;
            }
            return false;
        } finally {
            this.lockState = 0;
        }
    }
}
