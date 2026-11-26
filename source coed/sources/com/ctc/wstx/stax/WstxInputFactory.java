package com.ctc.wstx.stax;

import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.ctc.wstx.dom.WstxDOMWrappingReader;
import com.ctc.wstx.dtd.DTDId;
import com.ctc.wstx.dtd.DTDSubset;
import com.ctc.wstx.evt.DefaultEventAllocator;
import com.ctc.wstx.evt.WstxEventReader;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.io.DefaultInputResolver;
import com.ctc.wstx.io.InputBootstrapper;
import com.ctc.wstx.io.InputSourceFactory;
import com.ctc.wstx.io.ReaderBootstrapper;
import com.ctc.wstx.io.StreamBootstrapper;
import com.ctc.wstx.io.SystemId;
import com.ctc.wstx.sr.ReaderCreator;
import com.ctc.wstx.sr.ValidatingStreamReader;
import com.ctc.wstx.util.DefaultXmlSymbolTable;
import com.ctc.wstx.util.SimpleCache;
import com.ctc.wstx.util.SymbolTable;
import com.ctc.wstx.util.URLUtil;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import java.net.URL;
import javax.xml.stream.EventFilter;
import javax.xml.stream.StreamFilter;
import javax.xml.stream.XMLEventReader;
import javax.xml.stream.XMLInputFactory;
import javax.xml.stream.XMLReporter;
import javax.xml.stream.XMLResolver;
import javax.xml.stream.XMLStreamException;
import javax.xml.stream.XMLStreamReader;
import javax.xml.stream.util.XMLEventAllocator;
import javax.xml.transform.Source;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.sax.SAXSource;
import javax.xml.transform.stream.StreamSource;
import org.codehaus.stax2.XMLEventReader2;
import org.codehaus.stax2.XMLInputFactory2;
import org.codehaus.stax2.XMLStreamReader2;
import org.codehaus.stax2.io.Stax2ByteArraySource;
import org.codehaus.stax2.io.Stax2Source;
import org.codehaus.stax2.ri.Stax2FilteredStreamReader;
import org.codehaus.stax2.ri.Stax2ReaderAdapter;
import org.codehaus.stax2.ri.evt.Stax2EventReaderAdapter;
import org.codehaus.stax2.ri.evt.Stax2FilteredEventReader;
import org.xml.sax.InputSource;

/* JADX INFO: loaded from: classes.dex */
public class WstxInputFactory extends XMLInputFactory2 implements ReaderCreator, InputConfigFlags {
    static final int MAX_SYMBOL_TABLE_GENERATIONS = 500;
    static final int MAX_SYMBOL_TABLE_SIZE = 12000;
    static final SymbolTable mRootSymbols;
    protected XMLEventAllocator mAllocator = null;
    protected SimpleCache<DTDId, DTDSubset> mDTDCache = null;
    private SymbolTable mSymbols = mRootSymbols;
    protected final ReaderConfig mConfig = ReaderConfig.createFullDefaults();

    static {
        SymbolTable defaultXmlSymbolTable = DefaultXmlSymbolTable.getInstance();
        mRootSymbols = defaultXmlSymbolTable;
        defaultXmlSymbolTable.setInternStrings(true);
    }

    private XMLStreamReader2 createSR(ReaderConfig readerConfig, SystemId systemId, InputStream inputStream, boolean z10, boolean z11) throws XMLStreamException {
        return doCreateSR(readerConfig, systemId, StreamBootstrapper.getInstance(null, systemId, inputStream), z10, z11);
    }

