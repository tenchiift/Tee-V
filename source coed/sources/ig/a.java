package ig;

import ag.g0;
import ag.z;
import ah.e2;
import ah.i0;
import ah.l5;
import ah.r2;
import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import cc.n;
import cc.r;
import com.huawei.hms.framework.common.ContainerUtils;
import dc.s;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.Proxy;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import jh.j;
import kg.f3;
import kg.g3;
import kotlin.jvm.internal.l;
import lh.v;
import og.a0;
import og.b0;
import oh.c0;
import oh.h3;
import oh.h3.f;
import oh.p1;
import oh.u;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import sh.q1;
import sh.z0;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.StudioActivity;
import studio.scillarium.ottnavigator.ui.LauncherButtons;
import studio.scillarium.ottnavigator.ui.views.StudioVideoView;
import vh.r0;
import xa.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24574a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24575b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f24576c;

    public /* synthetic */ a(int i10, Object obj, Object obj2) {
        this.f24574a = i10;
        this.f24575b = obj;
        this.f24576c = obj2;
    }

    @Override // pc.a
    public final Object invoke() {
        int i10 = this.f24574a;
        long j = 0;
        int i11 = 1;
        String[] strArr = k.f36809a;
        Object obj = this.f24576c;
        Object obj2 = this.f24575b;
        switch (i10) {
            case 0:
                h hVar = (h) obj2;
                b bVar = new b((pc.a) obj, 0);
                String[] strArr2 = xa.i.f36807a;
                ah.a.f(73014444032L, strArr2);
                Context applicationContext = hVar.f24585a.getApplicationContext();
                n nVar = g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                d dVar = new d(hVar);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(dVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(dVar, jLongValue);
                }
                try {
                    File dir = applicationContext.getDir(ah.a.f(133143986176L, strArr2), 0);
                    ah.a.f(163208757248L, strArr2);
                    File fileB = h.b(applicationContext);
                    if (hVar.a()) {
                        long jLongValue2 = num.longValue();
                        e eVar = new e(bVar);
                        if (jLongValue2 <= 0) {
                            ((Handler) g0.f588c.getValue()).post(eVar);
                        } else {
                            ((Handler) g0.f588c.getValue()).postDelayed(eVar, jLongValue2);
                        }
                    } else {
                        for (String str : hVar.c()) {
                            long j10 = j;
                            File file = new File(new File(dir, ah.a.f(85899345920L, strArr2)), ah.a.f(103079215104L, strArr2));
                            try {
                                file.delete();
                                File parentFile = file.getParentFile();
                                if (parentFile != null) {
                                    parentFile.mkdirs();
                                }
                                file.createNewFile();
                                Request requestBuild = new Request.Builder().url(str).build();
                                OkHttpClient.Builder builder = new OkHttpClient.Builder();
                                Proxy proxy = hg.b.f24015d;
                                if (proxy != null) {
                                    builder.proxy(proxy);
                                }
                                Response responseExecute = builder.build().newCall(requestBuild).execute();
                                if (responseExecute.isSuccessful()) {
                                    InputStream inputStreamByteStream = responseExecute.body().byteStream();
                                    try {
                                        FileOutputStream fileOutputStream = new FileOutputStream(file);
                                        try {
                                            byte[] bArr = new byte[8192];
                                            while (true) {
                                                int i12 = inputStreamByteStream.read(bArr);
                                                if (i12 <= 0) {
                                                    if (i12 == -1) {
                                                        break;
                                                    }
                                                    try {
                                                        throw th;
                                                    } catch (Throwable th2) {
                                                        jd.a.c(inputStreamByteStream, th);
                                                        throw th2;
                                                    }
                                                }
                                                fileOutputStream.write(bArr, 0, i12);
                                            }
                                            r rVar = r.f5602a;
                                            fileOutputStream.close();
                                            inputStreamByteStream.close();
                                            h.e(file, fileB);
                                            hVar.d(fileB);
                                            n nVar2 = g0.f588c;
                                            long jLongValue3 = num.longValue();
                                            f fVar = new f(bVar, hVar);
                                            if (jLongValue3 <= j10) {
                                                ((Handler) g0.f588c.getValue()).post(fVar);
                                            } else {
                                                ((Handler) g0.f588c.getValue()).postDelayed(fVar, jLongValue3);
                                            }
                                            file.delete();
                                            break;
                                        } catch (Throwable th3) {
                                            try {
                                                throw th3;
                                            } catch (Throwable th4) {
                                                jd.a.c(fileOutputStream, th3);
                                                throw th4;
                                            }
                                        }
                                    } catch (Throwable th5) {
                                        throw th5;
                                    }
                                }
                                file.delete();
                                j = j10;
                            } catch (Throwable th6) {
                                file.delete();
                                throw th6;
                            }
                        }
                    }
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
                return r.f5602a;
            case 1:
                StudioActivity studioActivity = (StudioActivity) obj2;
                StudioVideoView studioVideoView = (StudioVideoView) obj;
                int i13 = StudioActivity.u;
                b0.j(ah.a.f(2542620639232L, strArr));
                studioActivity.v(studioVideoView);
                studioActivity.f33433o = studioVideoView;
                studioActivity.t();
                studioActivity.w();
                return r.f5602a;
            case 2:
                u.c((ng.c) obj2, (Activity) obj, null, 12);
                return r.f5602a;
            case 3:
                oh.b0 b0Var = (oh.b0) obj2;
                Activity activity = (Activity) obj;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String strC = a9.b.c(studio.scillarium.ottnavigator.b.a.a().getString(R.string.cfg_channel_manager_categories), "/", studio.scillarium.ottnavigator.b.a.a().getString(R.string.ch_manage_status_hidden));
                e2.f761a.getClass();
                List listJ = i0.j(e2.f765e, 5);
                ArrayList arrayList = new ArrayList();
                for (Object obj3 : listJ) {
                    if (l.a(((ng.c) obj3).p().f989c, Boolean.TRUE)) {
                        arrayList.add(obj3);
                    }
                }
                b0Var.p(activity, strC, s.r0(arrayList, new c0(b0Var)));
                return r.f5602a;
            case 4:
                LauncherButtons.a aVar = LauncherButtons.f33641f;
                String str2 = ((ng.e) obj2).f29043a;
                List listAsList = Arrays.asList(f3.f26616i, f3.j, f3.f26619k);
                aVar.getClass();
                LauncherButtons.a.c((Activity) obj, str2, listAsList);
                return r.f5602a;
            case 5:
                ((p1) obj2).W((j) obj, false);
                return r.f5602a;
            case 6:
                a0.a aVar2 = (a0.a) obj2;
                aVar2.f29895k = false;
                a0 a0Var = a0.f29882a;
                g3.f26686i.getClass();
                a0Var.o(aVar2, g3.a.f());
                g0.d(new r2(aVar2, 11));
                Integer num2 = -1;
                long jLongValue4 = num2.longValue();
                h3.f fVar2 = ((h3) obj).new f();
                if (jLongValue4 <= 0) {
                    ((Handler) g0.f588c.getValue()).post(fVar2);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(fVar2, jLongValue4);
                }
                return r.f5602a;
            case 7:
                ((v) obj2).d(new z0((q1) obj, i11));
                return r.f5602a;
            case 8:
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj;
                z<String, String> zVar = ((r0) obj2).f35982b.f29897m;
                String strF = ah.a.f(11192684773376L, strArr);
                ArrayList arrayList2 = new ArrayList(linkedHashMap.size());
                for (Map.Entry entry : linkedHashMap.entrySet()) {
                    arrayList2.add(entry.getKey() + ContainerUtils.KEY_VALUE_DELIMITER + entry.getValue());
                }
                zVar.i(strF, s.h0(arrayList2, ah.a.f(11218454577152L, strArr), null, null, null, 62));
                return r.f5602a;
            default:
                String str3 = (String) obj2;
                final r0 r0Var = (r0) obj;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.max_connections);
                ah.a.f(11093900525568L, strArr);
                sh.h hVar2 = new sh.h(string, new l5(r0Var, 16), 4);
                Iterator it = s.x0(new uc.f(1, 20, 1)).iterator();
                while (it.hasNext()) {
                    final int iIntValue = ((Number) it.next()).intValue();
                    sh.h.d(hVar2, String.valueOf(iIntValue), null, null, false, false, null, null, null, null, null, Boolean.valueOf(l.a(str3, String.valueOf(iIntValue))), false, null, null, false, new pc.a() { // from class: vh.n0
                        /* JADX WARN: Type inference failed for: r2v2, types: [java.lang.Object, java.util.List] */
                        @Override // pc.a
                        public final Object invoke() throws IOException {
                            r0 r0Var2 = r0Var;
                            r0Var2.f35982b.f29897m.i(ah.a.f(11072425689088L, xa.k.f36809a), String.valueOf(iIntValue));
                            cc.r rVar2 = cc.r.f5602a;
                            og.a0 a0Var2 = og.a0.f29882a;
                            g3.f26686i.getClass();
                            og.a0.k(g3.a.f(), og.a0.q(og.a0.f29883b));
                            r0Var2.e();
                            return cc.r.f5602a;
                        }
                    }, 64510);
                }
                hVar2.g(r0Var.f35981a);
                return r.f5602a;
        }
    }
}
