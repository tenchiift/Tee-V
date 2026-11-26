package og;

import ah.b5;
import ah.e2;
import ah.e4;
import ah.x1;
import android.app.Activity;
import android.os.Handler;
import androidx.fragment.app.FragmentActivity;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.LinkedList;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import kg.g3;
import kg.v0;
import oh.b2;
import oh.d4;
import oh.i2;
import oh.p1;
import okhttp3.MediaType;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import org.json.JSONException;
import org.json.JSONObject;
import sh.a2;
import sh.q1;
import studio.scillarium.ottnavigator.R;
import th.h.c;
import vh.m1;
import vh.r0;
import vh.w0;
import vh.x0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class h0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f29972a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f29973b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f29974c;

    public /* synthetic */ h0(int i10, Object obj, Object obj2) {
        this.f29972a = i10;
        this.f29973b = obj;
        this.f29974c = obj2;
    }

    /* JADX WARN: Code duplicated, block: B:166:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:174:0x043a  */
    /* JADX WARN: Code duplicated, block: B:20:0x009c  */
    /* JADX WARN: Code duplicated, block: B:22:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:304:0x0213 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:35:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:46:0x015a  */
    /* JADX WARN: Code duplicated, block: B:47:0x015f A[Catch: all -> 0x0150, TRY_ENTER, TryCatch #8 {all -> 0x0150, blocks: (B:36:0x0141, B:38:0x0147, B:44:0x0154, B:47:0x015f, B:52:0x0181, B:55:0x018f, B:57:0x019b, B:67:0x01c9, B:70:0x01d2, B:74:0x01d8, B:75:0x01db, B:76:0x01dc, B:58:0x01b4, B:60:0x01ba, B:62:0x01c0, B:69:0x01d0, B:72:0x01d6), top: B:296:0x0141, inners: #6, #10 }] */
    /* JADX WARN: Code duplicated, block: B:55:0x018f A[Catch: all -> 0x0150, TRY_ENTER, TryCatch #8 {all -> 0x0150, blocks: (B:36:0x0141, B:38:0x0147, B:44:0x0154, B:47:0x015f, B:52:0x0181, B:55:0x018f, B:57:0x019b, B:67:0x01c9, B:70:0x01d2, B:74:0x01d8, B:75:0x01db, B:76:0x01dc, B:58:0x01b4, B:60:0x01ba, B:62:0x01c0, B:69:0x01d0, B:72:0x01d6), top: B:296:0x0141, inners: #6, #10 }] */
    /* JADX WARN: Code duplicated, block: B:57:0x019b A[Catch: all -> 0x0150, TRY_LEAVE, TryCatch #8 {all -> 0x0150, blocks: (B:36:0x0141, B:38:0x0147, B:44:0x0154, B:47:0x015f, B:52:0x0181, B:55:0x018f, B:57:0x019b, B:67:0x01c9, B:70:0x01d2, B:74:0x01d8, B:75:0x01db, B:76:0x01dc, B:58:0x01b4, B:60:0x01ba, B:62:0x01c0, B:69:0x01d0, B:72:0x01d6), top: B:296:0x0141, inners: #6, #10 }] */
    /* JADX WARN: Code duplicated, block: B:60:0x01ba A[Catch: all -> 0x01c5, TryCatch #6 {all -> 0x01c5, blocks: (B:58:0x01b4, B:60:0x01ba, B:62:0x01c0, B:69:0x01d0), top: B:293:0x01b4, outer: #8 }] */
    /* JADX WARN: Code duplicated, block: B:62:0x01c0 A[Catch: all -> 0x01c5, TRY_LEAVE, TryCatch #6 {all -> 0x01c5, blocks: (B:58:0x01b4, B:60:0x01ba, B:62:0x01c0, B:69:0x01d0), top: B:293:0x01b4, outer: #8 }] */
    /* JADX WARN: Code duplicated, block: B:66:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:69:0x01d0 A[Catch: all -> 0x01c5, TRY_ENTER, TRY_LEAVE, TryCatch #6 {all -> 0x01c5, blocks: (B:58:0x01b4, B:60:0x01ba, B:62:0x01c0, B:69:0x01d0), top: B:293:0x01b4, outer: #8 }] */
    /* JADX WARN: Code duplicated, block: B:83:0x01eb  */
    /* JADX WARN: Code duplicated, block: B:85:0x020d  */
    /* JADX WARN: Instruction removed from duplicated block: B:35:0x00d7, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() throws JSONException, IOException {
        String str;
        Set set;
        String strString;
        String str2;
        FileWriter fileWriter;
        String strR;
        xg.d.a aVar;
        JSONObject jSONObject;
        Long lO;
        OkHttpClient okHttpClient;
        Response responseExecute;
        ResponseBody responseBodyBody;
        JSONObject jSONObject2;
        int iOptInt;
        String strE;
        Response responseExecute2;
        ResponseBody responseBodyBody2;
        String strString2;
        int i10 = this.f29972a;
        int i11 = 3;
        String[] strArr = xa.k.f36809a;
        boolean z10 = false;
        int i12 = 1;
        Object obj = this.f29974c;
        Object obj2 = this.f29973b;
        switch (i10) {
            case 0:
                cc.n nVar = ag.g0.f588c;
                Integer num = -1;
                long jLongValue = num.longValue();
                i0.a.RunnableC0296a runnableC0296a = new i0.a.RunnableC0296a((kotlin.jvm.internal.a0) obj2, (nh.u) obj);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(runnableC0296a);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(runnableC0296a, jLongValue);
                }
                return cc.r.f5602a;
            case 1:
                ((oh.b0) obj2).q((Activity) obj);
                return cc.r.f5602a;
            case 2:
                p1 p1Var = (p1) obj2;
                sh.x xVar = (sh.x) obj;
                LinkedHashSet linkedHashSet = new LinkedHashSet();
                Iterator<T> it = p1Var.f30487b0.iterator();
                while (it.hasNext()) {
                    List<String> listG = ((jh.j) it.next()).f25967c.g();
                    if (listG != null) {
                        for (String lowerCase : listG) {
                            if (lowerCase.length() != 0) {
                                lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                            }
                            linkedHashSet.add(lowerCase);
                        }
                    }
                }
                xVar.b();
                if (linkedHashSet.size() > 1) {
                    cc.n nVar2 = ag.g0.f588c;
                    Integer num2 = -1;
                    long jLongValue2 = num2.longValue();
                    b2 b2Var = new b2(p1Var, linkedHashSet);
                    if (jLongValue2 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(b2Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(b2Var, jLongValue2);
                    }
                } else {
                    boolean z11 = m1.f35931a;
                    FragmentActivity fragmentActivityD = p1Var.d();
                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                    m1.B(fragmentActivityD, studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_search_nothing_found), null);
                }
                return cc.r.f5602a;
            case 3:
                sh.x xVar2 = (sh.x) obj2;
                i2 i2Var = (i2) obj;
                ArrayList arrayList = new ArrayList();
                LinkedList linkedList = new LinkedList(vh.s.a());
                ArrayList arrayList2 = new ArrayList();
                LinkedHashSet linkedHashSet2 = new LinkedHashSet();
                while (true) {
                    File file = (File) linkedList.poll();
                    if (file == null) {
                        break;
                    }
                    if (!linkedHashSet2.contains(file.getPath())) {
                        linkedHashSet2.add(file.getPath());
                        try {
                            File[] fileArrListFiles = file.listFiles();
                            if (fileArrListFiles == null) {
                                try {
                                    fileArrListFiles = new File[0];
                                } catch (Exception e10) {
                                    e = e10;
                                    str = null;
                                    ag.g0.b(e, str);
                                }
                            }
                            for (File file2 : fileArrListFiles) {
                                if (file2.isDirectory()) {
                                    try {
                                        if (!xc.l.w(file2.getName(), ".", false)) {
                                            linkedList.addLast(file2);
                                        }
                                    } catch (Exception e11) {
                                        e = e11;
                                        str = null;
                                        ag.g0.b(e, str);
                                    }
                                } else if (file2.isFile()) {
                                    ah.a.f(118425133252608L, strArr);
                                    String name = file2.getName();
                                    ah.a.f(118438018154496L, strArr);
                                    if (xc.n.y(name, ah.a.f(118493852729344L, strArr), true)) {
                                        arrayList2.add(file2);
                                    }
                                }
                            }
                        } catch (Exception e12) {
                            e = e12;
                        }
                        break;
                    }
                }
                int size = arrayList2.size();
                int i13 = 0;
                while (i13 < size) {
                    Object obj3 = arrayList2.get(i13);
                    i13++;
                    File file3 = (File) obj3;
                    arrayList.add(new cc.o(file3.getName(), null, file3));
                }
                cc.n nVar3 = ag.g0.f588c;
                Integer num3 = -1;
                long jLongValue3 = num3.longValue();
                i2.a aVar2 = new i2.a(xVar2, i2Var, arrayList);
                if (jLongValue3 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(aVar2);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar2, jLongValue3);
                }
                return cc.r.f5602a;
            case 4:
                new r0((Activity) obj2, (a0.a) obj);
                return cc.r.f5602a;
            case 5:
                d4.V((d4) obj2, (jh.j) obj, null, 6);
                return cc.r.f5602a;
            case 6:
                ((qh.a) obj2).f31824c.invoke((v) obj);
                return cc.r.f5602a;
            case 7:
                Activity activity = (Activity) obj2;
                q1 q1Var = (q1) obj;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                sh.h hVar = new sh.h(studio.scillarium.ottnavigator.b.a.a().getString(R.string.pla_menu_type), new lh.r(8, q1Var, activity), 4);
                Iterator<T> it2 = a2.f32686a.iterator();
                while (it2.hasNext()) {
                    cc.o oVar = (cc.o) it2.next();
                    String str3 = (String) oVar.f5598a;
                    sh.h.d(hVar, (CharSequence) ((pc.a) oVar.f5600c).invoke(), null, null, false, false, null, null, null, null, null, Boolean.valueOf(kotlin.jvm.internal.l.a(g3.f26652b1.y(true), str3)), false, null, null, false, new jg.q1(str3, q1Var, activity, i11), 64510);
                }
                hVar.g(activity);
                return cc.r.f5602a;
            case 8:
                pc.a aVar3 = (pc.a) obj2;
                Activity activity2 = (Activity) obj;
                if (aVar3 != null) {
                    aVar3.invoke();
                }
                v0.g(activity2, false);
                return cc.r.f5602a;
            case 9:
                ((ch.m) obj2).invoke((ag.y) obj);
                return cc.r.f5602a;
            case 10:
                th.h hVar2 = (th.h) obj2;
                sh.x xVar3 = (sh.x) obj;
                Set setA0 = dc.s.A0(th.h.h());
                e2.f761a.getClass();
                List listJ = ah.i0.j(e2.f765e, 3);
                ArrayList arrayList3 = new ArrayList();
                List list = listJ;
                ArrayList arrayList4 = new ArrayList();
                for (Object obj4 : list) {
                    if (((ng.c) obj4).f29017a == i.Favorite) {
                        arrayList4.add(obj4);
                    }
                }
                arrayList3.addAll(arrayList4);
                ArrayList arrayList5 = new ArrayList();
                for (Object obj5 : list) {
                    if (((ng.c) obj5).f29017a == i.Movies) {
                        arrayList5.add(obj5);
                    }
                }
                arrayList3.addAll(arrayList5);
                ArrayList arrayList6 = new ArrayList();
                for (Object obj6 : list) {
                    if (((ng.c) obj6).f29017a == i.All) {
                        arrayList6.add(obj6);
                    }
                }
                arrayList3.addAll(arrayList6);
                LinkedHashSet linkedHashSet3 = new LinkedHashSet();
                HashMap map = new HashMap();
                cc.n nVar4 = ag.g0.f588c;
                int iCurrentTimeMillis = (int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000));
                int size2 = arrayList3.size();
                int i14 = 0;
                while (i14 < size2) {
                    Object obj7 = arrayList3.get(i14);
                    i14++;
                    ng.c cVar = (ng.c) obj7;
                    if (setA0.contains(cVar.f29019c)) {
                        set = setA0;
                        break;
                        break;
                    }
                    e2.f761a.getClass();
                    List listL = ah.i0.l(e2.f765e, cVar, z10, 62);
                    ArrayList arrayList7 = new ArrayList();
                    for (Object obj8 : listL) {
                        if (!linkedHashSet3.contains((ng.e) obj8)) {
                            arrayList7.add(obj8);
                        }
                    }
                    int size3 = arrayList7.size();
                    int i15 = 0;
                    int i16 = 0;
                    while (true) {
                        if (i16 >= size3) {
                            set = setA0;
                            break;
                        }
                        Object obj9 = arrayList7.get(i16);
                        i16++;
                        ng.e eVar = (ng.e) obj9;
                        if (!setA0.contains(eVar.f29043a)) {
                            ng.c cVar2 = eVar.f29048f;
                            if (!dc.s.U(setA0, cVar2 != null ? cVar2.f29019c : null)) {
                                e2.f761a.getClass();
                                ng.h hVarU = ah.i0.u(e2.f765e, eVar, false, 0L, 6);
                                set = setA0;
                                if (hVarU.f29070g == 6 || hVarU.q() < 2400) {
                                    hVarU = null;
                                } else if ((((long) 100) * (((long) iCurrentTimeMillis) - ((long) hVarU.f29066c))) / ((long) hVarU.q()) > 20) {
                                    hVarU = null;
                                }
                                if (hVarU != null) {
                                    linkedHashSet3.add(eVar);
                                    map.put(eVar, hVarU);
                                    i15++;
                                    if (i15 >= 20) {
                                        break;
                                    }
                                } else {
                                    continue;
                                }
                            } else {
                                set = setA0;
                            }
                        } else {
                            set = setA0;
                        }
                        setA0 = set;
                    }
                    setA0 = set;
                    z10 = false;
                }
                List listR0 = dc.s.r0(dc.s.x0(linkedHashSet3), new th.h.b(map, linkedHashSet3));
                xVar3.b();
                cc.n nVar5 = ag.g0.f588c;
                Integer num4 = 50;
                long jLongValue4 = num4.longValue();
                th.h.c cVar3 = hVar2.new c(listR0);
                if (jLongValue4 <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(cVar3);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(cVar3, jLongValue4);
                }
                return cc.r.f5602a;
            case 11:
                String str4 = (String) obj;
                ag.z<String, String> zVar = ((r0) obj2).f35982b.f29897m;
                if (kotlin.jvm.internal.l.a(zVar.d(str4), ah.a.f(11351598563328L, strArr))) {
                    zVar.i(str4, null);
                } else {
                    zVar.i(str4, ah.a.f(11360188497920L, strArr));
                }
                r0.d(null);
                return cc.r.f5602a;
            case 12:
                ah.c0 c0Var = (ah.c0) obj;
                Integer num5 = -1;
                try {
                    InetAddress.getByName((String) obj2);
                    cc.n nVar6 = ag.g0.f588c;
                    long jLongValue5 = num5.longValue();
                    w0 w0Var = new w0(c0Var);
                    if (jLongValue5 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(w0Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(w0Var, jLongValue5);
                    }
                    break;
                } catch (UnknownHostException unused) {
                    cc.n nVar7 = ag.g0.f588c;
                    long jLongValue6 = num5.longValue();
                    x0 x0Var = new x0(c0Var);
                    if (jLongValue6 <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(x0Var);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(x0Var, jLongValue6);
                    }
                }
                return cc.r.f5602a;
            case 13:
                ag.g0.d(new b5(13, (String) obj2, (wh.e) obj));
                return cc.r.f5602a;
            default:
                xg.b bVar3 = (xg.b) obj2;
                String str5 = (String) obj;
                studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                File cacheDir = studio.scillarium.ottnavigator.b.a.a().getCacheDir();
                byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(str5.getBytes(xc.a.f36811b));
                StringBuilder sb2 = new StringBuilder();
                String str6 = "";
                sb2.append((CharSequence) "");
                int length = bArrDigest.length;
                int i17 = 0;
                int i18 = 0;
                while (i17 < length) {
                    byte b10 = bArrDigest[i17];
                    i18 += i12;
                    if (i18 > i12) {
                        sb2.append((CharSequence) "");
                    }
                    Object[] objArr = new Object[i12];
                    objArr[0] = Byte.valueOf(b10);
                    sb2.append((CharSequence) String.format("%02x", Arrays.copyOf(objArr, i12)));
                    i17++;
                    i12 = 1;
                }
                sb2.append((CharSequence) "");
                File file4 = new File(cacheDir, a9.a.d(sb2.toString(), ".cc"));
                if (!file4.exists() || file4.length() <= 0) {
                    if (xc.l.w(str5, "opensubtitles://", false)) {
                        strR = xc.n.R(str5, "opensubtitles://");
                        String str7 = xg.d.f36878a;
                        cc.n nVar8 = ag.g0.f588c;
                        if (!xg.d.a() && kg.a.f26504l && ((aVar = xg.d.f36881d) == null || aVar.f36882a > 0 || ((int) ((System.currentTimeMillis() + ag.g0.f586a) / ((long) 1000))) >= aVar.f36883b)) {
                            jSONObject = new JSONObject();
                            lO = xc.k.o(strR);
                            if (lO != null) {
                                jSONObject.put("file_id", lO.longValue());
                                Request requestBuild = new Request.Builder().url("https://api.opensubtitles.com/api/v1/download").addHeader("Api-Key", "Jm6YYJE5mDtcEPL1fGpsZTZfOYJG44gI").addHeader("User-Agent", "OttNav TV").addHeader("Content-Type", "application/json").addHeader("Accept", "application/json").addHeader("Authorization", "Bearer " + xg.d.f36878a).post(RequestBody.Companion.create(jSONObject.toString(), MediaType.Companion.parse("application/json"))).build();
                                okHttpClient = xg.d.f36880c;
                                responseExecute = okHttpClient.newCall(requestBuild).execute();
                                try {
                                    responseBodyBody = responseExecute.body();
                                    if (responseBodyBody != null && (strString2 = responseBodyBody.string()) != null) {
                                        str6 = strString2;
                                    }
                                    if (responseExecute.isSuccessful()) {
                                        jSONObject2 = new JSONObject(str6);
                                        iOptInt = jSONObject2.optInt("limit", -1);
                                        int iOptInt2 = jSONObject2.optInt("remaining", -1);
                                        long jOptLong = jSONObject2.optLong("reset_time", -1L);
                                        if (iOptInt >= 0 || iOptInt2 < 0 || jOptLong < 0) {
                                            strE = ag.h0.E(jSONObject2.optString("link"));
                                            if (strE != null) {
                                                responseExecute2 = okHttpClient.newCall(new Request.Builder().url(strE).get().build()).execute();
                                                try {
                                                    if (responseExecute2.isSuccessful()) {
                                                        responseBodyBody2 = responseExecute2.body();
                                                        if (responseBodyBody2 != null) {
                                                            strString = responseBodyBody2.string();
                                                        } else {
                                                            strString = null;
                                                        }
                                                        responseExecute2.close();
                                                        responseExecute.close();
                                                    } else {
                                                        cc.r rVar = cc.r.f5602a;
                                                        responseExecute2.close();
                                                    }
                                                } catch (Throwable th2) {
                                                    try {
                                                        throw th2;
                                                    } catch (Throwable th3) {
                                                        jd.a.c(responseExecute2, th2);
                                                        throw th3;
                                                    }
                                                }
                                            }
                                            cc.r rVar2 = cc.r.f5602a;
                                            responseExecute.close();
                                        } else {
                                            xg.d.f36881d = new xg.d.a(iOptInt2, jOptLong);
                                            if (iOptInt2 == 0) {
                                                responseExecute.close();
                                            } else {
                                                strE = ag.h0.E(jSONObject2.optString("link"));
                                                if (strE != null) {
                                                    responseExecute2 = okHttpClient.newCall(new Request.Builder().url(strE).get().build()).execute();
                                                    if (responseExecute2.isSuccessful()) {
                                                        responseBodyBody2 = responseExecute2.body();
                                                        if (responseBodyBody2 != null) {
                                                            strString = responseBodyBody2.string();
                                                        } else {
                                                            strString = null;
                                                        }
                                                        responseExecute2.close();
                                                        responseExecute.close();
                                                    } else {
                                                        cc.r rVar3 = cc.r.f5602a;
                                                        responseExecute2.close();
                                                    }
                                                }
                                                cc.r rVar4 = cc.r.f5602a;
                                                responseExecute.close();
                                            }
                                        }
                                    } else {
                                        responseExecute.close();
                                    }
                                    strString = null;
                                } catch (Throwable th4) {
                                    try {
                                        throw th4;
                                    } catch (Throwable th5) {
                                        jd.a.c(responseExecute, th4);
                                        throw th5;
                                    }
                                }
                            } else {
                                strString = null;
                            }
                        } else {
                            strString = null;
                        }
                    } else {
                        kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                        bg.f.p(str5, null, false, null, null, null, new e4(a0Var, 7), 62);
                        strString = (String) a0Var.f27018a;
                    }
                    str2 = strString;
                    if (str2 == null) {
                        bVar3.f36859a.clear();
                    } else {
                        try {
                            fileWriter = new FileWriter(file4);
                            try {
                                fileWriter.write(str2);
                                cc.r rVar5 = cc.r.f5602a;
                                fileWriter.close();
                            } catch (Throwable th6) {
                                try {
                                    throw th6;
                                } catch (Throwable th7) {
                                    jd.a.c(fileWriter, th6);
                                    throw th7;
                                }
                            }
                        } catch (Exception e13) {
                            ag.g0.b(e13, null);
                        }
                        try {
                            ag.g0.d(new x1(18));
                        } catch (Exception e14) {
                            ag.g0.b(e14, null);
                        }
                        bVar3.b(str2);
                    }
                    break;
                } else {
                    try {
                        bVar3.b(nc.d.A(file4));
                        break;
                    } catch (Exception e15) {
                        ag.g0.b(e15, null);
                        file4.delete();
                        if (xc.l.w(str5, "opensubtitles://", false)) {
                            strR = xc.n.R(str5, "opensubtitles://");
                            String str8 = xg.d.f36878a;
                            cc.n nVar9 = ag.g0.f588c;
                            if (xg.d.a()) {
                                strString = null;
                            } else {
                                jSONObject = new JSONObject();
                                lO = xc.k.o(strR);
                                if (lO != null) {
                                    jSONObject.put("file_id", lO.longValue());
                                    Request requestBuild2 = new Request.Builder().url("https://api.opensubtitles.com/api/v1/download").addHeader("Api-Key", "Jm6YYJE5mDtcEPL1fGpsZTZfOYJG44gI").addHeader("User-Agent", "OttNav TV").addHeader("Content-Type", "application/json").addHeader("Accept", "application/json").addHeader("Authorization", "Bearer " + xg.d.f36878a).post(RequestBody.Companion.create(jSONObject.toString(), MediaType.Companion.parse("application/json"))).build();
                                    okHttpClient = xg.d.f36880c;
                                    responseExecute = okHttpClient.newCall(requestBuild2).execute();
                                    responseBodyBody = responseExecute.body();
                                    if (responseBodyBody != null) {
                                        str6 = strString2;
                                    }
                                    if (responseExecute.isSuccessful()) {
                                        responseExecute.close();
                                    } else {
                                        jSONObject2 = new JSONObject(str6);
                                        iOptInt = jSONObject2.optInt("limit", -1);
                                        int iOptInt3 = jSONObject2.optInt("remaining", -1);
                                        long jOptLong2 = jSONObject2.optLong("reset_time", -1L);
                                        if (iOptInt >= 0) {
                                            strE = ag.h0.E(jSONObject2.optString("link"));
                                            if (strE != null) {
                                                responseExecute2 = okHttpClient.newCall(new Request.Builder().url(strE).get().build()).execute();
                                                if (responseExecute2.isSuccessful()) {
                                                    responseBodyBody2 = responseExecute2.body();
                                                    if (responseBodyBody2 != null) {
                                                        strString = responseBodyBody2.string();
                                                    } else {
                                                        strString = null;
                                                    }
                                                    responseExecute2.close();
                                                    responseExecute.close();
                                                } else {
                                                    cc.r rVar6 = cc.r.f5602a;
                                                    responseExecute2.close();
                                                }
                                            }
                                            cc.r rVar7 = cc.r.f5602a;
                                            responseExecute.close();
                                        } else {
                                            strE = ag.h0.E(jSONObject2.optString("link"));
                                            if (strE != null) {
                                                responseExecute2 = okHttpClient.newCall(new Request.Builder().url(strE).get().build()).execute();
                                                if (responseExecute2.isSuccessful()) {
                                                    responseBodyBody2 = responseExecute2.body();
                                                    if (responseBodyBody2 != null) {
                                                        strString = responseBodyBody2.string();
                                                    } else {
                                                        strString = null;
                                                    }
                                                    responseExecute2.close();
                                                    responseExecute.close();
                                                } else {
                                                    cc.r rVar8 = cc.r.f5602a;
                                                    responseExecute2.close();
                                                }
                                            }
                                            cc.r rVar9 = cc.r.f5602a;
                                            responseExecute.close();
                                        }
                                    }
                                    strString = null;
                                } else {
                                    strString = null;
                                }
                            }
                        } else {
                            kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
                            bg.f.p(str5, null, false, null, null, null, new e4(a0Var2, 7), 62);
                            strString = (String) a0Var2.f27018a;
                        }
                        str2 = strString;
                        if (str2 == null) {
                            bVar3.f36859a.clear();
                        } else {
                            fileWriter = new FileWriter(file4);
                            fileWriter.write(str2);
                            cc.r rVar10 = cc.r.f5602a;
                            fileWriter.close();
                            ag.g0.d(new x1(18));
                            bVar3.b(str2);
                        }
                    }
                }
                return cc.r.f5602a;
        }
    }
}
