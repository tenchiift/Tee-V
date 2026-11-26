package jh;

import ah.i5;
import com.huawei.hms.framework.common.NetworkUtil;
import java.util.Comparator;
import java.util.List;
import java.util.TreeSet;
import kg.f3;

/* JADX INFO: loaded from: classes4.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f25893a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f25894b;

    public static final class a implements Comparator<j> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ c0 f25895a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ String f25896b;

        public a(j jVar, c0 c0Var, String str) {
            this.f25895a = c0Var;
            this.f25896b = str;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:14:0x002b  */
        /* JADX WARN: Code duplicated, block: B:66:0x00ad  */
        /* JADX WARN: Code duplicated, block: B:71:0x00ba  */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        @Override // java.util.Comparator
        public final int compare(j jVar, j jVar2) {
            int iCompareToIgnoreCase;
            int iB;
            int i10;
            int i11;
            Integer num;
            j jVar3 = jVar;
            j jVar4 = jVar2;
            boolean z10 = kg.a.f26494a;
            int iB2 = 1;
            if (!this.f25895a.f25894b) {
                iCompareToIgnoreCase = 0;
            } else if (jVar3.h() && !jVar4.h()) {
                iCompareToIgnoreCase = -1;
            } else if (jVar3.h() || !jVar4.h()) {
                iCompareToIgnoreCase = 0;
            } else {
                iCompareToIgnoreCase = 1;
            }
            if (iCompareToIgnoreCase == 0) {
                int i12 = jVar3.f25969e;
                if (i12 != 0 && jVar4.f25969e == 0) {
                    iCompareToIgnoreCase = -1;
                } else if (i12 == 0 && jVar4.f25969e != 0) {
                    iCompareToIgnoreCase = 1;
                }
            }
            int i13 = NetworkUtil.UNAVAILABLE;
            if (iCompareToIgnoreCase == 0 && ((num = jVar3.f25966b.f29092b) != null || jVar4.f25966b.f29092b != null)) {
                int iIntValue = num != null ? num.intValue() : NetworkUtil.UNAVAILABLE;
                Integer num2 = jVar4.f25966b.f29092b;
                iCompareToIgnoreCase = kotlin.jvm.internal.l.b(iIntValue, num2 != null ? num2.intValue() : NetworkUtil.UNAVAILABLE);
            }
            if (iCompareToIgnoreCase == 0) {
                int i14 = jVar3.f25980q;
                int i15 = i14 != 1 ? i14 != 2 ? NetworkUtil.UNAVAILABLE : 2 : 1;
                int i16 = jVar4.f25980q;
                if (i16 == 1) {
                    i13 = 1;
                } else if (i16 == 2) {
                    i13 = 2;
                }
                iCompareToIgnoreCase = kotlin.jvm.internal.l.b(i15, i13);
            }
            if (iCompareToIgnoreCase == 0) {
                String str = this.f25896b;
                if (str != null) {
                    switch (str.hashCode()) {
                        case 96354:
                            if (!str.equals("abc")) {
                                iB2 = 0;
                            } else {
                                iB2 = i5.b(jVar3.f25967c.f22868a, jVar4.f25967c.f22868a);
                            }
                            break;
                        case 98274:
                            if (!str.equals("cba")) {
                                iB2 = 0;
                            } else {
                                iB = i5.b(jVar3.f25967c.f22868a, jVar4.f25967c.f22868a);
                                iB2 = iB * (-1);
                            }
                            break;
                        case 116017:
                            if (!str.equals("upl")) {
                                iB2 = 0;
                            } else {
                                iB = kotlin.jvm.internal.l.b(jVar3.f25967c.f22884r, jVar4.f25967c.f22884r);
                                iB2 = iB * (-1);
                            }
                            break;
                        case 3449705:
                            if (!str.equals("prov") || ((i10 = jVar3.f25981r) == 0 && jVar4.f25981r == 0)) {
                                iB2 = 0;
                            } else if (i10 != 0) {
                                int i17 = jVar4.f25981r;
                                if (i17 != 0) {
                                    iB2 = kotlin.jvm.internal.l.b(i10, i17);
                                } else {
                                    iB2 = -1;
                                }
                            }
                            break;
                        case 3493088:
                            if (!str.equals("rate")) {
                                iB2 = 0;
                            } else {
                                iB = Double.compare(jVar3.f25967c.f22883q, jVar4.f25967c.f22883q);
                                iB2 = iB * (-1);
                            }
                            break;
                        case 3704893:
                            if (!str.equals("year") || ((i11 = jVar3.f25967c.f22873f) == 0 && jVar4.f25967c.f22873f == 0)) {
                                iB2 = 0;
                            } else if (i11 != 0) {
                                int i18 = jVar4.f25967c.f22873f;
                                if (i18 != 0) {
                                    iB2 = i18 - i11;
                                } else {
                                    iB2 = -1;
                                }
                            }
                            break;
                        default:
                            iB2 = 0;
                            break;
                    }
                } else {
                    iB2 = 0;
                }
                iCompareToIgnoreCase = iB2;
            }
            if (iCompareToIgnoreCase == 0) {
                iCompareToIgnoreCase = jVar3.f25967c.f22868a.compareToIgnoreCase(jVar4.f25967c.f22868a);
            }
            if (iCompareToIgnoreCase == 0) {
                iCompareToIgnoreCase = jVar3.f25967c.j - jVar4.f25967c.j;
            }
            if (iCompareToIgnoreCase == 0) {
                iCompareToIgnoreCase = jVar3.f25967c.f22877k - jVar4.f25967c.f22877k;
            }
            if (iCompareToIgnoreCase == 0) {
                iCompareToIgnoreCase = jVar3.f25967c.f22879m - jVar4.f25967c.f22879m;
            }
            if (iCompareToIgnoreCase != 0) {
                return iCompareToIgnoreCase;
            }
            String str2 = jVar3.f25967c.f22878l;
            if (str2 == null) {
                str2 = "";
            }
            String str3 = jVar4.f25967c.f22878l;
            return str2.compareToIgnoreCase(str3 != null ? str3 : "");
        }
    }

    public c0() {
        cg.z zVar = f3.f26600a;
        this.f25893a = f3.f26631r.c();
        this.f25894b = f3.f26632s.a();
    }

    public final List<j> a(j jVar, List<j> list) {
        boolean z10 = kg.a.f26494a;
        TreeSet treeSet = new TreeSet(new a(jVar, this, this.f25893a));
        treeSet.addAll(list);
        return dc.s.x0(treeSet);
    }
}
