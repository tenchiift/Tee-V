package k2;

import androidx.work.ListenableWorker;
import androidx.work.OverwritingInputMerger;
import java.util.HashSet;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class m extends r {

    public static final class a extends r.a<a, m> {
        public a(Class<? extends ListenableWorker> cls) {
            HashSet hashSet = new HashSet();
            this.f26200c = hashSet;
            this.f26198a = UUID.randomUUID();
            this.f26199b = new t2.p(this.f26198a.toString(), cls.getName());
            hashSet.add(cls.getName());
            this.f26199b.f34069d = OverwritingInputMerger.class.getName();
        }
    }
}
