package oh;

import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class s3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30621a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ p3.d f30622b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ p3.a f30623c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ List f30624d;

    public s3(int i10, p3.d dVar, p3.a aVar, List list) {
        this.f30621a = i10;
        this.f30622b = dVar;
        this.f30623c = aVar;
        this.f30624d = list;
    }

    @Override // java.lang.Runnable
    public final void run() {
        p3.a aVar = this.f30623c;
        try {
            if (kotlin.jvm.internal.l.a(String.valueOf(this.f30621a), this.f30622b.itemView.getTag())) {
                aVar.f30546o.addAll(this.f30624d);
                aVar.notifyDataSetChanged();
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
