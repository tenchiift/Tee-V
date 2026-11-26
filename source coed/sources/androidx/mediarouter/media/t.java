package androidx.mediarouter.media;

import android.net.Uri;
import android.util.SparseArray;
import c5.c1;
import com.applovin.adview.AppLovinFullscreenActivity;
import com.applovin.impl.mediation.ads.MaxFullscreenAdImpl;
import com.applovin.impl.p2;
import com.applovin.impl.v2;
import com.applovin.sdk.AppLovinAd;
import com.applovin.sdk.AppLovinAdLoadListener;
import com.applovin.sdk.AppLovinAdVideoPlaybackListener;
import com.google.android.exoplayer2.source.rtsp.RtspMediaSource;
import com.google.android.exoplayer2.source.rtsp.d.a;
import com.huawei.openalliance.ad.ppskit.ne;
import java.util.List;
import java.util.regex.Matcher;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class t implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3511a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f3512b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f3513c;

    public /* synthetic */ t(int i10, Object obj, Object obj2) {
        this.f3511a = i10;
        this.f3512b = obj;
        this.f3513c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        r rVar;
        q9.l0 l0VarA;
        int i10 = this.f3511a;
        Object obj = this.f3513c;
        Object obj2 = this.f3512b;
        switch (i10) {
            case 0:
                MediaRouteProviderService.b.a aVar = (MediaRouteProviderService.b.a) obj2;
                if (aVar.j.remove((String) obj) == null || (rVar = MediaRouteProviderService.b.this.f3377a.f3370d.f3446g) == null) {
                    return;
                }
                MediaRouteProviderService.f(aVar.f3381a, 5, 0, 0, aVar.a(rVar), null);
                return;
            case 1:
                ((AppLovinFullscreenActivity) obj2).a((p2) obj);
                return;
            case 2:
                ((MaxFullscreenAdImpl) obj2).c((String) obj);
                return;
            case 3:
                ((AppLovinAdLoadListener) obj2).adReceived((com.applovin.impl.sdk.ad.b) obj);
                return;
            case 4:
                v2.b((AppLovinAdVideoPlaybackListener) obj2, (AppLovinAd) obj);
                return;
            default:
                q9.r rVar2 = (q9.r) obj;
                com.google.android.exoplayer2.source.rtsp.d dVar = com.google.android.exoplayer2.source.rtsp.d.this;
                Matcher matcher = com.google.android.exoplayer2.source.rtsp.h.f9927b.matcher((CharSequence) rVar2.get(0));
                d7.a.b(matcher.matches());
                String strGroup = matcher.group(1);
                strGroup.getClass();
                int i11 = Integer.parseInt(strGroup);
                int iIndexOf = rVar2.indexOf("");
                d7.a.b(iIndexOf > 0);
                List<E> listSubList = rVar2.subList(1, iIndexOf);
                com.google.android.exoplayer2.source.rtsp.e.a aVar2 = new com.google.android.exoplayer2.source.rtsp.e.a();
                for (int i12 = 0; i12 < listSubList.size(); i12++) {
                    String str = (String) listSubList.get(i12);
                    int i13 = d7.j0.f21513a;
                    String[] strArrSplit = str.split(":\\s?", 2);
                    if (strArrSplit.length == 2) {
                        aVar2.a(strArrSplit[0], strArrSplit[1]);
                    }
                }
                com.google.android.exoplayer2.source.rtsp.e eVar = new com.google.android.exoplayer2.source.rtsp.e(aVar2);
                String strB = new o7.t(com.google.android.exoplayer2.source.rtsp.h.f9933h).b(rVar2.subList(iIndexOf + 1, rVar2.size()));
                String strB2 = eVar.b("CSeq");
                strB2.getClass();
                int i14 = Integer.parseInt(strB2);
                SparseArray<n6.i> sparseArray = dVar.f9859g;
                com.google.android.exoplayer2.source.rtsp.d.c cVar = dVar.f9860h;
                com.google.android.exoplayer2.source.rtsp.f.a aVar3 = dVar.f9853a;
                Uri uri = dVar.f9855c;
                n6.i iVar = sparseArray.get(i14);
                if (iVar == null) {
                    return;
                }
                dVar.f9859g.remove(i14);
                int i15 = iVar.f28873b;
                try {
                    if (i11 != 200) {
                        if (i11 != 401 || dVar.f9856d == null || dVar.f9865n) {
                            com.google.android.exoplayer2.source.rtsp.d.a(dVar, new RtspMediaSource.a(com.google.android.exoplayer2.source.rtsp.h.d(i15) + " " + i11));
                            return;
                        }
                        String strB3 = eVar.b("WWW-Authenticate");
                        if (strB3 == null) {
                            throw c1.b(null, "Missing WWW-Authenticate header in a 401 response.");
                        }
                        dVar.f9863l = com.google.android.exoplayer2.source.rtsp.h.b(strB3);
                        cVar.b();
                        dVar.f9865n = true;
                        return;
                    }
                    switch (i15) {
                        case 1:
                        case 3:
                        case 7:
                        case 8:
                        case 9:
                        case 11:
                        case 12:
                            return;
                        case 2:
                            n6.l lVarA = n6.m.a(strB);
                            n6.j jVarA = n6.j.f28875c;
                            String str2 = lVarA.f28882a.get("range");
                            if (str2 != null) {
                                try {
                                    jVarA = n6.j.a(str2);
                                } catch (c1 e10) {
                                    aVar3.f("SDP format error.", e10);
                                    return;
                                }
                            }
                            q9.r.a aVar4 = new q9.r.a();
                            int i16 = 0;
                            while (true) {
                                q9.l0 l0Var = lVarA.f28883b;
                                if (i16 >= l0Var.f31545d) {
                                    break;
                                }
                                n6.a aVar5 = (n6.a) l0Var.get(i16);
                                String strV = cd.f.v(aVar5.j.f28832b);
                                strV.getClass();
                                switch (strV) {
                                    case "MPEG4-GENERIC":
                                    case "AC3":
                                    case "H264":
                                        aVar4.b(new n6.h(aVar5, uri));
                                        break;
                                }
                                i16++;
                            }
                            q9.l0 l0VarC = aVar4.c();
                            if (l0VarC.isEmpty()) {
                                aVar3.f("No playable track.", null);
                                return;
                            } else {
                                aVar3.g(jVarA, l0VarC);
                                dVar.f9864m = true;
                                return;
                            }
                        case 4:
                            q9.r rVarH = q9.r.H(com.google.android.exoplayer2.source.rtsp.h.a(eVar.b("Public")));
                            if (dVar.f9862k != null) {
                                return;
                            }
                            if (!rVarH.isEmpty() && !rVarH.contains(2)) {
                                aVar3.f("DESCRIBE not supported.", null);
                                return;
                            }
                            String str3 = dVar.j;
                            cVar.getClass();
                            cVar.c(cVar.a(2, str3, q9.m0.f31547g, uri));
                            return;
                        case 5:
                            long j = dVar.f9866o;
                            if (j != -9223372036854775807L) {
                                dVar.h(c5.f.c(j));
                                return;
                            }
                            return;
                        case 6:
                            String strB4 = eVar.b(ne.f17051e);
                            n6.j jVarA2 = strB4 == null ? n6.j.f28875c : n6.j.a(strB4);
                            String strB5 = eVar.b("RTP-Info");
                            if (strB5 == null) {
                                q9.r.b bVar = q9.r.f31581b;
                                l0VarA = q9.l0.f31543e;
                            } else {
                                l0VarA = n6.k.a(uri, strB5);
                            }
                            q9.r<n6.k> rVarH2 = q9.r.H(l0VarA);
                            if (dVar.f9862k == null) {
                                com.google.android.exoplayer2.source.rtsp.d.a aVar6 = dVar.new a();
                                dVar.f9862k = aVar6;
                                if (!aVar6.f9868b) {
                                    aVar6.f9868b = true;
                                    aVar6.f9867a.postDelayed(aVar6, 30000L);
                                }
                            }
                            dVar.f9854b.c(c5.f.b(jVarA2.f28877a), rVarH2);
                            dVar.f9866o = -9223372036854775807L;
                            return;
                        case 10:
                            String strB6 = eVar.b("Session");
                            String strB7 = eVar.b("Transport");
                            if (strB6 == null || strB7 == null) {
                                throw c1.b(null, "Missing mandatory session or transport header");
                            }
                            Matcher matcher2 = com.google.android.exoplayer2.source.rtsp.h.f9929d.matcher(strB6);
                            if (!matcher2.matches()) {
                                throw c1.b(null, strB6);
                            }
                            String strGroup2 = matcher2.group(1);
                            strGroup2.getClass();
                            String strGroup3 = matcher2.group(2);
                            if (strGroup3 != null) {
                                try {
                                    Integer.parseInt(strGroup3);
                                } catch (NumberFormatException e11) {
                                    throw c1.b(e11, strB6);
                                }
                                break;
                            }
                            dVar.j = strGroup2;
                            dVar.b();
                            return;
                        default:
                            throw new IllegalStateException();
                    }
                    com.google.android.exoplayer2.source.rtsp.d.a(dVar, new RtspMediaSource.a(e));
                    return;
                } catch (c1 e12) {
                    com.google.android.exoplayer2.source.rtsp.d.a(dVar, new RtspMediaSource.a(e12));
                    return;
                }
        }
    }
}
