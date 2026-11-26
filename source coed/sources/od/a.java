package od;

import com.ctc.wstx.cfg.XmlConsts;
import com.google.android.gms.common.api.internal.n;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.constant.av;
import com.unity3d.services.ads.gmascar.utils.ScarConstants;
import java.io.IOException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.NoSuchElementException;
import javax.xml.parsers.ParserConfigurationException;
import kd.g;
import kd.h;
import kd.q;
import kotlin.jvm.internal.l;
import ld.f;
import ld.v;
import ld.w;
import ld.x;
import ld.z;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;
import sd.d;
import xc.k;

/* JADX INFO: loaded from: classes3.dex */
public final class a {
    public static void a(h hVar, v.a aVar) throws ParserConfigurationException, SAXException, IOException {
        int i10 = g.f26444a;
        URL urlB = g.b(aVar.f27756n.c(), aVar.f27744a);
        String strC = hVar.b(urlB).f26469b.c();
        if (strC.length() == 0) {
            throw new IOException("download error: " + urlB);
        }
        q qVar = aVar.f27756n;
        aVar.f27745b = strC;
        Element elementC = n.c("device", d.a(strC).getDocumentElement());
        if (elementC == null) {
            throw new IOException();
        }
        c(aVar, elementC);
        b(hVar, aVar);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0043  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static void b(h hVar, v.a aVar) throws ParserConfigurationException, SAXException, IOException {
        ArrayList arrayList;
        int i10;
        Node firstChild;
        Node firstChild2;
        ArrayList arrayList2;
        int i11;
        Node firstChild3;
        ArrayList arrayList3;
        int i12;
        ArrayList arrayList4 = aVar.j;
        int size = arrayList4.size();
        int i13 = 0;
        while (i13 < size) {
            Object obj = arrayList4.get(i13);
            i13++;
            x.a aVar2 = (x.a) obj;
            String str = aVar2.f27774c;
            if (str == null) {
                throw new IOException("scpdUrl is null");
            }
            if (str.equals("/ssdp/notfound")) {
                arrayList = arrayList4;
                i10 = size;
            } else {
                String str2 = aVar.f27751h;
                if (str2 == null) {
                    str2 = aVar.f27744a;
                }
                String strC = hVar.b(g.a(aVar.f27756n.c(), str2, str)).f26469b.c();
                if (strC.length() == 0) {
                    arrayList = arrayList4;
                    i10 = size;
                } else {
                    aVar2.f27777f = strC;
                    Document documentA = d.a(strC);
                    NodeList elementsByTagName = documentA.getElementsByTagName("action");
                    int i14 = 0;
                    while (i14 < elementsByTagName.getLength()) {
                        int i15 = i14 + 1;
                        Element element = (Element) elementsByTagName.item(i14);
                        ld.a.C0272a c0272a = new ld.a.C0272a();
                        Node firstChild4 = element.getFirstChild();
                        if (firstChild4 != null) {
                            while (true) {
                                for (Node nextSibling = firstChild4; nextSibling != null; nextSibling = nextSibling.getNextSibling()) {
                                    if (nextSibling instanceof Element) {
                                        firstChild4 = nextSibling;
                                        break;
                                    }
                                }
                                if (!(firstChild4 instanceof Element)) {
                                    break;
                                }
                                for (Node nextSibling2 = firstChild4; nextSibling2 != null; nextSibling2 = nextSibling2.getNextSibling()) {
                                    if (nextSibling2 instanceof Element) {
                                        firstChild4 = nextSibling2;
                                        break;
                                    }
                                }
                                if (!(firstChild4 instanceof Element)) {
                                    firstChild4 = null;
                                }
                                Element element2 = (Element) firstChild4;
                                if (element2 == null) {
                                    throw new NoSuchElementException();
                                }
                                Node nextSibling3 = element2.getNextSibling();
                                String localName = element2.getLocalName();
                                if (localName != null) {
                                    int iHashCode = localName.hashCode();
                                    if (iHashCode != 3373707) {
                                        if (iHashCode == 552328443 && localName.equals("argumentList") && (firstChild3 = element2.getFirstChild()) != null) {
                                            while (true) {
                                                for (Node nextSibling4 = firstChild3; nextSibling4 != null; nextSibling4 = nextSibling4.getNextSibling()) {
                                                    if (nextSibling4 instanceof Element) {
                                                        firstChild3 = nextSibling4;
                                                        break;
                                                    }
                                                }
                                                if (!(firstChild3 instanceof Element)) {
                                                    break;
                                                }
                                                for (Node nextSibling5 = firstChild3; nextSibling5 != null; nextSibling5 = nextSibling5.getNextSibling()) {
                                                    if (nextSibling5 instanceof Element) {
                                                        firstChild3 = nextSibling5;
                                                        break;
                                                    }
                                                }
                                                if (!(firstChild3 instanceof Element)) {
                                                    firstChild3 = null;
                                                }
                                                Element element3 = (Element) firstChild3;
                                                if (element3 == null) {
                                                    throw new NoSuchElementException();
                                                }
                                                Node nextSibling6 = element3.getNextSibling();
                                                if (l.a(element3.getLocalName(), "argument")) {
                                                    f.a aVar3 = new f.a();
                                                    Node firstChild5 = element3.getFirstChild();
                                                    if (firstChild5 != null) {
                                                        while (true) {
                                                            Node nextSibling7 = firstChild5;
                                                            while (true) {
                                                                if (nextSibling7 == null) {
                                                                    arrayList3 = arrayList4;
                                                                    break;
                                                                }
                                                                arrayList3 = arrayList4;
                                                                if (nextSibling7 instanceof Element) {
                                                                    firstChild5 = nextSibling7;
                                                                    break;
                                                                } else {
                                                                    nextSibling7 = nextSibling7.getNextSibling();
                                                                    arrayList4 = arrayList3;
                                                                }
                                                            }
                                                            if (!(firstChild5 instanceof Element)) {
                                                                break;
                                                            }
                                                            for (Node nextSibling8 = firstChild5; nextSibling8 != null; nextSibling8 = nextSibling8.getNextSibling()) {
                                                                if (nextSibling8 instanceof Element) {
                                                                    firstChild5 = nextSibling8;
                                                                    break;
                                                                }
                                                            }
                                                            if (!(firstChild5 instanceof Element)) {
                                                                firstChild5 = null;
                                                            }
                                                            Element element4 = (Element) firstChild5;
                                                            if (element4 == null) {
                                                                throw new NoSuchElementException();
                                                            }
                                                            Node nextSibling9 = element4.getNextSibling();
                                                            String localName2 = element4.getLocalName();
                                                            String textContent = element4.getTextContent();
                                                            int iHashCode2 = localName2.hashCode();
                                                            int i16 = size;
                                                            if (iHashCode2 != -962590849) {
                                                                if (iHashCode2 != -775500862) {
                                                                    if (iHashCode2 == 3373707 && localName2.equals("name")) {
                                                                        aVar3.f27688a = textContent;
                                                                    }
                                                                } else if (localName2.equals("relatedStateVariable")) {
                                                                    aVar3.f27690c = textContent;
                                                                }
                                                            } else if (localName2.equals("direction")) {
                                                                aVar3.f27689b = ScarConstants.IN_SIGNAL_KEY.equalsIgnoreCase(textContent);
                                                            }
                                                            arrayList4 = arrayList3;
                                                            firstChild5 = nextSibling9;
                                                            size = i16;
                                                        }
                                                    } else {
                                                        arrayList3 = arrayList4;
                                                    }
                                                    i12 = size;
                                                    c0272a.f27673c.add(aVar3);
                                                } else {
                                                    arrayList3 = arrayList4;
                                                    i12 = size;
                                                }
                                                firstChild3 = nextSibling6;
                                                arrayList4 = arrayList3;
                                                size = i12;
                                            }
                                        }
                                        arrayList2 = arrayList4;
                                        i11 = size;
                                    } else {
                                        arrayList2 = arrayList4;
                                        i11 = size;
                                        if (localName.equals("name")) {
                                            c0272a.f27672b = element2.getTextContent();
                                        }
                                    }
                                } else {
                                    arrayList2 = arrayList4;
                                    i11 = size;
                                }
                                firstChild4 = nextSibling3;
                                arrayList4 = arrayList2;
                                size = i11;
                            }
                        }
                        aVar2.f27778g.add(c0272a);
                        i14 = i15;
                        arrayList4 = arrayList4;
                        size = size;
                    }
                    arrayList = arrayList4;
                    i10 = size;
                    NodeList elementsByTagName2 = documentA.getElementsByTagName("stateVariable");
                    int i17 = 0;
                    while (i17 < elementsByTagName2.getLength()) {
                        int i18 = i17 + 1;
                        Element element5 = (Element) elementsByTagName2.item(i17);
                        z.a aVar4 = new z.a();
                        aVar4.f27785a = !xc.l.r(element5.getAttribute("sendEvents"), XmlConsts.XML_SA_NO);
                        xc.l.r(element5.getAttribute("multicast"), XmlConsts.XML_SA_YES);
                        Node firstChild6 = element5.getFirstChild();
                        ArrayList arrayList5 = aVar4.f27788d;
                        if (firstChild6 != null) {
                            while (true) {
                                for (Node nextSibling10 = firstChild6; nextSibling10 != null; nextSibling10 = nextSibling10.getNextSibling()) {
                                    if (nextSibling10 instanceof Element) {
                                        firstChild6 = nextSibling10;
                                        break;
                                    }
                                }
                                if (!(firstChild6 instanceof Element)) {
                                    break;
                                }
                                for (Node nextSibling11 = firstChild6; nextSibling11 != null; nextSibling11 = nextSibling11.getNextSibling()) {
                                    if (nextSibling11 instanceof Element) {
                                        firstChild6 = nextSibling11;
                                        break;
                                    }
                                }
                                if (!(firstChild6 instanceof Element)) {
                                    firstChild6 = null;
                                }
                                Element element6 = (Element) firstChild6;
                                if (element6 == null) {
                                    throw new NoSuchElementException();
                                }
                                Node nextSibling12 = element6.getNextSibling();
                                String localName3 = element6.getLocalName();
                                if (localName3 != null) {
                                    switch (localName3.hashCode()) {
                                        case -1831673324:
                                            if (localName3.equals("allowedValueRange") && (firstChild = element6.getFirstChild()) != null) {
                                                while (true) {
                                                    for (Node nextSibling13 = firstChild; nextSibling13 != null; nextSibling13 = nextSibling13.getNextSibling()) {
                                                        if (nextSibling13 instanceof Element) {
                                                            firstChild = nextSibling13;
                                                            break;
                                                        }
                                                    }
                                                    if (!(firstChild instanceof Element)) {
                                                        break;
                                                    }
                                                    for (Node nextSibling14 = firstChild; nextSibling14 != null; nextSibling14 = nextSibling14.getNextSibling()) {
                                                        if (nextSibling14 instanceof Element) {
                                                            firstChild = nextSibling14;
                                                            break;
                                                        }
                                                    }
                                                    if (!(firstChild instanceof Element)) {
                                                        firstChild = null;
                                                    }
                                                    Element element7 = (Element) firstChild;
                                                    if (element7 == null) {
                                                        throw new NoSuchElementException();
                                                    }
                                                    Node nextSibling15 = element7.getNextSibling();
                                                    String localName4 = element7.getLocalName();
                                                    element7.getTextContent();
                                                    int iHashCode3 = localName4.hashCode();
                                                    if (iHashCode3 == 3540684) {
                                                        localName4.equals("step");
                                                    } else if (iHashCode3 == 844740128) {
                                                        localName4.equals("maximum");
                                                    } else if (iHashCode3 == 1064538126) {
                                                        localName4.equals("minimum");
                                                    }
                                                    firstChild = nextSibling15;
                                                }
                                            }
                                            break;
                                        case -659125328:
                                            if (localName3.equals("defaultValue")) {
                                                aVar4.f27789e = element6.getTextContent();
                                            }
                                            break;
                                        case 3373707:
                                            if (localName3.equals("name")) {
                                                aVar4.f27786b = element6.getTextContent();
                                            }
                                            break;
                                        case 494932199:
                                            if (localName3.equals("allowedValueList") && (firstChild2 = element6.getFirstChild()) != null) {
                                                while (true) {
                                                    for (Node nextSibling16 = firstChild2; nextSibling16 != null; nextSibling16 = nextSibling16.getNextSibling()) {
                                                        if (nextSibling16 instanceof Element) {
                                                            firstChild2 = nextSibling16;
                                                            break;
                                                        }
                                                    }
                                                    if (!(firstChild2 instanceof Element)) {
                                                        break;
                                                    }
                                                    for (Node nextSibling17 = firstChild2; nextSibling17 != null; nextSibling17 = nextSibling17.getNextSibling()) {
                                                        if (nextSibling17 instanceof Element) {
                                                            firstChild2 = nextSibling17;
                                                            break;
                                                        }
                                                    }
                                                    if (!(firstChild2 instanceof Element)) {
                                                        firstChild2 = null;
                                                    }
                                                    Element element8 = (Element) firstChild2;
                                                    if (element8 == null) {
                                                        throw new NoSuchElementException();
                                                    }
                                                    Node nextSibling18 = element8.getNextSibling();
                                                    if ("allowedValue".equals(element8.getLocalName())) {
                                                        arrayList5.add(element8.getTextContent());
                                                    }
                                                    firstChild2 = nextSibling18;
                                                }
                                            }
                                            break;
                                        case 1789070852:
                                            if (localName3.equals("dataType")) {
                                                aVar4.f27787c = element6.getTextContent();
                                            }
                                            break;
                                    }
                                }
                                firstChild6 = nextSibling12;
                            }
                        }
                        String str3 = aVar4.f27786b;
                        if (str3 == null) {
                            throw new IllegalStateException("name must be set.");
                        }
                        if (aVar4.f27787c == null) {
                            throw new IllegalStateException("dataType must be set.");
                        }
                        aVar2.f27779h.add(new z(arrayList5, aVar4.f27785a, str3, aVar4.f27789e));
                        i17 = i18;
                    }
                }
            }
            arrayList4 = arrayList;
            size = i10;
        }
        Iterator it = ((Iterable) aVar.f27753k).iterator();
        while (it.hasNext()) {
            b(hVar, (v.a) it.next());
        }
    }

    /* JADX WARN: Code duplicated, block: B:234:0x0310  */
    /* JADX WARN: Code duplicated, block: B:237:0x031d  */
    /* JADX WARN: Code duplicated, block: B:241:0x0328  */
    /* JADX WARN: Code duplicated, block: B:245:0x033c  */
    /* JADX WARN: Code duplicated, block: B:246:0x0344  */
    /* JADX WARN: Code duplicated, block: B:248:0x034c  */
    /* JADX WARN: Code duplicated, block: B:249:0x034f  */
    /* JADX WARN: Code duplicated, block: B:251:0x0357  */
    /* JADX WARN: Code duplicated, block: B:252:0x035a  */
    /* JADX WARN: Code duplicated, block: B:254:0x0362  */
    /* JADX WARN: Code duplicated, block: B:255:0x0365  */
    /* JADX WARN: Code duplicated, block: B:256:0x036c  */
    /* JADX WARN: Code duplicated, block: B:257:0x0373  */
    /* JADX WARN: Code duplicated, block: B:258:0x037a  */
    /* JADX WARN: Code duplicated, block: B:259:0x0381  */
    /* JADX WARN: Code duplicated, block: B:261:0x0389  */
    /* JADX WARN: Code duplicated, block: B:262:0x038c  */
    /* JADX WARN: Code duplicated, block: B:263:0x0393  */
    /* JADX WARN: Code duplicated, block: B:264:0x039a  */
    /* JADX WARN: Code duplicated, block: B:266:0x03a2  */
    /* JADX WARN: Code duplicated, block: B:267:0x03a5  */
    /* JADX WARN: Code duplicated, block: B:269:0x03ad  */
    /* JADX WARN: Code duplicated, block: B:293:0x03af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:295:0x03af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:297:0x03af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:303:0x03af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:307:0x03af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:309:0x03af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:310:0x03af A[DONT_GENERATE, SYNTHETIC] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public static void c(v.a aVar, Element element) {
        String namespaceURI;
        String textContent;
        LinkedHashMap linkedHashMap;
        Map linkedHashMap2;
        Node firstChild = element.getFirstChild();
        if (firstChild == null) {
            return;
        }
        while (true) {
            for (Node nextSibling = firstChild; nextSibling != null; nextSibling = nextSibling.getNextSibling()) {
                if (nextSibling instanceof Element) {
                    firstChild = nextSibling;
                    break;
                }
            }
            if (!(firstChild instanceof Element)) {
                return;
            }
            for (Node nextSibling2 = firstChild; nextSibling2 != null; nextSibling2 = nextSibling2.getNextSibling()) {
                if (nextSibling2 instanceof Element) {
                    firstChild = nextSibling2;
                    break;
                }
            }
            if (!(firstChild instanceof Element)) {
                firstChild = null;
            }
            Element element2 = (Element) firstChild;
            if (element2 == null) {
                throw new NoSuchElementException();
            }
            Node nextSibling3 = element2.getNextSibling();
            String localName = element2.getLocalName();
            if (localName == null) {
                namespaceURI = element2.getNamespaceURI();
                textContent = element2.getTextContent();
                linkedHashMap = aVar.f27754l;
                if (namespaceURI == null) {
                    namespaceURI = "";
                }
                linkedHashMap2 = (Map) linkedHashMap.get(namespaceURI);
                if (linkedHashMap2 == null) {
                    linkedHashMap2 = new LinkedHashMap();
                    linkedHashMap.put(namespaceURI, linkedHashMap2);
                }
                linkedHashMap2.put(localName, textContent);
                switch (localName.hashCode()) {
                    case -2010829484:
                        if (localName.equals("modelName")) {
                            aVar.f27750g = textContent;
                        }
                        break;
                    case -1969347631:
                        if (localName.equals("manufacturer")) {
                            aVar.f27749f = textContent;
                        }
                        break;
                    case -1859924717:
                        localName.equals("modelDescription");
                        break;
                    case -619048570:
                        localName.equals("modelURL");
                        break;
                    case 83871:
                        if (localName.equals("UDN")) {
                            aVar.f27746c = textContent;
                        }
                        break;
                    case 84232:
                        localName.equals("UPC");
                        break;
                    case 83787357:
                        localName.equals("serialNumber");
                        break;
                    case 346619858:
                        localName.equals("modelNumber");
                        break;
                    case 418072542:
                        localName.equals("manufacturerURL");
                        break;
                    case 461933014:
                        if (localName.equals("friendlyName")) {
                            aVar.f27748e = textContent;
                        }
                        break;
                    case 548242624:
                        if (localName.equals("URLBase")) {
                            aVar.f27751h = textContent;
                        }
                        break;
                    case 781190832:
                        if (localName.equals(av.f13202e)) {
                            aVar.f27747d = textContent;
                        }
                        break;
                    case 1714273269:
                        localName.equals("presentationURL");
                        break;
                }
            } else {
                int iHashCode = localName.hashCode();
                if (iHashCode == -1928623885) {
                    if (!localName.equals("serviceList")) {
                        namespaceURI = element2.getNamespaceURI();
                        textContent = element2.getTextContent();
                        linkedHashMap = aVar.f27754l;
                        if (namespaceURI == null) {
                            namespaceURI = "";
                        }
                        linkedHashMap2 = (Map) linkedHashMap.get(namespaceURI);
                        if (linkedHashMap2 == null) {
                            linkedHashMap2 = new LinkedHashMap();
                            linkedHashMap.put(namespaceURI, linkedHashMap2);
                        }
                        linkedHashMap2.put(localName, textContent);
                        switch (localName.hashCode()) {
                            case -2010829484:
                                if (localName.equals("modelName")) {
                                    aVar.f27750g = textContent;
                                }
                                break;
                            case -1969347631:
                                if (localName.equals("manufacturer")) {
                                    aVar.f27749f = textContent;
                                }
                                break;
                            case -1859924717:
                                localName.equals("modelDescription");
                                break;
                            case -619048570:
                                localName.equals("modelURL");
                                break;
                            case 83871:
                                if (localName.equals("UDN")) {
                                    aVar.f27746c = textContent;
                                }
                                break;
                            case 84232:
                                localName.equals("UPC");
                                break;
                            case 83787357:
                                localName.equals("serialNumber");
                                break;
                            case 346619858:
                                localName.equals("modelNumber");
                                break;
                            case 418072542:
                                localName.equals("manufacturerURL");
                                break;
                            case 461933014:
                                if (localName.equals("friendlyName")) {
                                    aVar.f27748e = textContent;
                                }
                                break;
                            case 548242624:
                                if (localName.equals("URLBase")) {
                                    aVar.f27751h = textContent;
                                }
                                break;
                            case 781190832:
                                if (localName.equals(av.f13202e)) {
                                    aVar.f27747d = textContent;
                                }
                                break;
                            case 1714273269:
                                localName.equals("presentationURL");
                                break;
                        }
                    } else {
                        Node firstChild2 = element2.getFirstChild();
                        if (firstChild2 != null) {
                            while (true) {
                                for (Node nextSibling4 = firstChild2; nextSibling4 != null; nextSibling4 = nextSibling4.getNextSibling()) {
                                    if (nextSibling4 instanceof Element) {
                                        firstChild2 = nextSibling4;
                                        break;
                                    }
                                }
                                if (!(firstChild2 instanceof Element)) {
                                    break;
                                }
                                for (Node nextSibling5 = firstChild2; nextSibling5 != null; nextSibling5 = nextSibling5.getNextSibling()) {
                                    if (nextSibling5 instanceof Element) {
                                        firstChild2 = nextSibling5;
                                        break;
                                    }
                                }
                                if (!(firstChild2 instanceof Element)) {
                                    firstChild2 = null;
                                }
                                Element element3 = (Element) firstChild2;
                                if (element3 == null) {
                                    throw new NoSuchElementException();
                                }
                                Node nextSibling6 = element3.getNextSibling();
                                if (l.a(element3.getLocalName(), WiseOpenHianalyticsData.UNION_SERVICE)) {
                                    x.a aVar2 = new x.a();
                                    Node firstChild3 = element3.getFirstChild();
                                    if (firstChild3 != null) {
                                        while (true) {
                                            for (Node nextSibling7 = firstChild3; nextSibling7 != null; nextSibling7 = nextSibling7.getNextSibling()) {
                                                if (nextSibling7 instanceof Element) {
                                                    firstChild3 = nextSibling7;
                                                    break;
                                                }
                                            }
                                            if (!(firstChild3 instanceof Element)) {
                                                break;
                                            }
                                            for (Node nextSibling8 = firstChild3; nextSibling8 != null; nextSibling8 = nextSibling8.getNextSibling()) {
                                                if (nextSibling8 instanceof Element) {
                                                    firstChild3 = nextSibling8;
                                                    break;
                                                }
                                            }
                                            if (!(firstChild3 instanceof Element)) {
                                                firstChild3 = null;
                                            }
                                            Element element4 = (Element) firstChild3;
                                            if (element4 == null) {
                                                throw new NoSuchElementException();
                                            }
                                            Node nextSibling9 = element4.getNextSibling();
                                            String localName2 = element4.getLocalName();
                                            String textContent2 = element4.getTextContent();
                                            switch (localName2.hashCode()) {
                                                case -1928370289:
                                                    if (localName2.equals("serviceType")) {
                                                        aVar2.f27772a = textContent2;
                                                    }
                                                    break;
                                                case -1652460917:
                                                    if (localName2.equals("SCPDURL")) {
                                                        aVar2.f27774c = textContent2;
                                                    }
                                                    break;
                                                case -194185552:
                                                    if (localName2.equals("serviceId")) {
                                                        aVar2.f27773b = textContent2;
                                                    }
                                                    break;
                                                case 107570761:
                                                    if (localName2.equals("eventSubURL")) {
                                                        aVar2.f27776e = textContent2;
                                                    }
                                                    break;
                                                case 637405906:
                                                    if (localName2.equals("controlURL")) {
                                                        aVar2.f27775d = textContent2;
                                                    }
                                                    break;
                                            }
                                            firstChild3 = nextSibling9;
                                        }
                                    }
                                    aVar.j.add(aVar2);
                                }
                                firstChild2 = nextSibling6;
                            }
                        } else {
                            continue;
                        }
                    }
                } else if (iHashCode == -738165577) {
                    if (!localName.equals("iconList")) {
                        namespaceURI = element2.getNamespaceURI();
                        textContent = element2.getTextContent();
                        linkedHashMap = aVar.f27754l;
                        if (namespaceURI == null) {
                            namespaceURI = "";
                        }
                        linkedHashMap2 = (Map) linkedHashMap.get(namespaceURI);
                        if (linkedHashMap2 == null) {
                            linkedHashMap2 = new LinkedHashMap();
                            linkedHashMap.put(namespaceURI, linkedHashMap2);
                        }
                        linkedHashMap2.put(localName, textContent);
                        switch (localName.hashCode()) {
                            case -2010829484:
                                if (localName.equals("modelName")) {
                                    aVar.f27750g = textContent;
                                }
                                break;
                            case -1969347631:
                                if (localName.equals("manufacturer")) {
                                    aVar.f27749f = textContent;
                                }
                                break;
                            case -1859924717:
                                localName.equals("modelDescription");
                                break;
                            case -619048570:
                                localName.equals("modelURL");
                                break;
                            case 83871:
                                if (localName.equals("UDN")) {
                                    aVar.f27746c = textContent;
                                }
                                break;
                            case 84232:
                                localName.equals("UPC");
                                break;
                            case 83787357:
                                localName.equals("serialNumber");
                                break;
                            case 346619858:
                                localName.equals("modelNumber");
                                break;
                            case 418072542:
                                localName.equals("manufacturerURL");
                                break;
                            case 461933014:
                                if (localName.equals("friendlyName")) {
                                    aVar.f27748e = textContent;
                                }
                                break;
                            case 548242624:
                                if (localName.equals("URLBase")) {
                                    aVar.f27751h = textContent;
                                }
                                break;
                            case 781190832:
                                if (localName.equals(av.f13202e)) {
                                    aVar.f27747d = textContent;
                                }
                                break;
                            case 1714273269:
                                localName.equals("presentationURL");
                                break;
                        }
                    } else {
                        Node firstChild4 = element2.getFirstChild();
                        if (firstChild4 != null) {
                            while (true) {
                                for (Node nextSibling10 = firstChild4; nextSibling10 != null; nextSibling10 = nextSibling10.getNextSibling()) {
                                    if (nextSibling10 instanceof Element) {
                                        firstChild4 = nextSibling10;
                                        break;
                                    }
                                }
                                if (!(firstChild4 instanceof Element)) {
                                    break;
                                }
                                for (Node nextSibling11 = firstChild4; nextSibling11 != null; nextSibling11 = nextSibling11.getNextSibling()) {
                                    if (nextSibling11 instanceof Element) {
                                        firstChild4 = nextSibling11;
                                        break;
                                    }
                                }
                                if (!(firstChild4 instanceof Element)) {
                                    firstChild4 = null;
                                }
                                Element element5 = (Element) firstChild4;
                                if (element5 == null) {
                                    throw new NoSuchElementException();
                                }
                                Node nextSibling12 = element5.getNextSibling();
                                if (l.a(element5.getLocalName(), "icon")) {
                                    w.a aVar3 = new w.a();
                                    Node firstChild5 = element5.getFirstChild();
                                    if (firstChild5 != null) {
                                        while (true) {
                                            for (Node nextSibling13 = firstChild5; nextSibling13 != null; nextSibling13 = nextSibling13.getNextSibling()) {
                                                if (nextSibling13 instanceof Element) {
                                                    firstChild5 = nextSibling13;
                                                    break;
                                                }
                                            }
                                            if (!(firstChild5 instanceof Element)) {
                                                break;
                                            }
                                            for (Node nextSibling14 = firstChild5; nextSibling14 != null; nextSibling14 = nextSibling14.getNextSibling()) {
                                                if (nextSibling14 instanceof Element) {
                                                    firstChild5 = nextSibling14;
                                                    break;
                                                }
                                            }
                                            if (!(firstChild5 instanceof Element)) {
                                                firstChild5 = null;
                                            }
                                            Element element6 = (Element) firstChild5;
                                            if (element6 == null) {
                                                throw new NoSuchElementException();
                                            }
                                            Node nextSibling15 = element6.getNextSibling();
                                            String localName3 = element6.getLocalName();
                                            String textContent3 = element6.getTextContent();
                                            switch (localName3.hashCode()) {
                                                case -1391167122:
                                                    if (localName3.equals("mimetype")) {
                                                        aVar3.f27760a = textContent3;
                                                    }
                                                    break;
                                                case -1221029593:
                                                    if (localName3.equals("height")) {
                                                        Integer numN = k.n(10, textContent3);
                                                        aVar3.f27761b = numN != null ? numN.intValue() : 0;
                                                    }
                                                    break;
                                                case 116079:
                                                    if (localName3.equals("url")) {
                                                        aVar3.f27764e = textContent3;
                                                    }
                                                    break;
                                                case 95472323:
                                                    if (localName3.equals("depth")) {
                                                        Integer numN2 = k.n(10, textContent3);
                                                        aVar3.f27763d = numN2 != null ? numN2.intValue() : 0;
                                                    }
                                                    break;
                                                case 113126854:
                                                    if (localName3.equals("width")) {
                                                        Integer numN3 = k.n(10, textContent3);
                                                        aVar3.f27762c = numN3 != null ? numN3.intValue() : 0;
                                                    }
                                                    break;
                                            }
                                            firstChild5 = nextSibling15;
                                        }
                                    }
                                    if (aVar3.f27760a == null) {
                                        throw new IllegalStateException("mimetype must be set.");
                                    }
                                    int i10 = aVar3.f27762c;
                                    if (i10 <= 0) {
                                        throw new IllegalStateException(("width must be > 0. actually " + aVar3.f27762c).toString());
                                    }
                                    int i11 = aVar3.f27761b;
                                    if (i11 <= 0) {
                                        throw new IllegalStateException(("height must be > 0. actually " + aVar3.f27761b).toString());
                                    }
                                    if (aVar3.f27763d <= 0) {
                                        throw new IllegalStateException(("depth must be > 0. actually " + aVar3.f27763d).toString());
                                    }
                                    String str = aVar3.f27764e;
                                    if (str == null) {
                                        throw new IllegalStateException("url must be set.");
                                    }
                                    aVar.f27752i.add(new w(i11, i10, str));
                                }
                                firstChild4 = nextSibling12;
                            }
                        } else {
                            continue;
                        }
                    }
                } else if (iHashCode != 780937236 || !localName.equals("deviceList")) {
                    namespaceURI = element2.getNamespaceURI();
                    textContent = element2.getTextContent();
                    linkedHashMap = aVar.f27754l;
                    if (namespaceURI == null) {
                        namespaceURI = "";
                    }
                    linkedHashMap2 = (Map) linkedHashMap.get(namespaceURI);
                    if (linkedHashMap2 == null) {
                        linkedHashMap2 = new LinkedHashMap();
                        linkedHashMap.put(namespaceURI, linkedHashMap2);
                    }
                    linkedHashMap2.put(localName, textContent);
                    switch (localName.hashCode()) {
                        case -2010829484:
                            if (localName.equals("modelName")) {
                                aVar.f27750g = textContent;
                            }
                            break;
                        case -1969347631:
                            if (localName.equals("manufacturer")) {
                                aVar.f27749f = textContent;
                            }
                            break;
                        case -1859924717:
                            localName.equals("modelDescription");
                            break;
                        case -619048570:
                            localName.equals("modelURL");
                            break;
                        case 83871:
                            if (localName.equals("UDN")) {
                                aVar.f27746c = textContent;
                            }
                            break;
                        case 84232:
                            localName.equals("UPC");
                            break;
                        case 83787357:
                            localName.equals("serialNumber");
                            break;
                        case 346619858:
                            localName.equals("modelNumber");
                            break;
                        case 418072542:
                            localName.equals("manufacturerURL");
                            break;
                        case 461933014:
                            if (localName.equals("friendlyName")) {
                                aVar.f27748e = textContent;
                            }
                            break;
                        case 548242624:
                            if (localName.equals("URLBase")) {
                                aVar.f27751h = textContent;
                            }
                            break;
                        case 781190832:
                            if (localName.equals(av.f13202e)) {
                                aVar.f27747d = textContent;
                            }
                            break;
                        case 1714273269:
                            localName.equals("presentationURL");
                            break;
                    }
                } else {
                    ArrayList arrayList = new ArrayList();
                    Node firstChild6 = element2.getFirstChild();
                    if (firstChild6 != null) {
                        while (true) {
                            for (Node nextSibling16 = firstChild6; nextSibling16 != null; nextSibling16 = nextSibling16.getNextSibling()) {
                                if (nextSibling16 instanceof Element) {
                                    firstChild6 = nextSibling16;
                                    break;
                                }
                            }
                            if (!(firstChild6 instanceof Element)) {
                                break;
                            }
                            for (Node nextSibling17 = firstChild6; nextSibling17 != null; nextSibling17 = nextSibling17.getNextSibling()) {
                                if (nextSibling17 instanceof Element) {
                                    firstChild6 = nextSibling17;
                                    break;
                                }
                            }
                            if (!(firstChild6 instanceof Element)) {
                                firstChild6 = null;
                            }
                            Element element7 = (Element) firstChild6;
                            if (element7 == null) {
                                throw new NoSuchElementException();
                            }
                            Node nextSibling18 = element7.getNextSibling();
                            if (l.a(element7.getLocalName(), "device")) {
                                v.a aVar4 = new v.a(aVar.f27755m, aVar.f27756n);
                                aVar4.f27745b = aVar.f27745b;
                                aVar4.f27751h = aVar.f27751h;
                                c(aVar4, element7);
                                arrayList.add(aVar4);
                            }
                            firstChild6 = nextSibling18;
                        }
                    }
                    aVar.f27753k = arrayList;
                }
            }
            firstChild = nextSibling3;
        }
    }
}
