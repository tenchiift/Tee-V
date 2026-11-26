package k7;

import com.google.android.gms.cast.MediaQueueItem;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class k extends d0 {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ MediaQueueItem[] f26365n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ int f26366o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ int f26367p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ long f26368q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ d f26369r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(d dVar, MediaQueueItem[] mediaQueueItemArr, int i10, int i11, long j) {
        super(dVar, false);
        this.f26369r = dVar;
        this.f26365n = mediaQueueItemArr;
        this.f26366o = i10;
        this.f26367p = i11;
        this.f26368q = j;
    }

    @Override // k7.d0
    public final void k() {
        o7.n nVar = this.f26369r.f26334c;
        o7.o oVarL = l();
        int i10 = this.f26367p;
        nVar.getClass();
        MediaQueueItem[] mediaQueueItemArr = this.f26365n;
        int length = mediaQueueItemArr.length;
        if (length == 0) {
            throw new IllegalArgumentException("items must not be null or empty.");
        }
        int i11 = this.f26366o;
        if (i11 < 0 || i11 >= length) {
            StringBuilder sb2 = new StringBuilder(31);
            sb2.append("Invalid startIndex: ");
            sb2.append(i11);
            throw new IllegalArgumentException(sb2.toString());
        }
        long j = this.f26368q;
        if (j != -1 && j < 0) {
            StringBuilder sb3 = new StringBuilder(54);
            sb3.append("playPosition can not be negative: ");
            sb3.append(j);
            throw new IllegalArgumentException(sb3.toString());
        }
        JSONObject jSONObject = new JSONObject();
        long jB = nVar.b();
        nVar.j.a(jB, oVarL);
        try {
            jSONObject.put("requestId", jB);
            jSONObject.put("type", "QUEUE_LOAD");
            JSONArray jSONArray = new JSONArray();
            for (int i12 = 0; i12 < mediaQueueItemArr.length; i12++) {
                jSONArray.put(i12, mediaQueueItemArr[i12].g());
            }
            jSONObject.put("items", jSONArray);
            String strB = p7.a.b(Integer.valueOf(i10));
            if (strB == null) {
                StringBuilder sb4 = new StringBuilder(32);
                sb4.append("Invalid repeat mode: ");
                sb4.append(i10);
                throw new IllegalArgumentException(sb4.toString());
            }
            jSONObject.put("repeatMode", strB);
            jSONObject.put("startIndex", i11);
            if (j != -1) {
                jSONObject.put("currentTime", j / 1000.0d);
            }
            int i13 = nVar.f29699i;
            if (i13 != -1) {
                jSONObject.put("sequenceNumber", i13);
            }
            nVar.c(jB, jSONObject.toString());
        } catch (JSONException unused) {
        }
    }
}