    private XMLStreamReader2 doCreateSR(ReaderConfig readerConfig, SystemId systemId, InputBootstrapper inputBootstrapper, boolean z10, boolean z11) throws XMLStreamException {
        if (!z11) {
            z11 = readerConfig.willAutoCloseInput();
        }
        boolean z12 = z11;
        try {
            Reader readerBootstrapInput = inputBootstrapper.bootstrapInput(readerConfig, true, 0);
            if (inputBootstrapper.declaredXml11()) {
                readerConfig.enableXml11(true);
            }
            return ValidatingStreamReader.createValidatingStreamReader(InputSourceFactory.constructDocumentSource(readerConfig, inputBootstrapper, null, systemId, readerBootstrapInput, z12), this, readerConfig, inputBootstrapper, z10);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // com.ctc.wstx.sr.ReaderCreator
    public synchronized void addCachedDTD(DTDId dTDId, DTDSubset dTDSubset) {
        try {
            if (this.mDTDCache == null) {
                this.mDTDCache = new SimpleCache<>(this.mConfig.getDtdCacheSize());
            }
            this.mDTDCache.add(dTDId, dTDSubset);
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public void addSymbol(String str) {
        synchronized (this.mSymbols) {
            this.mSymbols.findSymbol(str);
        }
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public void configureForConvenience() {
        this.mConfig.configureForConvenience();
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public void configureForLowMemUsage() {
        this.mConfig.configureForLowMemUsage();
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public void configureForRoundTripping() {
        this.mConfig.configureForRoundTripping();
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public void configureForSpeed() {
        this.mConfig.configureForSpeed();
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public void configureForXmlConformance() {
        this.mConfig.configureForXmlConformance();
    }

    public XMLEventAllocator createEventAllocator() {
        XMLEventAllocator xMLEventAllocator = this.mAllocator;
        if (xMLEventAllocator != null) {
            return xMLEventAllocator.newInstance();
        }
        return this.mConfig.willPreserveLocation() ? DefaultEventAllocator.getDefaultInstance() : DefaultEventAllocator.getFastInstance();
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventReader createFilteredReader(XMLEventReader xMLEventReader, EventFilter eventFilter) {
        return new Stax2FilteredEventReader(Stax2EventReaderAdapter.wrapIfNecessary(xMLEventReader), eventFilter);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLStreamReader createFilteredReader(XMLStreamReader xMLStreamReader, StreamFilter streamFilter) throws XMLStreamException {
        Stax2FilteredStreamReader stax2FilteredStreamReader = new Stax2FilteredStreamReader(xMLStreamReader, streamFilter);
        if (!streamFilter.accept(stax2FilteredStreamReader)) {
            stax2FilteredStreamReader.next();
        }
        return stax2FilteredStreamReader;
    }

    public ReaderConfig createPrivateConfig() {
        return this.mConfig.createNonShared(this.mSymbols.makeChild());
    }

    public XMLStreamReader2 createSR(ReaderConfig readerConfig, SystemId systemId, InputBootstrapper inputBootstrapper, boolean z10, boolean z11) throws XMLStreamException {
        return doCreateSR(readerConfig, systemId, inputBootstrapper, z10, z11);
    }

    public XMLStreamReader2 createSR(ReaderConfig readerConfig, String str, InputBootstrapper inputBootstrapper, boolean z10, boolean z11) throws XMLStreamException {
        URL baseURL = readerConfig.getBaseURL();
        if (baseURL == null && str != null && str.length() > 0) {
            try {
                baseURL = URLUtil.urlFromSystemId(str);
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        }
        return doCreateSR(readerConfig, SystemId.construct(str, baseURL), inputBootstrapper, z10, z11);
    }

    public XMLStreamReader2 createSR(ReaderConfig readerConfig, URL url, boolean z10, boolean z11) throws XMLStreamException {
        try {
            return createSR(readerConfig, SystemId.construct(url), URLUtil.inputStreamFromURL(url), z10, z11);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    public XMLStreamReader2 createSR(SystemId systemId, InputStream inputStream, String str, boolean z10, boolean z11) throws XMLStreamException {
        if (inputStream == null) {
            throw new IllegalArgumentException("Null InputStream is not a valid argument");
        }
        ReaderConfig readerConfigCreatePrivateConfig = createPrivateConfig();
        return (str == null || str.length() == 0) ? createSR(readerConfigCreatePrivateConfig, systemId, StreamBootstrapper.getInstance(null, systemId, inputStream), z10, z11) : createSR(readerConfigCreatePrivateConfig, systemId, ReaderBootstrapper.getInstance(null, systemId, DefaultInputResolver.constructOptimizedReader(readerConfigCreatePrivateConfig, inputStream, false, str), str), z10, z11);
    }

    public XMLStreamReader2 createSR(SystemId systemId, Reader reader, boolean z10, boolean z11) throws XMLStreamException {
        return createSR(createPrivateConfig(), systemId, ReaderBootstrapper.getInstance(null, systemId, reader, null), z10, z11);
    }

    public XMLStreamReader2 createSR(File file, boolean z10, boolean z11) throws XMLStreamException {
        URL baseURL;
        ReaderConfig readerConfigCreatePrivateConfig = createPrivateConfig();
        try {
            if (file.isAbsolute() || (baseURL = readerConfigCreatePrivateConfig.getBaseURL()) == null) {
                return createSR(readerConfigCreatePrivateConfig, SystemId.construct(URLUtil.toURL(file)), new FileInputStream(file), z10, z11);
            }
            URL url = new URL(baseURL, file.getPath());
            return createSR(readerConfigCreatePrivateConfig, SystemId.construct(url), URLUtil.inputStreamFromURL(url), z10, z11);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0, types: [com.ctc.wstx.stax.WstxInputFactory] */
    /* JADX WARN: Type inference failed for: r4v3, types: [com.ctc.wstx.io.InputBootstrapper] */
    /* JADX WARN: Type inference failed for: r5v10 */
    /* JADX WARN: Type inference failed for: r5v11 */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r5v7, types: [java.io.Reader] */
    public XMLStreamReader2 createSR(Source source, boolean z10) throws XMLStreamException, IOException {
        String systemId;
        InputStream inputStreamConstructInputStream;
        String encoding;
        Reader characterStream;
        boolean zWillAutoCloseInput;
        String encoding2;
        String publicId;
        ?? reader;
        StreamBootstrapper streamBootstrapper;
        ReaderConfig readerConfigCreatePrivateConfig = createPrivateConfig();
        Object streamBootstrapper2 = null;
        if (source instanceof Stax2Source) {
            Stax2Source stax2Source = (Stax2Source) source;
            systemId = stax2Source.getSystemId();
            String publicId2 = stax2Source.getPublicId();
            encoding2 = stax2Source.getEncoding();
            try {
                if (source instanceof Stax2ByteArraySource) {
                    Stax2ByteArraySource stax2ByteArraySource = (Stax2ByteArraySource) source;
                    streamBootstrapper = StreamBootstrapper.getInstance(publicId2, SystemId.construct(systemId), stax2ByteArraySource.getBuffer(), stax2ByteArraySource.getBufferStart(), stax2ByteArraySource.getBufferEnd());
                    inputStreamConstructInputStream = null;
                } else {
                    inputStreamConstructInputStream = stax2Source.constructInputStream();
                    if (inputStreamConstructInputStream == null) {
                        streamBootstrapper2 = stax2Source.constructReader();
                        streamBootstrapper = null;
                    } else {
                        streamBootstrapper = null;
                    }
                }
                Object obj = streamBootstrapper2;
                streamBootstrapper2 = streamBootstrapper;
                publicId = publicId2;
                reader = obj;
                zWillAutoCloseInput = true;
            } catch (IOException e10) {
                throw new WstxIOException(e10);
            }
        } else if (source instanceof StreamSource) {
            StreamSource streamSource = (StreamSource) source;
            systemId = streamSource.getSystemId();
            publicId = streamSource.getPublicId();
            InputStream inputStream = streamSource.getInputStream();
            reader = inputStream == null ? streamSource.getReader() : null;
            inputStreamConstructInputStream = inputStream;
            zWillAutoCloseInput = readerConfigCreatePrivateConfig.willAutoCloseInput();
            encoding2 = null;
        } else {
            if (!(source instanceof SAXSource)) {
                if (source instanceof DOMSource) {
                    return WstxDOMWrappingReader.createFrom((DOMSource) source, readerConfigCreatePrivateConfig);
                }
                throw new IllegalArgumentException("Can not instantiate Stax reader for XML source type " + source.getClass() + " (unrecognized type)");
            }
            SAXSource sAXSource = (SAXSource) source;
            systemId = sAXSource.getSystemId();
            InputSource inputSource = sAXSource.getInputSource();
            if (inputSource != null) {
                encoding = inputSource.getEncoding();
                InputStream byteStream = inputSource.getByteStream();
                if (byteStream == null) {
                    characterStream = inputSource.getCharacterStream();
                    inputStreamConstructInputStream = byteStream;
                } else {
                    inputStreamConstructInputStream = byteStream;
                    characterStream = null;
                }
            } else {
                inputStreamConstructInputStream = null;
                encoding = null;
                characterStream = null;
            }
            zWillAutoCloseInput = readerConfigCreatePrivateConfig.willAutoCloseInput();
            encoding2 = encoding;
            publicId = null;
            reader = characterStream;
        }
        if (streamBootstrapper2 == null) {
            if (reader != 0) {
                streamBootstrapper2 = ReaderBootstrapper.getInstance(publicId, SystemId.construct(systemId), reader, encoding2);
            } else {
                if (inputStreamConstructInputStream == null) {
                    if (systemId == null || systemId.length() <= 0) {
                        throw new XMLStreamException("Can not create Stax reader for the Source passed -- neither reader, input stream nor system id was accessible; can not use other types of sources (like embedded SAX streams)");
                    }
                    try {
                        return createSR(readerConfigCreatePrivateConfig, URLUtil.urlFromSystemId(systemId), z10, true);
                    } catch (IOException e11) {
                        throw new WstxIOException(e11);
                    }
                }
                streamBootstrapper2 = StreamBootstrapper.getInstance(publicId, SystemId.construct(systemId), inputStreamConstructInputStream);
            }
        }
        return createSR(readerConfigCreatePrivateConfig, systemId, streamBootstrapper2, z10, zWillAutoCloseInput);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventReader createXMLEventReader(InputStream inputStream) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), createSR((SystemId) null, inputStream, (String) null, true, false));
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventReader createXMLEventReader(InputStream inputStream, String str) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), createSR((SystemId) null, inputStream, str, true, false));
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventReader createXMLEventReader(Reader reader) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), createSR((SystemId) null, reader, true, false));
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventReader createXMLEventReader(String str, InputStream inputStream) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), createSR(SystemId.construct(str), inputStream, (String) null, true, false));
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventReader createXMLEventReader(String str, Reader reader) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), createSR(SystemId.construct(str), reader, true, false));
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventReader createXMLEventReader(XMLStreamReader xMLStreamReader) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), Stax2ReaderAdapter.wrapIfNecessary(xMLStreamReader));
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventReader createXMLEventReader(Source source) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), createSR(source, true));
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public XMLEventReader2 createXMLEventReader(File file) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), createSR(file, true, true));
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public XMLEventReader2 createXMLEventReader(URL url) throws XMLStreamException {
        return new WstxEventReader(createEventAllocator(), createSR(createPrivateConfig(), url, true, true));
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLStreamReader createXMLStreamReader(InputStream inputStream) throws XMLStreamException {
        return createSR((SystemId) null, inputStream, (String) null, false, false);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLStreamReader createXMLStreamReader(InputStream inputStream, String str) throws XMLStreamException {
        return createSR((SystemId) null, inputStream, str, false, false);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLStreamReader createXMLStreamReader(Reader reader) throws XMLStreamException {
        return createSR((SystemId) null, reader, false, false);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLStreamReader createXMLStreamReader(String str, InputStream inputStream) throws XMLStreamException {
        return createSR(SystemId.construct(str), inputStream, (String) null, false, false);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLStreamReader createXMLStreamReader(String str, Reader reader) throws XMLStreamException {
        return createSR(SystemId.construct(str), reader, false, false);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLStreamReader createXMLStreamReader(Source source) throws XMLStreamException {
        return createSR(source, false);
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public XMLStreamReader2 createXMLStreamReader(File file) throws XMLStreamException {
        return createSR(file, false, true);
    }

    @Override // org.codehaus.stax2.XMLInputFactory2
    public XMLStreamReader2 createXMLStreamReader(URL url) throws XMLStreamException {
        return createSR(createPrivateConfig(), url, false, true);
    }

    @Override // com.ctc.wstx.sr.ReaderCreator
    public synchronized DTDSubset findCachedDTD(DTDId dTDId) {
        SimpleCache<DTDId, DTDSubset> simpleCache;
        simpleCache = this.mDTDCache;
        return simpleCache == null ? null : simpleCache.find(dTDId);
    }

    public ReaderConfig getConfig() {
        return this.mConfig;
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLEventAllocator getEventAllocator() {
        return this.mAllocator;
    }

    @Override // javax.xml.stream.XMLInputFactory
    public Object getProperty(String str) {
        Object property = this.mConfig.getProperty(str);
        return (property == null && str.equals(XMLInputFactory.ALLOCATOR)) ? getEventAllocator() : property;
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLReporter getXMLReporter() {
        return this.mConfig.getXMLReporter();
    }

    @Override // javax.xml.stream.XMLInputFactory
    public XMLResolver getXMLResolver() {
        return this.mConfig.getXMLResolver();
    }

    @Override // javax.xml.stream.XMLInputFactory
    public boolean isPropertySupported(String str) {
        return this.mConfig.isPropertySupported(str);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public void setEventAllocator(XMLEventAllocator xMLEventAllocator) {
        this.mAllocator = xMLEventAllocator;
    }

    @Override // javax.xml.stream.XMLInputFactory
    public void setProperty(String str, Object obj) {
        if (this.mConfig.setProperty(str, obj) || !XMLInputFactory.ALLOCATOR.equals(str)) {
            return;
        }
        setEventAllocator((XMLEventAllocator) obj);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public void setXMLReporter(XMLReporter xMLReporter) {
        this.mConfig.setXMLReporter(xMLReporter);
    }

    @Override // javax.xml.stream.XMLInputFactory
    public void setXMLResolver(XMLResolver xMLResolver) {
        this.mConfig.setXMLResolver(xMLResolver);
    }

    @Override // com.ctc.wstx.sr.ReaderCreator
    public synchronized void updateSymbolTable(SymbolTable symbolTable) {
        try {
            if (symbolTable.isDirectChildOf(this.mSymbols)) {
                if (symbolTable.size() > MAX_SYMBOL_TABLE_SIZE || symbolTable.version() > 500) {
                    this.mSymbols = mRootSymbols;
                } else {
                    this.mSymbols.mergeChild(symbolTable);
                }
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
