package org.codehaus.stax2.ri.dom;

import a0.a;
import a0.g;
import androidx.appcompat.widget.p;
import androidx.appcompat.widget.q;
import androidx.mediarouter.media.x;
import com.ctc.wstx.cfg.XmlConsts;
import java.io.IOException;
import java.io.Writer;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import javax.xml.namespace.NamespaceContext;
import javax.xml.namespace.QName;
import javax.xml.stream.Location;
import javax.xml.stream.XMLStreamConstants;
import javax.xml.stream.XMLStreamException;
import javax.xml.transform.dom.DOMSource;
import org.codehaus.stax2.AttributeInfo;
import org.codehaus.stax2.DTDInfo;
import org.codehaus.stax2.LocationInfo;
import org.codehaus.stax2.XMLStreamLocation2;
import org.codehaus.stax2.XMLStreamReader2;
import org.codehaus.stax2.ri.EmptyIterator;
import org.codehaus.stax2.ri.EmptyNamespaceContext;
import org.codehaus.stax2.ri.SingletonIterator;
import org.codehaus.stax2.ri.Stax2Util;
import org.codehaus.stax2.ri.typed.StringBase64Decoder;
import org.codehaus.stax2.ri.typed.ValueDecoderFactory;
import org.codehaus.stax2.typed.Base64Variant;
import org.codehaus.stax2.typed.Base64Variants;
import org.codehaus.stax2.typed.TypedArrayDecoder;
import org.codehaus.stax2.typed.TypedValueDecoder;
import org.codehaus.stax2.typed.TypedXMLStreamException;
import org.codehaus.stax2.validation.DTDValidationSchema;
import org.codehaus.stax2.validation.ValidationProblemHandler;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidator;
import org.w3c.dom.Attr;
import org.w3c.dom.DocumentType;
import org.w3c.dom.Element;
import org.w3c.dom.NamedNodeMap;
import org.w3c.dom.Node;

/* JADX INFO: loaded from: classes.dex */
public abstract class DOMWrappingReader implements XMLStreamReader2, AttributeInfo, DTDInfo, LocationInfo, NamespaceContext, XMLStreamConstants {
    protected static final int ERR_STATE_NOT_ELEM = 2;
    protected static final int ERR_STATE_NOT_PI = 3;
    protected static final int ERR_STATE_NOT_START_ELEM = 1;
    protected static final int ERR_STATE_NOT_TEXTUAL = 4;
    protected static final int ERR_STATE_NOT_TEXTUAL_OR_ELEM = 6;
    protected static final int ERR_STATE_NOT_TEXTUAL_XXX = 5;
    protected static final int ERR_STATE_NO_LOCALNAME = 7;
    protected static final int INT_SPACE = 32;
    private static final int MASK_GET_ELEMENT_TEXT = 4688;
    private static final int MASK_GET_TEXT = 6768;
    private static final int MASK_GET_TEXT_XXX = 4208;
    protected static final int MASK_TYPED_ACCESS_BINARY = 4178;
    protected final boolean _cfgNsAware;
    protected String _coalescedText;
    protected final boolean _coalescing;
    protected Node _currNode;
    protected ValueDecoderFactory _decoderFactory;
    protected final Node _rootNode;
    protected final String _systemId;
    protected boolean _cfgInternNames = false;
    protected boolean _cfgInternNsURIs = false;
    protected int _currEvent = 7;
    protected int _depth = 0;
    protected Stax2Util.TextBuffer _textBuffer = new Stax2Util.TextBuffer();
    protected List<Node> _attrList = null;
    protected List<String> _nsDeclList = null;
    protected StringBase64Decoder _base64Decoder = null;

