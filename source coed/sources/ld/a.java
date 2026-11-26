package ld;

import com.ctc.wstx.cfg.XmlConsts;
import dc.d0;
import java.io.IOException;
import java.io.StringWriter;
import java.io.UnsupportedEncodingException;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import org.w3c.dom.Document;
import org.w3c.dom.Element;

/* JADX INFO: loaded from: classes3.dex */
public final class a implements kd.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final cc.n f27667a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final x f27668b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f27669c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Map<String, kd.b> f27670d;

    /* JADX INFO: renamed from: ld.a$a, reason: collision with other inner class name */
    public static final class C0272a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public x f27671a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f27672b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList f27673c = new ArrayList();
    }

    public static final class b extends kotlin.jvm.internal.m implements pc.a<List<? extends kd.b>> {
        public b() {
            super(0);
        }

        @Override // pc.a
        public final Object invoke() {
            return dc.s.x0(a.this.f27670d.values());
        }
    }

    public static final class c extends kotlin.jvm.internal.m implements pc.a<e> {
        public c() {
            super(0);
        }

        @Override // pc.a
        public final Object invoke() {
            return new e(a.this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public a(x xVar, String str, Map<String, ? extends kd.b> map) {
        this.f27668b = xVar;
        this.f27669c = str;
        this.f27670d = map;
        m mVar = xVar.f27768c.f27737f;
        this.f27667a = new cc.n(new c());
        new b();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kd.a
    public final LinkedHashMap a(HashMap map, boolean z10) throws IOException {
        LinkedHashMap linkedHashMapC;
        e eVar = (e) this.f27667a.getValue();
        Collection<kd.b> collectionValues = eVar.f27684c.values();
        ArrayList arrayList = new ArrayList();
        for (Object obj : collectionValues) {
            if (((kd.b) obj).a()) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = new ArrayList(dc.m.O(arrayList));
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj2 = arrayList.get(i10);
            i10++;
            kd.b bVar = (kd.b) obj2;
            String name = bVar.getName();
            String defaultValue = (String) map.get(bVar.getName());
            if (defaultValue == null) {
                defaultValue = bVar.b().getDefaultValue();
            }
            androidx.appcompat.view.menu.r.i(name, defaultValue, arrayList2);
        }
        ArrayList arrayListL0 = dc.s.l0(d0.p(dc.v.f21756a), arrayList2);
        try {
            DocumentBuilderFactory documentBuilderFactoryNewInstance = DocumentBuilderFactory.newInstance();
            documentBuilderFactoryNewInstance.setNamespaceAware(true);
            Document documentNewDocument = documentBuilderFactoryNewInstance.newDocumentBuilder().newDocument();
            Element elementA = eVar.a(documentNewDocument);
            int size2 = arrayListL0.size();
            int i11 = 0;
            while (i11 < size2) {
                Object obj3 = arrayListL0.get(i11);
                i11++;
                cc.j jVar = (cc.j) obj3;
                String str = (String) jVar.f5588a;
                String str2 = (String) jVar.f5589b;
                Element elementCreateElement = elementA.getOwnerDocument().createElement(str);
                elementA.appendChild(elementCreateElement);
                elementCreateElement.setTextContent(str2);
            }
            StringWriter stringWriter = new StringWriter();
            Transformer transformerNewTransformer = TransformerFactory.newInstance().newTransformer();
            transformerNewTransformer.setOutputProperty("omit-xml-declaration", XmlConsts.XML_SA_YES);
            transformerNewTransformer.transform(new DOMSource(documentNewDocument), new StreamResult(stringWriter));
            String string = stringWriter.toString();
            x xVar = eVar.f27682a;
            v vVar = xVar.f27768c;
            int i12 = kd.g.f26444a;
            URL urlA = kd.g.a(vVar.f27732a.c(), vVar.e(), xVar.f27771f);
            kd.k.a aVar = new kd.k.a(0);
            nd.c cVar = new nd.c(aVar, null);
            kd.k kVar = new kd.k(aVar, cVar);
            aVar.f26464a = "POST";
            kVar.c(urlA);
            kVar.setHeader("SOAPACTION", "\"" + xVar.f27769d + '#' + eVar.f27683b + '\"');
            kVar.setHeader("User-Agent", kd.n.f26474a);
            kVar.setHeader("Connection", "close");
            kVar.setHeader("Content-Type", "text/xml; charset=\"utf-8\"");
            cVar.f28985b = string;
            if (string.length() == 0) {
                cVar.f28986c = new byte[0];
            } else {
                try {
                    cVar.f28986c = string.getBytes(xc.a.f36811b);
                } catch (UnsupportedEncodingException unused) {
                    androidx.lifecycle.s.x();
                }
            }
            byte[] bArr = cVar.f28986c;
            cVar.setHeader(com.huawei.openalliance.ad.ppskit.net.http.c.f17098h, String.valueOf(bArr != null ? bArr.length : 0));
            new ld.c(kVar, 0);
            kd.l lVarD = new kd.h(false).d(kVar, 0);
            nd.c cVar2 = lVarD.f26469b;
            kd.l.b bVar2 = lVarD.f26468a;
            String strC = cVar2.c();
            new e.q(strC, 1);
            if (bVar2.f26470a != kd.g.a.f26447e || strC == null || strC.length() == 0) {
                if (bVar2.f26470a != kd.g.a.f26446d || strC == null || strC.length() == 0) {
                    new e.r(lVarD, 1);
                    throw new IOException(lVarD.f26469b.f28987d.b());
                }
                try {
                    linkedHashMapC = eVar.c(strC);
                } catch (Exception e10) {
                    throw new IOException(strC, e10);
                }
            } else {
                try {
                    linkedHashMapC = e.b(strC);
                } catch (Exception e11) {
                    throw new IOException(strC, e11);
                }
            }
            new ld.b(linkedHashMapC, 0);
            if (z10 || !linkedHashMapC.containsKey("UPnPError/errorCode")) {
                return linkedHashMapC;
            }
            throw new IOException("error response: " + linkedHashMapC);
        } catch (Exception e12) {
            throw new IOException(e12);
        }
    }
}
