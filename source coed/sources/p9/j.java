package p9;

import com.huawei.hms.framework.common.NetworkUtil;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final i f30920b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f30919a = b.d.f30910a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f30921c = NetworkUtil.UNAVAILABLE;

    public static abstract class a extends p9.a<String> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final CharSequence f30922c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final b f30923d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f30924e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f30925f;

        public a(j jVar, CharSequence charSequence) {
            this.f30902a = p9.a.EnumC0303a.f30905b;
            this.f30924e = 0;
            this.f30923d = jVar.f30919a;
            this.f30925f = jVar.f30921c;
            this.f30922c = charSequence;
        }
    }

    public j(i iVar) {
        this.f30920b = iVar;
    }

    public final List<String> a(CharSequence charSequence) {
        charSequence.getClass();
        i iVar = this.f30920b;
        iVar.getClass();
        h hVar = new h(iVar, this, charSequence);
        ArrayList arrayList = new ArrayList();
        while (hVar.hasNext()) {
            arrayList.add(hVar.next());
        }
        return DesugarCollections.unmodifiableList(arrayList);
    }
}
