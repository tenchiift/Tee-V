package va;

import java.util.HashSet;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public abstract class a extends b {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashSet<String> f35366c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final JSONObject f35367d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f35368e;

    public a(b.a aVar, HashSet<String> hashSet, JSONObject jSONObject, long j) {
        super(aVar);
        this.f35366c = new HashSet<>(hashSet);
        this.f35367d = jSONObject;
        this.f35368e = j;
    }
}
