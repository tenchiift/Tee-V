package vg;

import android.util.JsonReader;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class l implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f35672a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ JsonReader f35673b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ArrayList f35674c;

    public /* synthetic */ l(JsonReader jsonReader, ArrayList arrayList) {
        this.f35673b = jsonReader;
        this.f35674c = arrayList;
    }

    public /* synthetic */ l(ArrayList arrayList, JsonReader jsonReader) {
        this.f35674c = arrayList;
        this.f35673b = jsonReader;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f35672a;
        String[] strArr = xa.k.f36809a;
        ArrayList arrayList = this.f35674c;
        JsonReader jsonReader = this.f35673b;
        String str = (String) obj;
        switch (i10) {
            case 0:
                ah.a.f(92135638433792L, strArr);
                if (kotlin.jvm.internal.l.a(str, ah.a.f(92152818302976L, strArr))) {
                    arrayList.add(jsonReader.nextString());
                } else {
                    jsonReader.skipValue();
                }
                break;
            default:
                ah.a.f(80745385164800L, strArr);
                if (kotlin.jvm.internal.l.a(str, ah.a.f(80766860001280L, strArr))) {
                    cc.n nVar = ag.k.f605a;
                    ag.k.a(jsonReader, new lh.u(jsonReader, str, arrayList, 6));
                } else {
                    jsonReader.skipValue();
                }
                break;
        }
        return cc.r.f5602a;
    }
}
