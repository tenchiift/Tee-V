package com.ctc.wstx.stax;

import com.ctc.wstx.api.WriterConfig;
import com.ctc.wstx.cfg.OutputConfigFlags;
import com.ctc.wstx.dom.WstxDOMWrappingWriter;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.io.CharsetNames;
import com.ctc.wstx.io.UTF8Writer;
import com.ctc.wstx.sw.AsciiXmlWriter;
import com.ctc.wstx.sw.BufferingXmlWriter;
import com.ctc.wstx.sw.ISOLatin1XmlWriter;
import com.ctc.wstx.sw.NonNsStreamWriter;
import com.ctc.wstx.sw.RepairingNsStreamWriter;
import com.ctc.wstx.sw.SimpleNsStreamWriter;
import com.ctc.wstx.sw.XmlWriter;
import com.ctc.wstx.util.URLUtil;
import java.io.IOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Writer;
import javax.xml.stream.XMLEventWriter;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamWriter;
import javax.xml.transform.Result;
import javax.xml.transform.dom.DOMResult;
import javax.xml.transform.sax.SAXResult;
import javax.xml.transform.stream.StreamResult;
import org.codehaus.stax2.XMLOutputFactory2;
import org.codehaus.stax2.XMLStreamWriter2;
import org.codehaus.stax2.io.Stax2Result;
import org.codehaus.stax2.ri.Stax2EventWriterImpl;
import org.codehaus.stax2.ri.Stax2WriterAdapter;

/* JADX INFO: loaded from: classes.dex */
public class WstxOutputFactory extends XMLOutputFactory2 implements OutputConfigFlags {
    protected final WriterConfig mConfig = WriterConfig.createFullDefaults();

    private XMLStreamWriter2 createSW(OutputStream outputStream, Writer writer, String str, boolean z10) throws XMLStreamException {
        String str2;
        XmlWriter bufferingXmlWriter;
        WriterConfig writerConfigCreateNonShared = this.mConfig.createNonShared();
        boolean z11 = z10 || this.mConfig.willAutoCloseOutput();
        if (writer == null) {
            if (str == null) {
                str2 = "UTF-8";
            } else {
                if (str != "UTF-8" && str != CharsetNames.CS_ISO_LATIN1 && str != CharsetNames.CS_US_ASCII) {
                    str = CharsetNames.normalize(str);
                }
                str2 = str;
            }
            try {
                if (str2 == "UTF-8") {
                    bufferingXmlWriter = new BufferingXmlWriter(new UTF8Writer(writerConfigCreateNonShared, outputStream, z11), writerConfigCreateNonShared, str2, z11, outputStream, 16);
                } else if (str2 == CharsetNames.CS_ISO_LATIN1) {
                    bufferingXmlWriter = new ISOLatin1XmlWriter(outputStream, writerConfigCreateNonShared, z11);
                } else {
                    bufferingXmlWriter = str2 == CharsetNames.CS_US_ASCII ? new AsciiXmlWriter(outputStream, writerConfigCreateNonShared, z11) : new BufferingXmlWriter(new OutputStreamWriter(outputStream, str2), writerConfigCreateNonShared, str2, z11, outputStream, -1);
                }
            } catch (IOException e10) {
                throw new XMLStreamException(e10);
            }
        } else {
            if (str == null) {
                str = CharsetNames.findEncodingFor(writer);
            }
            str2 = str;
            try {
                bufferingXmlWriter = new BufferingXmlWriter(writer, writerConfigCreateNonShared, str2, z11, null, -1);
            } catch (IOException e11) {
                throw new XMLStreamException(e11);
            }
        }
        return createSW(str2, writerConfigCreateNonShared, bufferingXmlWriter);
    }

