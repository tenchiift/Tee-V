package ch;

import cc.r;
import com.unity3d.ads.core.domain.HttpClientProvider;
import com.unity3d.services.core.configuration.InitializeThread;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import jg.w;
import zc.c0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class i implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5950a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f5951b;

    public /* synthetic */ i(Object obj, int i10) {
        this.f5950a = i10;
        this.f5951b = obj;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0060  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        Object next;
        cc.j jVar;
        String str;
        Object next2;
        String str2;
        Object obj3;
        switch (this.f5950a) {
            case 0:
                w wVar = (w) this.f5951b;
                ((Integer) obj).getClass();
                ah.a.f(145758305124352L, xa.k.f36809a);
                wVar.invoke(null);
                return r.f5602a;
            case 1:
                return InitializeThread.InitializeStateLoadWeb.lambda$execute$0((HttpClientProvider) this.f5951b, (c0) obj, (gc.d) obj2);
            default:
                List list = (List) this.f5951b;
                CharSequence charSequence = (CharSequence) obj;
                int iIntValue = ((Integer) obj2).intValue();
                List list2 = list;
                if (list2.size() == 1) {
                    List list3 = list2;
                    if (list3 instanceof List) {
                        List list4 = list3;
                        int size = list4.size();
                        if (size == 0) {
                            throw new NoSuchElementException("List is empty.");
                        }
                        if (size != 1) {
                            throw new IllegalArgumentException("List has more than one element.");
                        }
                        obj3 = list4.get(0);
                    } else {
                        Iterator it = list3.iterator();
                        if (!it.hasNext()) {
                            throw new NoSuchElementException("Collection is empty.");
                        }
                        Object next3 = it.next();
                        if (it.hasNext()) {
                            throw new IllegalArgumentException("Collection has more than one element.");
                        }
                        obj3 = next3;
                    }
                    String str3 = (String) obj3;
                    int iH = xc.n.H(charSequence, str3, iIntValue, false, 4);
                    if (iH < 0) {
                        jVar = null;
                    } else {
                        jVar = new cc.j(Integer.valueOf(iH), str3);
                    }
                } else {
                    if (iIntValue < 0) {
                        iIntValue = 0;
                    }
                    uc.f fVar = new uc.f(iIntValue, charSequence.length(), 1);
                    boolean z10 = charSequence instanceof String;
                    int i10 = fVar.f34758c;
                    int i11 = fVar.f34757b;
                    if (z10) {
                        if ((i10 <= 0 || iIntValue > i11) && (i10 >= 0 || i11 > iIntValue)) {
                            jVar = null;
                        } else {
                            while (true) {
                                Iterator it2 = list2.iterator();
                                do {
                                    if (!it2.hasNext()) {
                                        next2 = null;
                                        break;
                                    }
                                    next2 = it2.next();
                                    str2 = (String) next2;
                                } while (!str2.regionMatches(0, (String) charSequence, iIntValue, str2.length()));
                                String str4 = (String) next2;
                                if (str4 != null) {
                                    jVar = new cc.j(Integer.valueOf(iIntValue), str4);
                                    break;
                                }
                                if (iIntValue != i11) {
                                    iIntValue += i10;
                                } else {
                                    jVar = null;
                                }
                            }
                        }
                    } else if ((i10 <= 0 || iIntValue > i11) && (i10 >= 0 || i11 > iIntValue)) {
                        jVar = null;
                    } else {
                        int i12 = iIntValue;
                        while (true) {
                            Iterator it3 = list2.iterator();
                            do {
                                if (!it3.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it3.next();
                                str = (String) next;
                            } while (!xc.n.Q(str, 0, charSequence, i12, str.length(), false));
                            String str5 = (String) next;
                            if (str5 == null) {
                                if (i12 == i11) {
                                    break;
                                }
                                i12 += i10;
                            } else {
                                jVar = new cc.j(Integer.valueOf(i12), str5);
                            }
                        }
                        jVar = null;
                    }
                }
                if (jVar != null) {
                    return new cc.j(jVar.f5588a, Integer.valueOf(((String) jVar.f5589b).length()));
                }
                return null;
        }
    }
}