    public DOMWrappingReader(DOMSource dOMSource, boolean z10, boolean z11) throws XMLStreamException {
        Node node = dOMSource.getNode();
        if (node == null) {
            throw new IllegalArgumentException("Can not pass null Node for constructing a DOM-based XMLStreamReader");
        }
        this._cfgNsAware = z10;
        this._coalescing = z11;
        this._systemId = dOMSource.getSystemId();
        short nodeType = node.getNodeType();
        if (nodeType == 1 || nodeType == 9 || nodeType == 11) {
            this._currNode = node;
            this._rootNode = node;
        } else {
            throw new XMLStreamException("Can not create an XMLStreamReader for a DOM node of type " + node.getClass());
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0080  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v11 */
    /* JADX WARN: Type inference failed for: r4v12 */
    /* JADX WARN: Type inference failed for: r4v13 */
    /* JADX WARN: Type inference failed for: r4v2, types: [java.util.List<org.w3c.dom.Node>] */
    /* JADX WARN: Type inference failed for: r4v3, types: [java.util.List] */
    /* JADX WARN: Type inference failed for: r4v4, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r4v6 */
    /* JADX WARN: Type inference failed for: r4v7, types: [java.util.ArrayList] */
    /* JADX WARN: Type inference failed for: r4v9 */
    private void _calcNsAndAttrLists(boolean z10) {
        String localName;
        NamedNodeMap attributes = this._currNode.getAttributes();
        int length = attributes.getLength();
        if (length == 0) {
            List list = Collections.EMPTY_LIST;
            this._attrList = list;
            this._nsDeclList = list;
            return;
        }
        int i10 = 0;
        if (!this._cfgNsAware) {
            this._attrList = new ArrayList(length);
            while (i10 < length) {
                this._attrList.add(attributes.item(i10));
                i10++;
            }
            this._nsDeclList = Collections.EMPTY_LIST;
            return;
        }
        ?? arrayList = 0;
        ArrayList arrayList2 = null;
        while (i10 < length) {
            Node nodeItem = attributes.item(i10);
            String prefix = nodeItem.getPrefix();
            if (prefix == null || prefix.length() == 0) {
                arrayList = arrayList;
                if ("xmlns".equals(nodeItem.getLocalName())) {
                    localName = null;
                    if (arrayList2 == null) {
                        arrayList = arrayList;
                        arrayList2 = new ArrayList((length - i10) * 2);
                    }
                    arrayList = arrayList;
                    arrayList2.add(_internName(localName));
                    arrayList2.add(_internNsURI(nodeItem.getNodeValue()));
                } else if (z10) {
                    if (arrayList == 0) {
                        arrayList = new ArrayList(length - i10);
                    }
                    arrayList.add(nodeItem);
                }
            } else if ("xmlns".equals(prefix)) {
                localName = nodeItem.getLocalName();
                if (arrayList2 == null) {
                    arrayList = arrayList;
                    arrayList2 = new ArrayList((length - i10) * 2);
                }
                arrayList = arrayList;
                arrayList2.add(_internName(localName));
                arrayList2.add(_internNsURI(nodeItem.getNodeValue()));
            } else if (z10) {
                if (arrayList == 0) {
                    arrayList = new ArrayList(length - i10);
                }
                arrayList.add(nodeItem);
            }
            i10++;
            arrayList = arrayList;
            arrayList2 = arrayList2;
        }
        if (arrayList == 0) {
            arrayList = Collections.EMPTY_LIST;
        }
        this._attrList = arrayList;
        List<String> list2 = arrayList2;
        if (arrayList2 == null) {
            list2 = Collections.EMPTY_LIST;
        }
        this._nsDeclList = list2;
    }

    private QName _constructQName(String str, String str2, String str3) {
        return new QName(_internNsURI(str), _internName(str2), _internName(str3));
    }

    private String _safeGetLocalName(Node node) {
        String localName = node.getLocalName();
        return localName == null ? node.getNodeName() : localName;
    }

    private final boolean checkExpand(TypedArrayDecoder typedArrayDecoder) {
        if (!(typedArrayDecoder instanceof ValueDecoderFactory.BaseArrayDecoder)) {
            return false;
        }
        ((ValueDecoderFactory.BaseArrayDecoder) typedArrayDecoder).expand();
        return true;
    }

    private String coalesceTypedText(Node node) throws XMLStreamException {
        this._textBuffer.reset();
        this._attrList = null;
        while (node != null) {
            short nodeType = node.getNodeType();
            if (nodeType != 1) {
                if (nodeType != 3 && nodeType != 4) {
                    if (nodeType != 7 && nodeType != 8) {
                        throwStreamException("Unexpected DOM node type (" + ((int) node.getNodeType()) + ") when trying to decode Typed content");
                    }
                }
                node = node.getNextSibling();
            } else {
                throwStreamException("Element content can not contain child START_ELEMENT when using Typed Access methods");
            }
            this._textBuffer.append(node.getNodeValue());
            node = node.getNextSibling();
        }
        return this._textBuffer.get();
    }

    private void handleIllegalAttrIndex(int i10) {
        Element element = (Element) this._currNode;
        int length = element.getAttributes().getLength();
        StringBuilder sbB = p.b(i10, "Illegal attribute index ", "; element <");
        sbB.append(element.getNodeName());
        sbB.append("> has ");
        throw new IllegalArgumentException(a.c(sbB, length == 0 ? XmlConsts.XML_SA_NO : String.valueOf(length), " attributes"));
    }

    private void handleIllegalNsIndex(int i10) {
        StringBuilder sbB = p.b(i10, "Illegal namespace declaration index ", " (has ");
        sbB.append(getNamespaceCount());
        sbB.append(" ns declarations)");
        throw new IllegalArgumentException(sbB.toString());
    }

    public StringBase64Decoder _base64Decoder() {
        if (this._base64Decoder == null) {
            this._base64Decoder = new StringBase64Decoder();
        }
        return this._base64Decoder;
    }

    public TypedXMLStreamException _constructTypeException(IllegalArgumentException illegalArgumentException, String str) {
        String message = illegalArgumentException.getMessage();
        if (message == null) {
            message = "";
        }
        XMLStreamLocation2 startLocation = getStartLocation();
        return startLocation == null ? new TypedXMLStreamException(str, message, illegalArgumentException) : new TypedXMLStreamException(str, message, startLocation);
    }

    public TypedXMLStreamException _constructTypeException(String str, String str2) {
        XMLStreamLocation2 startLocation = getStartLocation();
        return startLocation == null ? new TypedXMLStreamException(str2, str) : new TypedXMLStreamException(str2, str, startLocation);
    }

    public ValueDecoderFactory _decoderFactory() {
        if (this._decoderFactory == null) {
            this._decoderFactory = new ValueDecoderFactory();
        }
        return this._decoderFactory;
    }

    public int _getAttributeAsArray(TypedArrayDecoder typedArrayDecoder, String str) throws XMLStreamException {
        int length = str.length();
        int i10 = 0;
        String strSubstring = null;
        int i11 = 0;
        loop0: while (i10 < length) {
            while (str.charAt(i10) <= ' ') {
                try {
                    i10++;
                    if (i10 >= length) {
                        break loop0;
                    }
                } catch (IllegalArgumentException e10) {
                    throw new TypedXMLStreamException(strSubstring, e10.getMessage(), getLocation(), e10);
                }
            }
            int i12 = i10 + 1;
            while (i12 < length && str.charAt(i12) > ' ') {
                i12++;
            }
            int i13 = i12 + 1;
            strSubstring = str.substring(i10, i12);
            i11++;
            if (typedArrayDecoder.decodeValue(strSubstring) && !checkExpand(typedArrayDecoder)) {
                return i11;
            }
            i10 = i13;
        }
        return i11;
    }

    public String _internName(String str) {
        if (str == null) {
            return "";
        }
        return this._cfgInternNames ? str.intern() : str;
    }

    public String _internNsURI(String str) {
        if (str == null) {
            return "";
        }
        return this._cfgInternNsURIs ? str.intern() : str;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public void close() throws XMLStreamException {
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public void closeCompletely() throws XMLStreamException {
    }

    public void coalesceText(int i10) {
        short nodeType;
        this._textBuffer.reset();
        this._textBuffer.append(this._currNode.getNodeValue());
        while (true) {
            Node nextSibling = this._currNode.getNextSibling();
            if (nextSibling == null || !((nodeType = nextSibling.getNodeType()) == 3 || nodeType == 4)) {
                break;
            }
            this._currNode = nextSibling;
            this._textBuffer.append(nextSibling.getNodeValue());
        }
        this._coalescedText = this._textBuffer.get();
        this._currEvent = 4;
    }

    @Override // org.codehaus.stax2.AttributeInfo, org.codehaus.stax2.validation.ValidationContext
    public int findAttributeIndex(String str, String str2) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        NamedNodeMap attributes = ((Element) this._currNode).getAttributes();
        if (str != null && str.length() == 0) {
            str = null;
        }
        int length = attributes.getLength();
        for (int i10 = 0; i10 < length; i10++) {
            Node nodeItem = attributes.item(i10);
            if (str2.equals(_safeGetLocalName(nodeItem))) {
                String namespaceURI = nodeItem.getNamespaceURI();
                boolean z10 = namespaceURI == null || namespaceURI.length() == 0;
                if (str == null) {
                    if (z10) {
                        return i10;
                    }
                } else if (!z10 && str.equals(namespaceURI)) {
                    return i10;
                }
            }
        }
        return -1;
    }

    public String findErrorDesc(int i10, int i11) {
        String strEventTypeDesc = Stax2Util.eventTypeDesc(i11);
        switch (i10) {
            case 1:
                return a.b("Current event ", strEventTypeDesc, ", needs to be START_ELEMENT");
            case 2:
                return a.b("Current event ", strEventTypeDesc, ", needs to be START_ELEMENT or END_ELEMENT");
            case 3:
                return a.b("Current event (", strEventTypeDesc, ") needs to be PROCESSING_INSTRUCTION");
            case 4:
                return a.b("Current event (", strEventTypeDesc, ") not a textual event");
            case 5:
                return a.b("Current event ", strEventTypeDesc, ", needs to be one of CHARACTERS, CDATA, SPACE or COMMENT");
            case 6:
                return a.b("Current event (", strEventTypeDesc, " not START_ELEMENT, END_ELEMENT, CHARACTERS or CDATA");
            case 7:
                return a.b("Current event (", strEventTypeDesc, ") has no local name");
            default:
                return q.d(i10, "Internal error (unrecognized error type: ", ")");
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public final void getAttributeAs(int i10, TypedValueDecoder typedValueDecoder) throws XMLStreamException {
        String strTrimSpaces = Stax2Util.trimSpaces(getAttributeValue(i10));
        try {
            if (strTrimSpaces == null) {
                typedValueDecoder.handleEmptyValue();
            } else {
                typedValueDecoder.decode(strTrimSpaces);
            }
        } catch (IllegalArgumentException e10) {
            throw _constructTypeException(e10, strTrimSpaces);
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int getAttributeAsArray(int i10, TypedArrayDecoder typedArrayDecoder) throws XMLStreamException {
        return _getAttributeAsArray(typedArrayDecoder, getAttributeValue(i10));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public byte[] getAttributeAsBinary(int i10) throws XMLStreamException {
        return getAttributeAsBinary(i10, Base64Variants.getDefaultVariant());
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public byte[] getAttributeAsBinary(int i10, Base64Variant base64Variant) throws XMLStreamException {
        String attributeValue = getAttributeValue(i10);
        StringBase64Decoder stringBase64Decoder_base64Decoder = _base64Decoder();
        stringBase64Decoder_base64Decoder.init(base64Variant, true, attributeValue);
        try {
            return stringBase64Decoder_base64Decoder.decodeCompletely();
        } catch (IllegalArgumentException e10) {
            throw _constructTypeException(e10, attributeValue);
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public boolean getAttributeAsBoolean(int i10) throws XMLStreamException {
        ValueDecoderFactory.BooleanDecoder booleanDecoder = _decoderFactory().getBooleanDecoder();
        getAttributeAs(i10, booleanDecoder);
        return booleanDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public BigDecimal getAttributeAsDecimal(int i10) throws XMLStreamException {
        ValueDecoderFactory.DecimalDecoder decimalDecoder = _decoderFactory().getDecimalDecoder();
        getAttributeAs(i10, decimalDecoder);
        return decimalDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public double getAttributeAsDouble(int i10) throws XMLStreamException {
        ValueDecoderFactory.DoubleDecoder doubleDecoder = _decoderFactory().getDoubleDecoder();
        getAttributeAs(i10, doubleDecoder);
        return doubleDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public double[] getAttributeAsDoubleArray(int i10) throws XMLStreamException {
        ValueDecoderFactory.DoubleArrayDecoder doubleArrayDecoder = _decoderFactory().getDoubleArrayDecoder();
        _getAttributeAsArray(doubleArrayDecoder, getAttributeValue(i10));
        return doubleArrayDecoder.getValues();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public float getAttributeAsFloat(int i10) throws XMLStreamException {
        ValueDecoderFactory.FloatDecoder floatDecoder = _decoderFactory().getFloatDecoder();
        getAttributeAs(i10, floatDecoder);
        return floatDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public float[] getAttributeAsFloatArray(int i10) throws XMLStreamException {
        ValueDecoderFactory.FloatArrayDecoder floatArrayDecoder = _decoderFactory().getFloatArrayDecoder();
        _getAttributeAsArray(floatArrayDecoder, getAttributeValue(i10));
        return floatArrayDecoder.getValues();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int getAttributeAsInt(int i10) throws XMLStreamException {
        ValueDecoderFactory.IntDecoder intDecoder = _decoderFactory().getIntDecoder();
        getAttributeAs(i10, intDecoder);
        return intDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int[] getAttributeAsIntArray(int i10) throws XMLStreamException {
        ValueDecoderFactory.IntArrayDecoder intArrayDecoder = _decoderFactory().getIntArrayDecoder();
        _getAttributeAsArray(intArrayDecoder, getAttributeValue(i10));
        return intArrayDecoder.getValues();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public BigInteger getAttributeAsInteger(int i10) throws XMLStreamException {
        ValueDecoderFactory.IntegerDecoder integerDecoder = _decoderFactory().getIntegerDecoder();
        getAttributeAs(i10, integerDecoder);
        return integerDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public long getAttributeAsLong(int i10) throws XMLStreamException {
        ValueDecoderFactory.LongDecoder longDecoder = _decoderFactory().getLongDecoder();
        getAttributeAs(i10, longDecoder);
        return longDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public long[] getAttributeAsLongArray(int i10) throws XMLStreamException {
        ValueDecoderFactory.LongArrayDecoder longArrayDecoder = _decoderFactory().getLongArrayDecoder();
        _getAttributeAsArray(longArrayDecoder, getAttributeValue(i10));
        return longArrayDecoder.getValues();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public QName getAttributeAsQName(int i10) throws XMLStreamException {
        ValueDecoderFactory.QNameDecoder qNameDecoder = _decoderFactory().getQNameDecoder(getNamespaceContext());
        getAttributeAs(i10, qNameDecoder);
        return qNameDecoder.getValue();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getAttributeCount() {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        if (this._attrList == null) {
            _calcNsAndAttrLists(true);
        }
        return this._attrList.size();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int getAttributeIndex(String str, String str2) {
        return findAttributeIndex(str, str2);
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public AttributeInfo getAttributeInfo() throws XMLStreamException {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        return this;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeLocalName(int i10) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        if (this._attrList == null) {
            _calcNsAndAttrLists(true);
        }
        if (i10 < this._attrList.size() && i10 >= 0) {
            return _internName(_safeGetLocalName((Attr) this._attrList.get(i10)));
        }
        handleIllegalAttrIndex(i10);
        return null;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public QName getAttributeName(int i10) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        if (this._attrList == null) {
            _calcNsAndAttrLists(true);
        }
        if (i10 >= this._attrList.size() || i10 < 0) {
            handleIllegalAttrIndex(i10);
            return null;
        }
        Attr attr = (Attr) this._attrList.get(i10);
        return _constructQName(attr.getNamespaceURI(), _safeGetLocalName(attr), attr.getPrefix());
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeNamespace(int i10) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        if (this._attrList == null) {
            _calcNsAndAttrLists(true);
        }
        if (i10 < this._attrList.size() && i10 >= 0) {
            return _internNsURI(((Attr) this._attrList.get(i10)).getNamespaceURI());
        }
        handleIllegalAttrIndex(i10);
        return null;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributePrefix(int i10) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        if (this._attrList == null) {
            _calcNsAndAttrLists(true);
        }
        if (i10 < this._attrList.size() && i10 >= 0) {
            return _internName(((Attr) this._attrList.get(i10)).getPrefix());
        }
        handleIllegalAttrIndex(i10);
        return null;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeType(int i10) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        if (this._attrList == null) {
            _calcNsAndAttrLists(true);
        }
        if (i10 < this._attrList.size() && i10 >= 0) {
            return "CDATA";
        }
        handleIllegalAttrIndex(i10);
        return null;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeValue(int i10) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        if (this._attrList == null) {
            _calcNsAndAttrLists(true);
        }
        if (i10 < this._attrList.size() && i10 >= 0) {
            return ((Attr) this._attrList.get(i10)).getValue();
        }
        handleIllegalAttrIndex(i10);
        return null;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getAttributeValue(String str, String str2) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        NamedNodeMap attributes = ((Element) this._currNode).getAttributes();
        if (str != null && str.length() == 0) {
            str = null;
        }
        Attr attr = (Attr) attributes.getNamedItemNS(str, str2);
        if (attr == null) {
            return null;
        }
        return attr.getValue();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getCharacterEncodingScheme() {
        return null;
    }

    @Override // org.codehaus.stax2.LocationInfo
    public XMLStreamLocation2 getCurrentLocation() {
        return XMLStreamLocation2.NOT_AVAILABLE;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public DTDInfo getDTDInfo() throws XMLStreamException {
        if (this._currEvent != 11) {
            return null;
        }
        return this;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public String getDTDInternalSubset() {
        return null;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public String getDTDPublicId() {
        if (this._currEvent == 11) {
            return ((DocumentType) this._currNode).getPublicId();
        }
        return null;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public String getDTDRootName() {
        if (this._currEvent == 11) {
            return _internName(((DocumentType) this._currNode).getName());
        }
        return null;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public String getDTDSystemId() {
        if (this._currEvent == 11) {
            return ((DocumentType) this._currNode).getSystemId();
        }
        return null;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public int getDepth() {
        return this._depth;
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public void getElementAs(TypedValueDecoder typedValueDecoder) throws XMLStreamException {
        String strTrimSpaces = Stax2Util.trimSpaces(getElementText());
        try {
            if (strTrimSpaces == null) {
                typedValueDecoder.handleEmptyValue();
            } else {
                typedValueDecoder.decode(strTrimSpaces);
            }
        } catch (IllegalArgumentException e10) {
            throw _constructTypeException(e10, strTrimSpaces);
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public byte[] getElementAsBinary() throws XMLStreamException {
        return getElementAsBinary(Base64Variants.getDefaultVariant());
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public byte[] getElementAsBinary(Base64Variant base64Variant) throws XMLStreamException {
        Stax2Util.ByteAggregator byteAggregator = _base64Decoder().getByteAggregator();
        byte[] bArrStartAggregation = byteAggregator.startAggregation();
        while (true) {
            int length = bArrStartAggregation.length;
            int i10 = 0;
            do {
                int elementAsBinary = readElementAsBinary(bArrStartAggregation, i10, length, base64Variant);
                if (elementAsBinary < 1) {
                    return byteAggregator.aggregateAll(bArrStartAggregation, i10);
                }
                i10 += elementAsBinary;
                length -= elementAsBinary;
            } while (length > 0);
            bArrStartAggregation = byteAggregator.addFullBlock(bArrStartAggregation);
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public boolean getElementAsBoolean() throws XMLStreamException {
        ValueDecoderFactory.BooleanDecoder booleanDecoder = _decoderFactory().getBooleanDecoder();
        getElementAs(booleanDecoder);
        return booleanDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public BigDecimal getElementAsDecimal() throws XMLStreamException {
        ValueDecoderFactory.DecimalDecoder decimalDecoder = _decoderFactory().getDecimalDecoder();
        getElementAs(decimalDecoder);
        return decimalDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public double getElementAsDouble() throws XMLStreamException {
        ValueDecoderFactory.DoubleDecoder doubleDecoder = _decoderFactory().getDoubleDecoder();
        getElementAs(doubleDecoder);
        return doubleDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public float getElementAsFloat() throws XMLStreamException {
        ValueDecoderFactory.FloatDecoder floatDecoder = _decoderFactory().getFloatDecoder();
        getElementAs(floatDecoder);
        return floatDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int getElementAsInt() throws XMLStreamException {
        ValueDecoderFactory.IntDecoder intDecoder = _decoderFactory().getIntDecoder();
        getElementAs(intDecoder);
        return intDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public BigInteger getElementAsInteger() throws XMLStreamException {
        ValueDecoderFactory.IntegerDecoder integerDecoder = _decoderFactory().getIntegerDecoder();
        getElementAs(integerDecoder);
        return integerDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public long getElementAsLong() throws XMLStreamException {
        ValueDecoderFactory.LongDecoder longDecoder = _decoderFactory().getLongDecoder();
        getElementAs(longDecoder);
        return longDecoder.getValue();
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public QName getElementAsQName() throws XMLStreamException {
        ValueDecoderFactory.QNameDecoder qNameDecoder = _decoderFactory().getQNameDecoder(getNamespaceContext());
        getElementAs(qNameDecoder);
        return qNameDecoder.getValue();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getElementText() throws XMLStreamException {
        if (this._currEvent != 1) {
            reportParseProblem(1);
        }
        if (this._coalescing) {
            String text = null;
            while (true) {
                int next = next();
                if (next == 2) {
                    break;
                }
                if (next != 5 && next != 3) {
                    if (((1 << next) & MASK_GET_ELEMENT_TEXT) == 0) {
                        reportParseProblem(4);
                    }
                    if (text == null) {
                        text = getText();
                    } else {
                        StringBuilder sbD = androidx.appcompat.app.q.d(text);
                        sbD.append(getText());
                        text = sbD.toString();
                    }
                }
            }
            return text == null ? "" : text;
        }
        this._textBuffer.reset();
        while (true) {
            int next2 = next();
            if (next2 == 2) {
                return this._textBuffer.get();
            }
            if (next2 != 5 && next2 != 3) {
                if (((1 << next2) & MASK_GET_ELEMENT_TEXT) == 0) {
                    reportParseProblem(4);
                }
                this._textBuffer.append(getText());
            }
        }
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getEncoding() {
        return getCharacterEncodingScheme();
    }

    @Override // org.codehaus.stax2.LocationInfo
    public final XMLStreamLocation2 getEndLocation() throws XMLStreamException {
        return XMLStreamLocation2.NOT_AVAILABLE;
    }

    @Override // org.codehaus.stax2.LocationInfo
    public long getEndingByteOffset() throws XMLStreamException {
        return -1L;
    }

    @Override // org.codehaus.stax2.LocationInfo
    public long getEndingCharOffset() throws XMLStreamException {
        return -1L;
    }

    public Location getErrorLocation() {
        XMLStreamLocation2 currentLocation = getCurrentLocation();
        return currentLocation == null ? getLocation() : currentLocation;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getEventType() {
        return this._currEvent;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    @Deprecated
    public Object getFeature(String str) {
        throw new IllegalArgumentException(a.b("Unrecognized feature \"", str, "\""));
    }

    @Override // org.codehaus.stax2.AttributeInfo
    public int getIdAttributeIndex() {
        return -1;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getLocalName() {
        int i10 = this._currEvent;
        if (i10 == 1 || i10 == 2) {
            return _internName(_safeGetLocalName(this._currNode));
        }
        if (i10 != 9) {
            reportWrongState(7);
        }
        return _internName(this._currNode.getNodeName());
    }

    @Override // javax.xml.stream.XMLStreamReader
    public final Location getLocation() {
        return getStartLocation();
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public final LocationInfo getLocationInfo() {
        return this;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public QName getName() {
        int i10 = this._currEvent;
        if (i10 != 1 && i10 != 2) {
            reportWrongState(1);
        }
        return _constructQName(this._currNode.getNamespaceURI(), _safeGetLocalName(this._currNode), this._currNode.getPrefix());
    }

    @Override // javax.xml.stream.XMLStreamReader
    public NamespaceContext getNamespaceContext() {
        return this;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getNamespaceCount() {
        int i10 = this._currEvent;
        if (i10 != 1 && i10 != 2) {
            reportWrongState(2);
        }
        if (this._nsDeclList == null) {
            if (!this._cfgNsAware) {
                return 0;
            }
            _calcNsAndAttrLists(this._currEvent == 1);
        }
        return this._nsDeclList.size() / 2;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getNamespacePrefix(int i10) {
        int i11 = this._currEvent;
        if (i11 != 1 && i11 != 2) {
            reportWrongState(2);
        }
        if (this._nsDeclList == null) {
            if (!this._cfgNsAware) {
                handleIllegalNsIndex(i10);
            }
            _calcNsAndAttrLists(this._currEvent == 1);
        }
        if (i10 < 0 || i10 + i10 >= this._nsDeclList.size()) {
            handleIllegalNsIndex(i10);
        }
        return this._nsDeclList.get(i10 + i10);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getNamespaceURI() {
        int i10 = this._currEvent;
        if (i10 != 1 && i10 != 2) {
            reportWrongState(2);
        }
        return _internNsURI(this._currNode.getNamespaceURI());
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getNamespaceURI(int i10) {
        int i11 = this._currEvent;
        if (i11 != 1 && i11 != 2) {
            reportWrongState(2);
        }
        if (this._nsDeclList == null) {
            if (!this._cfgNsAware) {
                handleIllegalNsIndex(i10);
            }
            _calcNsAndAttrLists(this._currEvent == 1);
        }
        if (i10 < 0 || i10 + i10 >= this._nsDeclList.size()) {
            handleIllegalNsIndex(i10);
        }
        return this._nsDeclList.get(i10 + i10 + 1);
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getNamespaceURI(String str) {
        boolean z10 = str == null || str.length() == 0;
        for (Node parentNode = this._currNode; parentNode != null; parentNode = parentNode.getParentNode()) {
            NamedNodeMap attributes = parentNode.getAttributes();
            if (attributes != null) {
                int length = attributes.getLength();
                for (int i10 = 0; i10 < length; i10++) {
                    Node nodeItem = attributes.item(i10);
                    String prefix = nodeItem.getPrefix();
                    if (prefix == null || prefix.length() == 0) {
                        if (z10 && "xmlns".equals(nodeItem.getLocalName())) {
                            return nodeItem.getNodeValue();
                        }
                    } else if (!z10 && "xmlns".equals(prefix) && str.equals(nodeItem.getLocalName())) {
                        return nodeItem.getNodeValue();
                    }
                }
            }
        }
        return null;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public NamespaceContext getNonTransientNamespaceContext() {
        return EmptyNamespaceContext.getInstance();
    }

    @Override // org.codehaus.stax2.AttributeInfo
    public int getNotationAttributeIndex() {
        return -1;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getPIData() {
        if (this._currEvent != 3) {
            reportWrongState(3);
        }
        return this._currNode.getNodeValue();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getPITarget() {
        if (this._currEvent != 3) {
            reportWrongState(3);
        }
        return _internName(this._currNode.getNodeName());
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getPrefix() {
        int i10 = this._currEvent;
        if (i10 != 1 && i10 != 2) {
            reportWrongState(2);
        }
        return _internName(this._currNode.getPrefix());
    }

    @Override // javax.xml.namespace.NamespaceContext
    public String getPrefix(String str) {
        if (str == null) {
            str = "";
        }
        for (Node parentNode = this._currNode; parentNode != null; parentNode = parentNode.getParentNode()) {
            NamedNodeMap attributes = parentNode.getAttributes();
            int length = attributes.getLength();
            for (int i10 = 0; i10 < length; i10++) {
                Node nodeItem = attributes.item(i10);
                String prefix = nodeItem.getPrefix();
                if (prefix == null || prefix.length() == 0) {
                    if ("xmlns".equals(nodeItem.getLocalName()) && str.equals(nodeItem.getNodeValue())) {
                        return "";
                    }
                } else if ("xmlns".equals(prefix) && str.equals(nodeItem.getNodeValue())) {
                    return nodeItem.getLocalName();
                }
            }
        }
        return null;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public String getPrefixedName() {
        int i10 = this._currEvent;
        if (i10 == 1 || i10 == 2) {
            String prefix = this._currNode.getPrefix();
            String str_safeGetLocalName = _safeGetLocalName(this._currNode);
            if (prefix == null) {
                return _internName(str_safeGetLocalName);
            }
            StringBuffer stringBuffer = new StringBuffer(prefix.length() + str_safeGetLocalName.length() + 1);
            stringBuffer.append(prefix);
            stringBuffer.append(':');
            stringBuffer.append(str_safeGetLocalName);
            return _internName(stringBuffer.toString());
        }
        if (i10 == 3) {
            return getPITarget();
        }
        if (i10 == 9) {
            return getLocalName();
        }
        if (i10 == 11) {
            return getDTDRootName();
        }
        throw new IllegalStateException("Current state (" + Stax2Util.eventTypeDesc(this._currEvent) + ") not START_ELEMENT, END_ELEMENT, ENTITY_REFERENCE, PROCESSING_INSTRUCTION or DTD");
    }

    @Override // javax.xml.namespace.NamespaceContext
    public Iterator<String> getPrefixes(String str) {
        String prefix = getPrefix(str);
        return prefix == null ? EmptyIterator.getInstance() : SingletonIterator.create(prefix);
    }

    @Override // org.codehaus.stax2.DTDInfo
    public Object getProcessedDTD() {
        return null;
    }

    @Override // org.codehaus.stax2.DTDInfo
    public DTDValidationSchema getProcessedDTDSchema() {
        return null;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public abstract Object getProperty(String str);

    @Override // org.codehaus.stax2.LocationInfo
    public XMLStreamLocation2 getStartLocation() {
        return XMLStreamLocation2.NOT_AVAILABLE;
    }

    @Override // org.codehaus.stax2.LocationInfo
    public long getStartingByteOffset() {
        return -1L;
    }

    @Override // org.codehaus.stax2.LocationInfo
    public long getStartingCharOffset() {
        return 0L;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public int getText(Writer writer, boolean z10) throws XMLStreamException, IOException {
        String text = getText();
        writer.write(text);
        return text.length();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getText() {
        String str = this._coalescedText;
        if (str != null) {
            return str;
        }
        if (((1 << this._currEvent) & MASK_GET_TEXT) == 0) {
            reportWrongState(4);
        }
        return this._currNode.getNodeValue();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getTextCharacters(int i10, char[] cArr, int i11, int i12) {
        if (((1 << this._currEvent) & MASK_GET_TEXT_XXX) == 0) {
            reportWrongState(5);
        }
        String text = getText();
        if (i12 > text.length()) {
            i12 = text.length();
        }
        text.getChars(i10, i10 + i12, cArr, i11);
        return i12;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public char[] getTextCharacters() {
        return getText().toCharArray();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getTextLength() {
        if (((1 << this._currEvent) & MASK_GET_TEXT_XXX) == 0) {
            reportWrongState(5);
        }
        return getText().length();
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int getTextStart() {
        if (((1 << this._currEvent) & MASK_GET_TEXT_XXX) != 0) {
            return 0;
        }
        reportWrongState(5);
        return 0;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public String getVersion() {
        return null;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean hasName() {
        int i10 = this._currEvent;
        return i10 == 1 || i10 == 2;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean hasNext() {
        return this._currEvent != 8;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean hasText() {
        return ((1 << this._currEvent) & MASK_GET_TEXT) != 0;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isAttributeSpecified(int i10) {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        Attr attr = (Attr) ((Element) this._currNode).getAttributes().item(i10);
        if (attr != null) {
            return attr.getSpecified();
        }
        handleIllegalAttrIndex(i10);
        return false;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isCharacters() {
        return this._currEvent == 4;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public boolean isEmptyElement() throws XMLStreamException {
        return false;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isEndElement() {
        return this._currEvent == 2;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public abstract boolean isPropertySupported(String str);

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isStandalone() {
        return false;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isStartElement() {
        return this._currEvent == 1;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean isWhiteSpace() {
        int i10 = this._currEvent;
        if (i10 != 4 && i10 != 12) {
            return i10 == 6;
        }
        String text = getText();
        int length = text.length();
        for (int i11 = 0; i11 < length; i11++) {
            if (text.charAt(i11) > ' ') {
                return false;
            }
        }
        return true;
    }

    @Override // javax.xml.stream.XMLStreamReader
    public int next() throws XMLStreamException {
        this._coalescedText = null;
        int i10 = this._currEvent;
        if (i10 != 1) {
            if (i10 == 2) {
                this._depth--;
                this._attrList = null;
                this._nsDeclList = null;
                if (this._currNode == this._rootNode) {
                    this._currEvent = 8;
                    return 8;
                }
            } else if (i10 == 7) {
                short nodeType = this._currNode.getNodeType();
                if (nodeType == 1) {
                    this._currEvent = 1;
                    return 1;
                }
                if (nodeType != 9 && nodeType != 11) {
                    throw new XMLStreamException("Internal error: unexpected DOM root node type " + ((int) this._currNode.getNodeType()) + " for node '" + this._currNode + "'");
                }
                Node firstChild = this._currNode.getFirstChild();
                this._currNode = firstChild;
                if (firstChild == null) {
                    this._currEvent = 8;
                    return 8;
                }
            } else if (i10 == 8) {
                throw new NoSuchElementException("Can not call next() after receiving END_DOCUMENT");
            }
            Node nextSibling = this._currNode.getNextSibling();
            if (nextSibling == null) {
                Node parentNode = this._currNode.getParentNode();
                this._currNode = parentNode;
                short nodeType2 = parentNode.getNodeType();
                if (nodeType2 == 1) {
                    this._currEvent = 2;
                    return 2;
                }
                if (this._currNode != this._rootNode || (nodeType2 != 9 && nodeType2 != 11)) {
                    throw new XMLStreamException(q.d(nodeType2, "Internal error: non-element parent node (", ") that is not the initial root node"));
                }
                this._currEvent = 8;
                return 8;
            }
            this._currNode = nextSibling;
        } else {
            this._depth++;
            this._attrList = null;
            Node firstChild2 = this._currNode.getFirstChild();
            if (firstChild2 == null) {
                this._currEvent = 2;
                return 2;
            }
            this._nsDeclList = null;
            this._currNode = firstChild2;
        }
        switch (this._currNode.getNodeType()) {
            case 1:
                this._currEvent = 1;
                break;
            case 2:
            case 6:
            case 12:
                throw new XMLStreamException("Internal error: unexpected DOM node type " + ((int) this._currNode.getNodeType()) + " (attr/entity/notation?), for node '" + this._currNode + "'");
            case 3:
                if (!this._coalescing) {
                    this._currEvent = 4;
                } else {
                    coalesceText(4);
                }
                break;
            case 4:
                if (!this._coalescing) {
                    this._currEvent = 12;
                } else {
                    coalesceText(12);
                }
                break;
            case 5:
                this._currEvent = 9;
                break;
            case 7:
                this._currEvent = 3;
                break;
            case 8:
                this._currEvent = 5;
                break;
            case 9:
            case 11:
            default:
                throw new XMLStreamException("Internal error: unrecognized DOM node type " + ((int) this._currNode.getNodeType()) + ", for node '" + this._currNode + "'");
            case 10:
                this._currEvent = 11;
                break;
        }
        return this._currEvent;
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:4:0x0008. Please report as an issue. */
    @Override // javax.xml.stream.XMLStreamReader
    public int nextTag() throws XMLStreamException {
        while (true) {
            int next = next();
            if (next != 12) {
                switch (next) {
                    case 1:
                    case 2:
                        break;
                    case 3:
                    case 5:
                    case 6:
                        break;
                    case 4:
                        break;
                    default:
                        throwStreamException("Received event " + Stax2Util.eventTypeDesc(next) + ", instead of START_ELEMENT or END_ELEMENT.");
                        break;
                }
                return next;
            }
            if (!isWhiteSpace()) {
                throwStreamException("Received non-all-whitespace CHARACTERS or CDATA event in nextTag().");
                throwStreamException("Received event " + Stax2Util.eventTypeDesc(next) + ", instead of START_ELEMENT or END_ELEMENT.");
            }
        }
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsArray(TypedArrayDecoder typedArrayDecoder) throws Throwable {
        int i10 = this._currEvent;
        if (i10 == 1) {
            Node firstChild = this._currNode.getFirstChild();
            if (firstChild == null) {
                this._currEvent = 2;
                return -1;
            }
            this._coalescedText = coalesceTypedText(firstChild);
            this._currEvent = 4;
            this._currNode = this._currNode.getLastChild();
        } else {
            if (i10 != 4 && i10 != 12) {
                if (i10 == 2) {
                    return -1;
                }
                reportWrongState(6);
            }
            if (this._coalescedText == null) {
                throw new IllegalStateException("First call to readElementAsArray() must be for a START_ELEMENT, not directly for a textual event");
            }
        }
        String str = this._coalescedText;
        int length = str.length();
        int i11 = 0;
        String strSubstring = null;
        int i12 = 0;
        loop0: do {
            if (i11 >= length) {
                break;
            }
            while (true) {
                try {
                    try {
                        if (str.charAt(i11) <= ' ') {
                            i11++;
                            if (i11 >= length) {
                                break loop0;
                            }
                        }
                    } catch (IllegalArgumentException e10) {
                        e = e10;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            }
            int i13 = i11 + 1;
            while (i13 < length) {
                try {
                    if (str.charAt(i13) <= ' ') {
                        break;
                    }
                    i13++;
                } catch (IllegalArgumentException e11) {
                    e = e11;
                    i11 = i13;
                    throw new TypedXMLStreamException(strSubstring, e.getMessage(), getLocation(), e);
                } catch (Throwable th3) {
                    th = th3;
                    i11 = i13;
                    this._coalescedText = length - i11 >= 1 ? str.substring(i11) : "";
                    throw th;
                }
            }
            i12++;
            strSubstring = str.substring(i11, i13);
            i11 = i13 + 1;
        } while (!typedArrayDecoder.decodeValue(strSubstring));
        this._coalescedText = length - i11 >= 1 ? str.substring(i11) : "";
        if (i12 >= 1) {
            return i12;
        }
        this._currEvent = 2;
        this._currNode = this._currNode.getParentNode();
        return -1;
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsBinary(byte[] bArr, int i10, int i11) throws XMLStreamException {
        return readElementAsBinary(bArr, i10, i11, Base64Variants.getDefaultVariant());
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsBinary(byte[] bArr, int i10, int i11, Base64Variant base64Variant) throws XMLStreamException {
        int next;
        int i12 = i10;
        int i13 = i11;
        if (bArr == null) {
            throw new IllegalArgumentException("resultBuffer is null");
        }
        if (i12 < 0) {
            throw new IllegalArgumentException(g.c(p.b(i12, "Illegal offset (", "), must be [0, "), bArr.length, "["));
        }
        int i14 = 1;
        if (i13 < 1 || i12 + i13 > bArr.length) {
            if (i13 == 0) {
                return 0;
            }
            StringBuilder sbB = p.b(i13, "Illegal maxLength (", "), has to be positive number, and offset+maxLength can not exceed");
            sbB.append(bArr.length);
            throw new IllegalArgumentException(sbB.toString());
        }
        StringBase64Decoder stringBase64Decoder_base64Decoder = _base64Decoder();
        int i15 = this._currEvent;
        if (((1 << i15) & MASK_TYPED_ACCESS_BINARY) == 0) {
            if (i15 != 2) {
                reportWrongState(6);
            } else if (!stringBase64Decoder_base64Decoder.hasData()) {
                return -1;
            }
        }
        if (i15 == 1) {
            while (true) {
                int next2 = next();
                if (next2 != 2) {
                    if (next2 != 5 && next2 != 3) {
                        if (((1 << next2) & MASK_GET_ELEMENT_TEXT) == 0) {
                            reportParseProblem(4);
                        }
                        stringBase64Decoder_base64Decoder.init(base64Variant, true, getText());
                        break;
                    }
                } else {
                    return -1;
                }
            }
        }
        int i16 = 0;
        while (true) {
            try {
                int iDecode = stringBase64Decoder_base64Decoder.decode(bArr, i12, i13);
                i12 += iDecode;
                i16 += iDecode;
                i13 -= iDecode;
                if (i13 < i14 || this._currEvent == 2) {
                    break;
                }
                while (true) {
                    next = next();
                    if (next != 5 && next != 3 && next != 6) {
                        break;
                    }
                }
                if (next == 2) {
                    int iEndOfContent = stringBase64Decoder_base64Decoder.endOfContent();
                    if (iEndOfContent < 0) {
                        throw _constructTypeException("Incomplete base64 triplet at the end of decoded content", "");
                    }
                    if (iEndOfContent <= 0) {
                        break;
                    }
                } else {
                    if (((1 << next) & MASK_GET_ELEMENT_TEXT) == 0) {
                        reportParseProblem(4);
                    }
                    stringBase64Decoder_base64Decoder.init(base64Variant, false, getText());
                }
                i14 = 1;
            } catch (IllegalArgumentException e10) {
                throw _constructTypeException(e10, "");
            }
        }
        if (i16 > 0) {
            return i16;
        }
        return -1;
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsDoubleArray(double[] dArr, int i10, int i11) throws XMLStreamException {
        return readElementAsArray(_decoderFactory().getDoubleArrayDecoder(dArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsFloatArray(float[] fArr, int i10, int i11) throws XMLStreamException {
        return readElementAsArray(_decoderFactory().getFloatArrayDecoder(fArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsIntArray(int[] iArr, int i10, int i11) throws XMLStreamException {
        return readElementAsArray(_decoderFactory().getIntArrayDecoder(iArr, i10, i11));
    }

    @Override // org.codehaus.stax2.typed.TypedXMLStreamReader
    public int readElementAsLongArray(long[] jArr, int i10, int i11) throws XMLStreamException {
        return readElementAsArray(_decoderFactory().getLongArrayDecoder(jArr, i10, i11));
    }

    public void reportParseProblem(int i10) throws XMLStreamException {
        throwStreamException(findErrorDesc(i10, this._currEvent));
    }

    public void reportWrongState(int i10) {
        throw new IllegalStateException(findErrorDesc(i10, this._currEvent));
    }

    @Override // javax.xml.stream.XMLStreamReader
    public void require(int i10, String str, String str2) throws XMLStreamException {
        int i11 = this._currEvent;
        if (i11 != i10 && (i11 == 12 || i11 == 6)) {
            i11 = 4;
        }
        if (i10 != i11) {
            throwStreamException("Required type " + Stax2Util.eventTypeDesc(i10) + ", current type " + Stax2Util.eventTypeDesc(i11));
        }
        if (str2 != null) {
            if (i11 != 1 && i11 != 2 && i11 != 9) {
                throwStreamException("Required a non-null local name, but current token not a START_ELEMENT, END_ELEMENT or ENTITY_REFERENCE (was " + Stax2Util.eventTypeDesc(this._currEvent) + ")");
            }
            String localName = getLocalName();
            if (localName != str2 && !localName.equals(str2)) {
                throwStreamException(x.d("Required local name '", str2, "'; current local name '", localName, "'."));
            }
        }
        if (str != null) {
            if (i11 != 1 && i11 != 2) {
                throwStreamException("Required non-null NS URI, but current token not a START_ELEMENT or END_ELEMENT (was " + Stax2Util.eventTypeDesc(i11) + ")");
            }
            String namespaceURI = getNamespaceURI();
            if (str.length() != 0) {
                if (str == namespaceURI || str.equals(namespaceURI)) {
                    return;
                }
                throwStreamException(x.d("Required namespace '", str, "'; have '", namespaceURI, "'."));
                return;
            }
            if (namespaceURI == null || namespaceURI.length() <= 0) {
                return;
            }
            throwStreamException("Required empty namespace, instead have '" + namespaceURI + "'.");
        }
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    @Deprecated
    public void setFeature(String str, Object obj) {
        throw new IllegalArgumentException(a.b("Unrecognized feature \"", str, "\""));
    }

    public void setInternNames(boolean z10) {
        this._cfgInternNames = z10;
    }

    public void setInternNsURIs(boolean z10) {
        this._cfgInternNsURIs = z10;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public abstract boolean setProperty(String str, Object obj);

    @Override // org.codehaus.stax2.validation.Validatable
    public ValidationProblemHandler setValidationProblemHandler(ValidationProblemHandler validationProblemHandler) {
        return null;
    }

    @Override // org.codehaus.stax2.XMLStreamReader2
    public void skipElement() throws XMLStreamException {
        if (this._currEvent != 1) {
            reportWrongState(1);
        }
        int i10 = 1;
        while (true) {
            int next = next();
            if (next == 1) {
                i10++;
            } else if (next == 2 && (i10 = i10 - 1) == 0) {
                return;
            }
        }
    }

    @Override // javax.xml.stream.XMLStreamReader
    public boolean standaloneSet() {
        return false;
    }

    @Override // org.codehaus.stax2.validation.Validatable
    public XMLValidator stopValidatingAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        return null;
    }

    @Override // org.codehaus.stax2.validation.Validatable
    public XMLValidator stopValidatingAgainst(XMLValidator xMLValidator) throws XMLStreamException {
        return null;
    }

    public void throwStreamException(String str) throws XMLStreamException {
        throwStreamException(str, getErrorLocation());
    }

    public abstract void throwStreamException(String str, Location location) throws XMLStreamException;

    @Override // org.codehaus.stax2.validation.Validatable
    public XMLValidator validateAgainst(XMLValidationSchema xMLValidationSchema) throws XMLStreamException {
        return null;
    }
}
