package gh;

import ag.g0;
import ag.h0;
import android.content.SharedPreferences;
import android.util.JsonReader;
import android.util.JsonToken;
import androidx.mediarouter.media.x;
import cc.r;
import dc.s;
import dc.w;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import kg.g3;
import kotlin.jvm.internal.a0;
import vh.z;

/* JADX INFO: loaded from: classes4.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f23546a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Set<String> f23547b = w.f21757a;

    public static final /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f23548a;

        static {
            int[] iArr = new int[JsonToken.values().length];
            try {
                iArr[JsonToken.BEGIN_OBJECT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            f23548a = iArr;
        }
    }

    public d(f fVar) {
        this.f23546a = fVar;
    }

    public static String a(String str, JsonReader jsonReader) throws IOException {
        if (!xc.n.z(str, ':')) {
            return str;
        }
        List listW = xc.n.W(str, new char[]{':'}, 6);
        String str2 = (String) listW.get(0);
        String str3 = (String) listW.get(1);
        String strE = z.f36032b;
        if (strE == null) {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            SharedPreferences sharedPreferencesA = s1.a.a(studio.scillarium.ottnavigator.b.a.a());
            String language = studio.scillarium.ottnavigator.a.f33449b.get("ui-lang");
            if (language == null) {
                language = Locale.getDefault().getLanguage();
            }
            strE = h0.E(sharedPreferencesA.getString(g3.f26711m1.f26789a, language));
            if (strE == null) {
                strE = language;
            }
            z.f36032b = strE;
        }
        if (kotlin.jvm.internal.l.a(str3, strE)) {
            return str2;
        }
        cc.n nVar = g0.f588c;
        jsonReader.skipValue();
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final cc.j<Map<fh.g.b, String>, String> b(final JsonReader jsonReader) {
        final HashMap map = new HashMap();
        final a0 a0Var = new a0();
        cc.n nVar = ag.k.f605a;
        ag.k.d(jsonReader, new pc.l() { // from class: gh.a
            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            /* JADX WARN: Code duplicated, block: B:112:0x02a0  */
            /* JADX WARN: Code duplicated, block: B:136:0x032f  */
            /* JADX WARN: Code duplicated, block: B:139:0x0345  */
            /* JADX WARN: Code duplicated, block: B:33:0x008f  */
            /* JADX WARN: Code duplicated, block: B:61:0x0167  */
            /* JADX WARN: Code duplicated, block: B:93:0x0232  */
            /* JADX WARN: Type inference failed for: r14v45, types: [T, java.lang.String] */
            @Override // pc.l
            public final Object invoke(Object obj) throws IOException {
                JsonReader jsonReader2 = jsonReader;
                String strA = d.a((String) obj, jsonReader2);
                if (strA == null) {
                    return r.f5602a;
                }
                d dVar = this.f23531a;
                HashMap map2 = map;
                switch (strA) {
                    case "archive_days":
                        map2.put(fh.g.b.f22939t, String.valueOf(jsonReader2.nextInt()));
                        break;
                    case "source-format":
                        fh.g.b bVar = fh.g.b.N;
                        cc.n nVar2 = ag.k.f605a;
                        map2.put(bVar, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "epg_id":
                        fh.g.b bVar2 = fh.g.b.f22930k;
                        cc.n nVar3 = ag.k.f605a;
                        map2.put(bVar2, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "runtime_attr_url":
                        fh.g.b bVar3 = fh.g.b.L;
                        cc.n nVar4 = ag.k.f605a;
                        map2.put(bVar3, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "number":
                        map2.put(fh.g.b.f22926f, String.valueOf(jsonReader2.nextInt()));
                        break;
                    case "referrer":
                        fh.g.b bVar4 = fh.g.b.A;
                        cc.n nVar5 = ag.k.f605a;
                        map2.put(bVar4, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "epg_name":
                        fh.g.b bVar5 = fh.g.b.f22931l;
                        cc.n nVar6 = ag.k.f605a;
                        map2.put(bVar5, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "audio-track":
                        fh.g.b bVar6 = fh.g.b.B;
                        cc.n nVar7 = ag.k.f605a;
                        map2.put(bVar6, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "drm_data":
                        fh.g.b bVar7 = fh.g.b.I;
                        cc.n nVar8 = ag.k.f605a;
                        map2.put(bVar7, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "drm_type":
                        fh.g.b bVar8 = fh.g.b.F;
                        cc.n nVar9 = ag.k.f605a;
                        map2.put(bVar8, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "epg_shift":
                        map2.put(fh.g.b.f22943y, String.valueOf(jsonReader2.nextInt()));
                        break;
                    case "source_format":
                        fh.g.b bVar9 = fh.g.b.N;
                        cc.n nVar10 = ag.k.f605a;
                        map2.put(bVar9, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "video-track":
                        fh.g.b bVar10 = fh.g.b.C;
                        cc.n nVar11 = ag.k.f605a;
                        map2.put(bVar10, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "url":
                        cc.n nVar12 = ag.k.f605a;
                        a0Var.f27018a = h0.E(ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "icon":
                        fh.g.b bVar11 = fh.g.b.f22932m;
                        cc.n nVar13 = ag.k.f605a;
                        map2.put(bVar11, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "name":
                        fh.g.b bVar12 = fh.g.b.f22925e;
                        cc.n nVar14 = ag.k.f605a;
                        map2.put(bVar12, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "type":
                        fh.g.b bVar13 = fh.g.b.f22941w;
                        cc.n nVar15 = ag.k.f605a;
                        map2.put(bVar13, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "category":
                        fh.g.b bVar14 = fh.g.b.f22927g;
                        cc.n nVar16 = ag.k.f605a;
                        map2.put(bVar14, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "codec":
                        fh.g.b bVar15 = fh.g.b.M;
                        cc.n nVar17 = ag.k.f605a;
                        map2.put(bVar15, ag.k.c(jsonReader2, ",", strA, dVar.f23547b));
                        break;
                    case "seek_preview":
                        fh.g.b bVar16 = fh.g.b.U;
                        cc.n nVar18 = ag.k.f605a;
                        map2.put(bVar16, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "bl_audio_track":
                        fh.g.b bVar17 = fh.g.b.D;
                        cc.n nVar19 = ag.k.f605a;
                        map2.put(bVar17, ag.k.c(jsonReader2, ",", strA, dVar.f23547b));
                        break;
                    case "audio_track":
                        fh.g.b bVar18 = fh.g.b.B;
                        cc.n nVar20 = ag.k.f605a;
                        map2.put(bVar18, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "headers":
                        JsonToken jsonTokenPeek = jsonReader2.peek();
                        if ((jsonTokenPeek == null ? -1 : d.a.f23548a[jsonTokenPeek.ordinal()]) == 1) {
                            HashMap map3 = new HashMap();
                            cc.n nVar21 = ag.k.f605a;
                            ag.k.d(jsonReader2, new b(map3, jsonReader2, strA, dVar, 0));
                            fh.g.b bVar19 = fh.g.b.K;
                            ArrayList arrayList = new ArrayList(map3.size());
                            for (Map.Entry entry : map3.entrySet()) {
                                arrayList.add(x.d("\"", (String) entry.getKey(), "\":\"", (String) entry.getValue(), "\""));
                            }
                            map2.put(bVar19, "{" + s.h0(arrayList, ",", null, null, null, 62) + "}");
                            break;
                        } else {
                            cc.n nVar22 = ag.k.f605a;
                            String strE = h0.E(ag.k.b(jsonReader2, strA, dVar.f23547b));
                            if (strE != null) {
                                map2.put(fh.g.b.J, strE);
                                break;
                            }
                        }
                    case "archive_source":
                        fh.g.b bVar20 = fh.g.b.f22937r;
                        cc.n nVar23 = ag.k.f605a;
                        map2.put(bVar20, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "bl_video_track":
                        fh.g.b bVar21 = fh.g.b.E;
                        cc.n nVar24 = ag.k.f605a;
                        map2.put(bVar21, ag.k.c(jsonReader2, ",", strA, dVar.f23547b));
                        break;
                    case "bl-audio-track":
                        fh.g.b bVar110 = fh.g.b.D;
                        cc.n nVar110 = ag.k.f605a;
                        map2.put(bVar110, ag.k.c(jsonReader2, ",", strA, dVar.f23547b));
                        break;
                    case "video_track":
                        fh.g.b bVar111 = fh.g.b.C;
                        cc.n nVar111 = ag.k.f605a;
                        map2.put(bVar111, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "bl-video-track":
                        fh.g.b bVar22 = fh.g.b.E;
                        cc.n nVar25 = ag.k.f605a;
                        map2.put(bVar22, ag.k.c(jsonReader2, ",", strA, dVar.f23547b));
                        break;
                    case "user_agent":
                        fh.g.b bVar23 = fh.g.b.f22944z;
                        cc.n nVar26 = ag.k.f605a;
                        map2.put(bVar23, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "drm_key":
                        fh.g.b bVar24 = fh.g.b.G;
                        cc.n nVar27 = ag.k.f605a;
                        map2.put(bVar24, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    case "drm_url":
                        fh.g.b bVar25 = fh.g.b.H;
                        cc.n nVar28 = ag.k.f605a;
                        map2.put(bVar25, ag.k.b(jsonReader2, strA, dVar.f23547b));
                        break;
                    default:
                        jsonReader2.skipValue();
                        cc.n nVar29 = g0.f588c;
                        break;
                }
                return r.f5602a;
            }
        });
        String str = (String) a0Var.f27018a;
        if (str == null) {
            return null;
        }
        return new cc.j(map, str);
    }
}
