package e4;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface p {

    public static final class a implements p {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a5.j f22111a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f22112b = ((long) 10000) * 1000;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f22113c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f22114d;

        public a(a5.j jVar) {
            this.f22111a = jVar;
            long j = ((long) 25000) * 1000;
            this.f22113c = j;
            this.f22114d = j;
        }

        /* JADX WARN: Code duplicated, block: B:53:0x00b3  */
        @Override // e4.p
        public final void a(List<? extends s> list, long j, o[] oVarArr, b bVar) {
            o oVar;
            int i10;
            long j10 = list.isEmpty() ? 0L : list.get(list.size() - 1).f22124h - j;
            o oVar2 = bVar.f22117c;
            long jA = this.f22111a.a();
            long j11 = jA == -1 ? 800000 : (long) (jA * 0.75f);
            boolean z10 = false;
            int i11 = 0;
            while (true) {
                if (i11 >= oVarArr.length) {
                    oVar = oVarArr[oVarArr.length - 1];
                    break;
                }
                oVar = oVarArr[i11];
                if (oVar.f22104c <= j11) {
                    break;
                } else {
                    i11++;
                }
            }
            boolean z11 = (oVar == null || oVar2 == null || oVar.f22104c <= oVar2.f22104c) ? false : true;
            if (oVar != null && oVar2 != null && oVar.f22104c < oVar2.f22104c) {
                z10 = true;
            }
            if (z11) {
                if (j10 < this.f22112b) {
                    oVar = oVar2;
                } else {
                    long j12 = this.f22114d;
                    if (j10 >= j12) {
                        for (int i12 = 1; i12 < list.size(); i12++) {
                            s sVar = list.get(i12);
                            if (sVar.f22123g - j >= j12) {
                                o oVar3 = sVar.f22033c;
                                if (oVar3.f22104c < oVar.f22104c && (i10 = oVar3.f22106e) < oVar.f22106e && i10 < 720 && oVar3.f22105d < 1280) {
                                    bVar.f22115a = i12;
                                    break;
                                }
                            }
                        }
                    }
                }
            } else if (z10 && oVar2 != null && j10 >= this.f22113c) {
                oVar = oVar2;
            }
            if (oVar2 != null && oVar != oVar2) {
                bVar.f22116b = 3;
            }
            bVar.f22117c = oVar;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f22115a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f22116b = 1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public o f22117c;
    }

    void a(List<? extends s> list, long j, o[] oVarArr, b bVar);
}
