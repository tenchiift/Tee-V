package com.ctc.wstx.stax;

import com.ctc.wstx.evt.SimpleStartElement;
import com.ctc.wstx.evt.WDTD;
import com.ctc.wstx.io.WstxInputLocation;
import java.util.Iterator;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.events.Attribute;
import javax.xml.stream.events.DTD;
import javax.xml.stream.events.Namespace;
import javax.xml.stream.events.StartElement;
import org.codehaus.stax2.XMLStreamLocation2;
import org.codehaus.stax2.ri.Stax2EventFactoryImpl;

/* JADX INFO: loaded from: classes.dex */
public final class WstxEventFactory extends Stax2EventFactoryImpl {
    public WstxEventFactory() {
        super.setLocation(WstxInputLocation.getEmptyLocation());
    }

    private static WstxInputLocation immutableLocation(Location location) {
        if (location == null) {
            return null;
        }
        if (location.getClass() == WstxInputLocation.class) {
            return (WstxInputLocation) location;
        }
        return new WstxInputLocation(location instanceof XMLStreamLocation2 ? immutableLocation(((XMLStreamLocation2) location).getContext()) : null, location.getPublicId(), location.getSystemId(), location.getCharacterOffset(), location.getLineNumber(), location.getColumnNumber());
    }

    @Override // org.codehaus.stax2.ri.Stax2EventFactoryImpl, javax.xml.stream.XMLEventFactory
    public DTD createDTD(String str) {
        return new WDTD(this.mLocation, str);
    }

    @Override // org.codehaus.stax2.ri.Stax2EventFactoryImpl
    public QName createQName(String str, String str2) {
        return new QName(str, str2);
    }

    @Override // org.codehaus.stax2.ri.Stax2EventFactoryImpl
    public QName createQName(String str, String str2, String str3) {
        return new QName(str, str2, str3);
    }

    @Override // org.codehaus.stax2.ri.Stax2EventFactoryImpl
    public StartElement createStartElement(QName qName, Iterator<?> it, Iterator<?> it2, NamespaceContext namespaceContext) {
        return SimpleStartElement.construct(this.mLocation, qName, (Iterator<Attribute>) it, (Iterator<Namespace>) it2, namespaceContext);
    }

    @Override // org.codehaus.stax2.ri.Stax2EventFactoryImpl, javax.xml.stream.XMLEventFactory
    public void setLocation(Location location) {
        super.setLocation(location == null ? WstxInputLocation.getEmptyLocation() : immutableLocation(location));
    }
}
