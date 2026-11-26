package ah;

import android.util.JsonReader;
import android.util.JsonWriter;
import java.util.HashMap;

/* JADX INFO: loaded from: classes4.dex */
public class i1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f838a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.p<m1, JsonWriter, cc.r> f839b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final pc.p<HashMap<String, Object>, JsonReader, cc.r> f840c;

    /* JADX WARN: Multi-variable type inference failed */
    public i1(String str, pc.p<? super m1, ? super JsonWriter, cc.r> pVar, pc.p<? super HashMap<String, Object>, ? super JsonReader, cc.r> pVar2) {
        this.f838a = str;
        this.f839b = pVar;
        this.f840c = pVar2;
    }
}
