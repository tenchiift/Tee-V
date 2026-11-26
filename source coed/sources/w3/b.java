package w3;

import i7.r;
import java.util.concurrent.Executor;
import java.util.logging.Logger;
import s3.k;
import t3.e;
import x3.m;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Logger f36087f = Logger.getLogger(k.class.getName());

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f36088a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Executor f36089b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e f36090c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final y3.c f36091d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final z3.b f36092e;

    public b(Executor executor, e eVar, m mVar, y3.c cVar, z3.b bVar) {
        this.f36089b = executor;
        this.f36090c = eVar;
        this.f36088a = mVar;
        this.f36091d = cVar;
        this.f36092e = bVar;
    }

    @Override // w3.d
    public final void a(final s3.c cVar, final s3.a aVar) {
        this.f36089b.execute(new Runnable(this, cVar, aVar) { // from class: w3.a

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final b f36084a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final s3.c f36085b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final s3.a f36086c;

            {
                this.f36084a = this;
                this.f36085b = cVar;
                this.f36086c = aVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                b bVar = this.f36084a;
                s3.c cVar2 = this.f36085b;
                String str = cVar2.f32385a;
                s3.a aVar2 = this.f36086c;
                Logger logger = b.f36087f;
                try {
                    t3.k kVar = bVar.f36090c.get(str);
                    if (kVar != null) {
                        bVar.f36092e.a(new r(bVar, cVar2, kVar.b(aVar2)));
                        return;
                    }
                    String str2 = "Transport backend '" + str + "' is not registered";
                    logger.warning(str2);
                    new IllegalArgumentException(str2);
                } catch (Exception e10) {
                    logger.warning("Error scheduling event " + e10.getMessage());
                }
            }
        });
    }
}
