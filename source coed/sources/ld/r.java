package ld;

import android.content.Context;
import android.net.Uri;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes3.dex */
public final class r extends kotlin.jvm.internal.m implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f27721a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f27722b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r(Object obj, int i10) {
        super(0);
        this.f27721a = i10;
        this.f27722b = obj;
    }

    @Override // pc.a
    public final Object invoke() throws IOException {
        String str;
        switch (this.f27721a) {
            case 0:
                v.a aVar = (v.a) this.f27722b;
                StringBuilder sb2 = new StringBuilder("DeviceBuilder\nSSDP:");
                sb2.append(aVar.f27756n);
                sb2.append("\nDESCRIPTION:");
                sb2.append(aVar.f27745b);
                ArrayList arrayList = aVar.j;
                if (arrayList.size() != 0) {
                    sb2.append("\n");
                    int size = arrayList.size();
                    int i10 = 0;
                    while (i10 < size) {
                        Object obj = arrayList.get(i10);
                        i10++;
                        x.a aVar2 = (x.a) obj;
                        sb2.append("ServiceBuilder:\nserviceType:" + aVar2.f27772a + "\nserviceId:" + aVar2.f27773b + "\nSCPDURL:" + aVar2.f27774c + "\neventSubURL:" + aVar2.f27776e + "\ncontrolURL:" + aVar2.f27775d + "\nDESCRIPTION:" + aVar2.f27777f);
                    }
                }
                return sb2.toString();
            default:
                Context context = (Context) this.f27722b;
                String strA = jf.a.a();
                if (strA.equals(context.getPackageName())) {
                    str = "tracer";
                } else {
                    str = "tracer-" + Uri.encode(strA.replace(':', '-'));
                }
                File file = new File(context.getCacheDir(), str);
                gf.a.b(file);
                return nc.d.B(file, "settings.data");
        }
    }
}
