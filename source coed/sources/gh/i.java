package gh;

import android.util.JsonReader;
import cc.r;
import java.io.IOException;
import java.io.Reader;
import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23563a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ a0 f23564b;

    public /* synthetic */ i(a0 a0Var, int i10) {
        this.f23563a = i10;
        this.f23564b = a0Var;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f23563a;
        a0 a0Var = this.f23564b;
        switch (i10) {
            case 0:
                return Boolean.valueOf(xc.l.q((String) a0Var.f27018a, (String) obj, false));
            default:
                ah.a.f(80431852552192L, xa.k.f36809a);
                cc.n nVar = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    ag.k.d(jsonReaderE, new hh.i(3, jsonReaderE, a0Var));
                    r rVar = r.f5602a;
                    jsonReaderE.close();
                    return r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
        }
    }
}
