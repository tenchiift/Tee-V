package com.ctc.wstx.evt;

import com.ctc.wstx.io.TextEscaper;
import com.ctc.wstx.util.BaseNsContext;
import com.ctc.wstx.util.DataUtil;
import java.io.IOException;
import java.io.Writer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamWriter;
import javax.xml.stream.events.Attribute;
import javax.xml.stream.events.Namespace;
import javax.xml.stream.events.StartElement;
import org.codehaus.stax2.XMLStreamWriter2;

/* JADX INFO: loaded from: classes.dex */
public class SimpleStartElement extends BaseStartElement {
    final Map<QName, Attribute> mAttrs;

    public SimpleStartElement(Location location, QName qName, BaseNsContext baseNsContext, Map<QName, Attribute> map) {
        super(location, qName, baseNsContext);
        this.mAttrs = map;
    }

    public static SimpleStartElement construct(Location location, QName qName, Iterator<Attribute> it, Iterator<Namespace> it2, NamespaceContext namespaceContext) {
        LinkedHashMap linkedHashMap;
        BaseNsContext baseNsContextConstruct = null;
        if (it == null || !it.hasNext()) {
            linkedHashMap = null;
        } else {
            linkedHashMap = new LinkedHashMap();
            do {
                Attribute next = it.next();
                linkedHashMap.put(next.getName(), next);
            } while (it.hasNext());
        }
        if (it2 != null && it2.hasNext()) {
            ArrayList arrayList = new ArrayList();
            do {
                arrayList.add(it2.next());
            } while (it2.hasNext());
            baseNsContextConstruct = MergedNsContext.construct(namespaceContext, arrayList);
        } else if (namespaceContext != null) {
            baseNsContextConstruct = namespaceContext instanceof BaseNsContext ? (BaseNsContext) namespaceContext : MergedNsContext.construct(namespaceContext, null);
        }
        return new SimpleStartElement(location, qName, baseNsContextConstruct, linkedHashMap);
    }

    public static SimpleStartElement construct(Location location, QName qName, Map<QName, Attribute> map, List<Namespace> list, NamespaceContext namespaceContext) {
        return new SimpleStartElement(location, qName, MergedNsContext.construct(namespaceContext, list), map);
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public /* bridge */ /* synthetic */ StartElement asStartElement() {
        return super.asStartElement();
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, org.codehaus.stax2.ri.evt.BaseEventImpl
    public /* bridge */ /* synthetic */ boolean equals(Object obj) {
        return super.equals(obj);
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, javax.xml.stream.events.StartElement
    public Attribute getAttributeByName(QName qName) {
        Map<QName, Attribute> map = this.mAttrs;
        if (map == null) {
            return null;
        }
        return map.get(qName);
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, javax.xml.stream.events.StartElement
    public Iterator<Attribute> getAttributes() {
        Map<QName, Attribute> map = this.mAttrs;
        return map == null ? DataUtil.emptyIterator() : map.values().iterator();
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public /* bridge */ /* synthetic */ int getEventType() {
        return super.getEventType();
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, javax.xml.stream.events.StartElement
    public /* bridge */ /* synthetic */ NamespaceContext getNamespaceContext() {
        return super.getNamespaceContext();
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, javax.xml.stream.events.StartElement
    public /* bridge */ /* synthetic */ String getNamespaceURI(String str) {
        return super.getNamespaceURI(str);
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, javax.xml.stream.events.StartElement
    public /* bridge */ /* synthetic */ Iterator getNamespaces() {
        return super.getNamespaces();
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, org.codehaus.stax2.ri.evt.BaseEventImpl
    public /* bridge */ /* synthetic */ int hashCode() {
        return super.hashCode();
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public /* bridge */ /* synthetic */ boolean isStartElement() {
        return super.isStartElement();
    }

    @Override // com.ctc.wstx.evt.BaseStartElement
    public void outputNsAndAttr(Writer writer) throws IOException {
        BaseNsContext baseNsContext = this.mNsCtxt;
        if (baseNsContext != null) {
            baseNsContext.outputNamespaceDeclarations(writer);
        }
        Map<QName, Attribute> map = this.mAttrs;
        if (map == null || map.size() <= 0) {
            return;
        }
        for (Attribute attribute : this.mAttrs.values()) {
            if (attribute.isSpecified()) {
                writer.write(32);
                QName name = attribute.getName();
                String prefix = name.getPrefix();
                if (prefix != null && prefix.length() > 0) {
                    writer.write(prefix);
                    writer.write(58);
                }
                writer.write(name.getLocalPart());
                writer.write("=\"");
                String value = attribute.getValue();
                if (value != null && value.length() > 0) {
                    TextEscaper.writeEscapedAttrValue(writer, value);
                }
                writer.write(34);
            }
        }
    }

    @Override // com.ctc.wstx.evt.BaseStartElement
    public void outputNsAndAttr(XMLStreamWriter xMLStreamWriter) throws XMLStreamException {
        BaseNsContext baseNsContext = this.mNsCtxt;
        if (baseNsContext != null) {
            baseNsContext.outputNamespaceDeclarations(xMLStreamWriter);
        }
        Map<QName, Attribute> map = this.mAttrs;
        if (map == null || map.size() <= 0) {
            return;
        }
        for (Attribute attribute : this.mAttrs.values()) {
            if (attribute.isSpecified()) {
                QName name = attribute.getName();
                xMLStreamWriter.writeAttribute(name.getPrefix(), name.getNamespaceURI(), name.getLocalPart(), attribute.getValue());
            }
        }
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, org.codehaus.stax2.ri.evt.BaseEventImpl, javax.xml.stream.events.XMLEvent
    public /* bridge */ /* synthetic */ void writeAsEncodedUnicode(Writer writer) throws XMLStreamException {
        super.writeAsEncodedUnicode(writer);
    }

    @Override // com.ctc.wstx.evt.BaseStartElement, org.codehaus.stax2.ri.evt.BaseEventImpl, org.codehaus.stax2.evt.XMLEvent2
    public /* bridge */ /* synthetic */ void writeUsing(XMLStreamWriter2 xMLStreamWriter2) throws XMLStreamException {
        super.writeUsing(xMLStreamWriter2);
    }
}
