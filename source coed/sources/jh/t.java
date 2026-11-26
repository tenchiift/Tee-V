package jh;

import ag.h0;
import ah.d5;
import android.util.JsonReader;
import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class t {
    public final ArrayList a(String str, final j jVar, final d5.a aVar, final int i10) {
        Integer num;
        final ArrayList arrayList = new ArrayList();
        final ArrayList arrayList2 = new ArrayList();
        try {
            bg.f.p(str, null, false, null, null, null, new pc.l() { // from class: jh.o
                @Override // pc.l
                public final Object invoke(Object obj) throws IOException {
                    final j jVar2 = jVar;
                    final ArrayList arrayList3 = arrayList2;
                    final int i11 = i10;
                    final t tVar = this;
                    final d5.a aVar2 = aVar;
                    final ArrayList arrayList4 = arrayList;
                    cc.n nVar = ag.k.f605a;
                    final JsonReader jsonReaderE = ag.k.e((Reader) obj);
                    try {
                        try {
                            ag.k.d(jsonReaderE, new pc.l() { // from class: jh.p
                                /* JADX WARN: Code duplicated, block: B:27:0x0099  */
                                @Override // pc.l
                                public final Object invoke(Object obj2) throws IOException {
                                    String str2 = (String) obj2;
                                    int iHashCode = str2.hashCode();
                                    JsonReader jsonReader = jsonReaderE;
                                    j jVar3 = jVar2;
                                    if (iHashCode != 610793468) {
                                        ArrayList arrayList5 = arrayList4;
                                        if (iHashCode != 981647243) {
                                            if (iHashCode == 1432626128 && str2.equals("channels")) {
                                                kotlin.jvm.internal.a0 a0Var = new kotlin.jvm.internal.a0();
                                                cc.n nVar2 = ag.k.f605a;
                                                ag.k.a(jsonReader, new q(jVar3, jsonReader, a0Var, arrayList5, 0));
                                            } else {
                                                jsonReader.skipValue();
                                            }
                                        } else if (str2.equals("next_page_url")) {
                                            String strE = h0.E(jsonReader.nextString());
                                            if (strE != null) {
                                                arrayList3.add(strE);
                                                int i12 = i11;
                                                if (i12 < 5) {
                                                    arrayList5.addAll(tVar.a(strE, jVar3, aVar2, i12 + 1));
                                                } else {
                                                    j jVar4 = new j(jVar3, ng.j.f29079d);
                                                    studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                                                    jVar4.k(studio.scillarium.ottnavigator.b.a.a().getString(R.string.next_page));
                                                    jVar4.f25971g = 321;
                                                    jVar4.f25975l = strE;
                                                    arrayList5.add(jVar4);
                                                }
                                            }
                                        } else {
                                            jsonReader.skipValue();
                                        }
                                    } else if (str2.equals("background-image")) {
                                        String strNextString = jsonReader.nextString();
                                        if (jVar3 != null) {
                                            jVar3.f25973i = strNextString;
                                        }
                                    } else {
                                        jsonReader.skipValue();
                                    }
                                    return cc.r.f5602a;
                                }
                            });
                            cc.r rVar = cc.r.f5602a;
                            jsonReaderE.close();
                            return cc.r.f5602a;
                        } catch (Exception e10) {
                            throw e10;
                        }
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(jsonReaderE, th2);
                            throw th3;
                        }
                    }
                }
            }, 62);
            ArrayList arrayList3 = new ArrayList();
            int size = arrayList.size();
            int i11 = 0;
            while (i11 < size) {
                Object obj = arrayList.get(i11);
                i11++;
                j jVar2 = (j) obj;
                if (!dc.s.U(arrayList2, jVar2.f25975l) || ((num = jVar2.f25971g) != null && num.intValue() == 321)) {
                    arrayList3.add(obj);
                }
            }
            return arrayList3;
        } catch (Exception e10) {
            aVar.f748a.add("error (" + e10.getMessage() + ")");
            og.b0.b(e10);
            return arrayList;
        }
    }
}