    /* JADX WARN: Code duplicated, block: B:31:0x004e  */
    /* JADX WARN: Code duplicated, block: B:33:0x0053 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0055  */
    /* JADX WARN: Code duplicated, block: B:36:0x005a  */
    private XMLStreamWriter2 createSW(Result result) throws XMLStreamException {
        String systemId;
        Writer writer;
        OutputStream outputStream;
        boolean z10;
        if (!(result instanceof Stax2Result)) {
            if (result instanceof StreamResult) {
                StreamResult streamResult = (StreamResult) result;
                outputStream = streamResult.getOutputStream();
                systemId = streamResult.getSystemId();
                writer = outputStream == null ? streamResult.getWriter() : null;
                z10 = false;
            } else {
                if (!(result instanceof SAXResult)) {
                    if (result instanceof DOMResult) {
                        return WstxDOMWrappingWriter.createFrom(this.mConfig.createNonShared(), (DOMResult) result);
                    }
                    throw new IllegalArgumentException("Can not instantiate a writer for XML result type " + result.getClass() + " (unrecognized type)");
                }
                systemId = ((SAXResult) result).getSystemId();
                if (systemId == null || systemId.length() == 0) {
                    throw new XMLStreamException("Can not create a stream writer for a SAXResult that does not have System Id (support for using SAX input source not implemented)");
                }
                writer = null;
                outputStream = null;
            }
            if (outputStream != null) {
                return createSW(outputStream, null, null, z10);
            }
            if (writer != null) {
                return createSW(null, writer, null, z10);
            }
            if (systemId != null || systemId.length() <= 0) {
                throw new XMLStreamException("Can not create Stax writer for passed-in Result -- neither writer, output stream or system id was accessible");
            }
            try {
                return createSW(URLUtil.outputStreamFromURL(URLUtil.urlFromSystemId(systemId)), null, null, true);
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        }
        Stax2Result stax2Result = (Stax2Result) result;
        try {
            outputStream = stax2Result.constructOutputStream();
            writer = outputStream == null ? stax2Result.constructWriter() : null;
            systemId = null;
        } catch (IOException e11) {
            throw new WstxIOException(e11);
        }
        z10 = true;
        if (outputStream != null) {
            return createSW(outputStream, null, null, z10);
        }
        if (writer != null) {
            return createSW(null, writer, null, z10);
        }
        if (systemId != null) {
        }
        throw new XMLStreamException("Can not create Stax writer for passed-in Result -- neither writer, output stream or system id was accessible");
    }

    @Override // org.codehaus.stax2.XMLOutputFactory2
    public void configureForRobustness() {
        this.mConfig.configureForRobustness();
    }

    @Override // org.codehaus.stax2.XMLOutputFactory2
    public void configureForSpeed() {
        this.mConfig.configureForSpeed();
    }

    @Override // org.codehaus.stax2.XMLOutputFactory2
    public void configureForXmlConformance() {
        this.mConfig.configureForXmlConformance();
    }

    public XMLStreamWriter2 createSW(String str, WriterConfig writerConfig, XmlWriter xmlWriter) {
        if (writerConfig.willSupportNamespaces()) {
            return writerConfig.automaticNamespacesEnabled() ? new RepairingNsStreamWriter(xmlWriter, str, writerConfig) : new SimpleNsStreamWriter(xmlWriter, str, writerConfig);
        }
        return new NonNsStreamWriter(xmlWriter, str, writerConfig);
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public XMLEventWriter createXMLEventWriter(OutputStream outputStream) throws XMLStreamException {
        return createXMLEventWriter(outputStream, (String) null);
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public XMLEventWriter createXMLEventWriter(OutputStream outputStream, String str) throws XMLStreamException {
        if (outputStream != null) {
            return new Stax2EventWriterImpl(createSW(outputStream, null, str, false));
        }
        throw new IllegalArgumentException("Null OutputStream is not a valid argument");
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public XMLEventWriter createXMLEventWriter(Writer writer) throws XMLStreamException {
        if (writer != null) {
            return new Stax2EventWriterImpl(createSW(null, writer, null, false));
        }
        throw new IllegalArgumentException("Null Writer is not a valid argument");
    }

    @Override // org.codehaus.stax2.XMLOutputFactory2
    public XMLEventWriter createXMLEventWriter(Writer writer, String str) throws XMLStreamException {
        return new Stax2EventWriterImpl(createSW(null, writer, str, false));
    }

    @Override // org.codehaus.stax2.XMLOutputFactory2
    public XMLEventWriter createXMLEventWriter(XMLStreamWriter xMLStreamWriter) throws XMLStreamException {
        return new Stax2EventWriterImpl(Stax2WriterAdapter.wrapIfNecessary(xMLStreamWriter));
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public XMLEventWriter createXMLEventWriter(Result result) throws XMLStreamException {
        return new Stax2EventWriterImpl(createSW(result));
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public XMLStreamWriter createXMLStreamWriter(OutputStream outputStream) throws XMLStreamException {
        return createXMLStreamWriter(outputStream, (String) null);
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public XMLStreamWriter createXMLStreamWriter(OutputStream outputStream, String str) throws XMLStreamException {
        if (outputStream != null) {
            return createSW(outputStream, null, str, false);
        }
        throw new IllegalArgumentException("Null OutputStream is not a valid argument");
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public XMLStreamWriter createXMLStreamWriter(Writer writer) throws XMLStreamException {
        if (writer != null) {
            return createSW(null, writer, null, false);
        }
        throw new IllegalArgumentException("Null Writer is not a valid argument");
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public XMLStreamWriter createXMLStreamWriter(Result result) throws XMLStreamException {
        return createSW(result);
    }

    @Override // org.codehaus.stax2.XMLOutputFactory2
    public XMLStreamWriter2 createXMLStreamWriter(Writer writer, String str) throws XMLStreamException {
        return createSW(null, writer, str, false);
    }

    public WriterConfig getConfig() {
        return this.mConfig;
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public Object getProperty(String str) {
        return this.mConfig.getProperty(str);
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public boolean isPropertySupported(String str) {
        return this.mConfig.isPropertySupported(str);
    }

    @Override // javax.xml.stream.XMLOutputFactory
    public void setProperty(String str, Object obj) {
        this.mConfig.setProperty(str, obj);
    }
}
