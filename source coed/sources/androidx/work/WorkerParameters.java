package androidx.work;

import android.net.Network;
import android.net.Uri;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import k2.s;
import u2.o;
import u2.q;

/* JADX INFO: loaded from: classes.dex */
public final class WorkerParameters {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public UUID f4252a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public b f4253b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public HashSet f4254c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f4255d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4256e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ExecutorService f4257f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public w2.b f4258g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public s f4259h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public q f4260i;
    public o j;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public List<String> f4261a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public List<Uri> f4262b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Network f4263c;

        public a() {
            List list = Collections.EMPTY_LIST;
            this.f4261a = list;
            this.f4262b = list;
        }
    }

    public WorkerParameters() {
        throw null;
    }
}
