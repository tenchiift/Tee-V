package ld;

import com.huawei.openalliance.ad.constant.av;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.NoSuchElementException;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes3.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f27682a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f27683b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map<String, kd.b> f27684c;

    public e(a aVar) {
        this.f27682a = aVar.f27668b;
        this.f27683b = aVar.f27669c;
        this.f27684c = aVar.f27670d;
    }

    public static LinkedHashMap b(String str) throws ParserConfigurationException, SAXException, IOException {
        Element elementC;
        Node firstChild;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Element elementC2 = com.google.android.gms.common.api.internal.n.c("Body", sd.d.a(str).getDocumentElement());
        if (elementC2 == null || (elementC = com.google.android.gms.common.api.internal.n.c("Fault", elementC2)) == null) {
            throw new IOException("no response tag");
        }
        Node firstChild2 = elementC.getFirstChild();
        if (firstChild2 != null) {
            while (true) {
                for (Node nextSibling = firstChild2; nextSibling != null; nextSibling = nextSibling.getNextSibling()) {
                    if (nextSibling instanceof Element) {
                        firstChild2 = nextSibling;
                        break;
                    }
                }
                if (!(firstChild2 instanceof Element)) {
                    break;
                }
                for (Node nextSibling2 = firstChild2; nextSibling2 != null; nextSibling2 = nextSibling2.getNextSibling()) {
                    if (nextSibling2 instanceof Element) {
                        firstChild2 = nextSibling2;
                        break;
                    }
                }
                if (!(firstChild2 instanceof Element)) {
                    firstChild2 = null;
                }
                Element element = (Element) firstChild2;
                if (element == null) {
                    throw new NoSuchElementException();
                }
                Node nextSibling3 = element.getNextSibling();
                String localName = element.getLocalName();
                if (kotlin.jvm.internal.l.a(localName, av.ap)) {
                    Element elementC3 = com.google.android.gms.common.api.internal.n.c("UPnPError", element);
                    if (elementC3 == null || (firstChild = elementC3.getFirstChild()) == null) {
                        throw new IOException("no UPnPError tag");
                    }
                    while (true) {
                        for (Node nextSibling4 = firstChild; nextSibling4 != null; nextSibling4 = nextSibling4.getNextSibling()) {
                            if (nextSibling4 instanceof Element) {
                                firstChild = nextSibling4;
                                break;
                            }
                        }
                        if (!(firstChild instanceof Element)) {
                            break;
                        }
                        for (Node nextSibling5 = firstChild; nextSibling5 != null; nextSibling5 = nextSibling5.getNextSibling()) {
                            if (nextSibling5 instanceof Element) {
                                firstChild = nextSibling5;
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
                        Node nextSibling6 = element2.getNextSibling();
                        linkedHashMap.put("UPnPError/" + element2.getLocalName(), element2.getTextContent());
                        firstChild = nextSibling6;
                    }
                } else {
                    linkedHashMap.put(localName, element.getTextContent());
                }
                firstChild2 = nextSibling3;
            }
        }
        if (linkedHashMap.containsKey("UPnPError/errorCode")) {
            return linkedHashMap;
        }
        throw new IOException("no UPnPError/errorCode tag");
    }

    public final Element a(Document document) {
        Element elementCreateElementNS = document.createElementNS("http://schemas.xmlsoap.org/soap/envelope/", "s:Envelope");
        document.appendChild(elementCreateElementNS);
        elementCreateElementNS.setAttributeNS("http://schemas.xmlsoap.org/soap/envelope/", "s:encodingStyle", "http://schemas.xmlsoap.org/soap/encoding/");
        Element elementCreateElementNS2 = elementCreateElementNS.getOwnerDocument().createElementNS("http://schemas.xmlsoap.org/soap/envelope/", "s:Body");
        elementCreateElementNS.appendChild(elementCreateElementNS2);
        Element elementCreateElementNS3 = elementCreateElementNS2.getOwnerDocument().createElementNS(this.f27682a.f27769d, "u:" + this.f27683b);
        elementCreateElementNS2.appendChild(elementCreateElementNS3);
        return elementCreateElementNS3;
    }

    public final LinkedHashMap c(String str) throws ParserConfigurationException, SAXException, IOException {
        Element elementC;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        String strC = a0.a.c(new StringBuilder(), this.f27683b, "Response");
        Element elementC2 = com.google.android.gms.common.api.internal.n.c("Body", sd.d.a(str).getDocumentElement());
        if (elementC2 == null || (elementC = com.google.android.gms.common.api.internal.n.c(strC, elementC2)) == null) {
            throw new IOException("no response tag");
        }
        Node firstChild = elementC.getFirstChild();
        if (firstChild != null) {
            while (true) {
                for (Node nextSibling = firstChild; nextSibling != null; nextSibling = nextSibling.getNextSibling()) {
                    if (nextSibling instanceof Element) {
                        firstChild = nextSibling;
                        break;
                    }
                }
                if (!(firstChild instanceof Element)) {
                    break;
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
                Element element = (Element) firstChild;
                if (element == null) {
                    throw new NoSuchElementException();
                }
                Node nextSibling3 = element.getNextSibling();
                String localName = element.getLocalName();
                String textContent = element.getTextContent();
                if (this.f27684c.get(localName) == null) {
                    new d(localName, textContent);
                }
                linkedHashMap.put(localName, textContent);
                firstChild = nextSibling3;
            }
        }
        return linkedHashMap;
    }
}
