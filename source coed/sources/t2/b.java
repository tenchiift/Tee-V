package t2;

/* JADX INFO: loaded from: classes.dex */
public final class b extends v1.b {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f34051d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(v1.g gVar, int i10) {
        super(gVar);
        this.f34051d = i10;
    }

    @Override // v1.k
    public final String b() {
        switch (this.f34051d) {
            case 0:
                return "INSERT OR IGNORE INTO `Dependency` (`work_spec_id`,`prerequisite_id`) VALUES (?,?)";
            default:
                return "INSERT OR IGNORE INTO `WorkTag` (`tag`,`work_spec_id`) VALUES (?,?)";
        }
    }

    @Override // v1.b
    public final void d(a2.e eVar, Object obj) {
        switch (this.f34051d) {
            case 0:
                a aVar = (a) obj;
                String str = aVar.f34047a;
                if (str == null) {
                    eVar.d(1);
                } else {
                    eVar.h(1, str);
                }
                String str2 = aVar.f34048b;
                if (str2 != null) {
                    eVar.h(2, str2);
                } else {
                    eVar.d(2);
                }
                break;
            default:
                a0 a0Var = (a0) obj;
                String str3 = a0Var.f34049a;
                if (str3 == null) {
                    eVar.d(1);
                } else {
                    eVar.h(1, str3);
                }
                String str4 = a0Var.f34050b;
                if (str4 != null) {
                    eVar.h(2, str4);
                } else {
                    eVar.d(2);
                }
                break;
        }
    }
}
