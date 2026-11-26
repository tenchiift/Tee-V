package sd;

import java.io.IOException;
import java.io.StringReader;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.Document;
import org.xml.sax.InputSource;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes3.dex */
public final class d {
    public static final Document a(String str) throws ParserConfigurationException, SAXException, IOException {
        StringReader stringReader = new StringReader(str);
        DocumentBuilderFactory documentBuilderFactoryNewInstance = DocumentBuilderFactory.newInstance();
        documentBuilderFactoryNewInstance.setNamespaceAware(true);
        return documentBuilderFactoryNewInstance.newDocumentBuilder().parse(new InputSource(stringReader));
    }
}
