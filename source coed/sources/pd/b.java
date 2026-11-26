package pd;

import ag.w;
import dc.u;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.net.MulticastSocket;
import java.util.ArrayList;
import java.util.List;
import org.w3c.dom.Element;
import org.w3c.dom.Node;

/* JADX INFO: loaded from: classes3.dex */
public final class b implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public MulticastSocket f30939a;

    /* JADX WARN: Multi-variable type inference failed */
    public final void a(int i10, byte[] bArr) throws IOException {
        String strB;
        String strB2;
        String strB3;
        kd.k.a aVar = new kd.k.a(0);
        nd.c cVar = new nd.c(aVar, null);
        kd.k kVar = new kd.k(aVar, cVar);
        cVar.f(new ByteArrayInputStream(bArr, 0, i10));
        if (!kotlin.jvm.internal.l.a(kVar.b("NT"), "upnp:event") || !kotlin.jvm.internal.l.a(kVar.b("NTS"), "upnp:propchange") || (strB = kVar.b("LVL")) == null || strB.length() == 0 || (strB2 = kVar.b("SEQ")) == null || xc.k.o(strB2) == null || (strB3 = kVar.b("SVCID")) == null || strB3.length() == 0 || ((String) w.n(kVar).f5588a).length() == 0) {
            return;
        }
        String strC = cVar.c();
        List list = u.f21755a;
        if (strC != null && strC.length() != 0) {
            try {
                Element documentElement = sd.d.a(strC).getDocumentElement();
                if (kotlin.jvm.internal.l.a(documentElement.getLocalName(), "propertyset")) {
                    ArrayList arrayList = new ArrayList();
                    Node firstChild = documentElement.getFirstChild();
                    if (firstChild != null) {
                        ArrayList arrayList2 = new ArrayList();
                        sd.a aVar2 = new sd.a();
                        aVar2.f32665a = firstChild;
                        while (aVar2.hasNext()) {
                            Object next = aVar2.next();
                            if (kotlin.jvm.internal.l.a(((Element) next).getLocalName(), "property")) {
                                arrayList2.add(next);
                            }
                        }
                        ArrayList arrayList3 = new ArrayList();
                        int size = arrayList2.size();
                        int i11 = 0;
                        int i12 = 0;
                        while (i12 < size) {
                            Object obj = arrayList2.get(i12);
                            i12++;
                            Node firstChild2 = ((Element) obj).getFirstChild();
                            dc.p.P(firstChild2 != null ? new sd.e(firstChild2) : list, arrayList3);
                        }
                        int size2 = arrayList3.size();
                        while (i11 < size2) {
                            Object obj2 = arrayList3.get(i11);
                            i11++;
                            Element element = (Element) obj2;
                            String localName = element.getLocalName();
                            if (localName != null && localName.length() != 0) {
                                arrayList.add(new cc.j(localName, element.getTextContent()));
                            }
                        }
                    }
                    list = arrayList;
                }
            } catch (Exception unused) {
            }
        }
        if (!list.isEmpty()) {
            throw null;
        }
    }

    public final void b(MulticastSocket multicastSocket) throws IOException {
        throw null;
    }

    @Override // java.lang.Runnable
    public final void run() {
        throw null;
    }
}
