package com.ctc.wstx.io;

import androidx.transition.j;
import com.ctc.wstx.api.ReaderConfig;
import com.ctc.wstx.cfg.XmlConsts;
import com.ctc.wstx.util.URLUtil;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.io.StringReader;
import java.io.UnsupportedEncodingException;
import java.net.URL;
import javax.xml.stream.XMLResolver;
import javax.xml.stream.XMLStreamException;
import javax.xml.transform.Source;
import javax.xml.transform.stream.StreamSource;

/* JADX INFO: loaded from: classes.dex */
public final class DefaultInputResolver {
    private DefaultInputResolver() {
    }

    public static Reader constructOptimizedReader(ReaderConfig readerConfig, InputStream inputStream, boolean z10, String str) throws XMLStreamException {
        BaseReader uTF32Reader;
        int inputBufferLength = readerConfig.getInputBufferLength();
        String strNormalize = CharsetNames.normalize(str);
        if (strNormalize == "UTF-8") {
            uTF32Reader = new UTF8Reader(readerConfig, inputStream, readerConfig.allocFullBBuffer(inputBufferLength), 0, 0, true);
        } else if (strNormalize == CharsetNames.CS_ISO_LATIN1) {
            uTF32Reader = new ISOLatinReader(readerConfig, inputStream, readerConfig.allocFullBBuffer(inputBufferLength), 0, 0, true);
        } else if (strNormalize == CharsetNames.CS_US_ASCII) {
            uTF32Reader = new AsciiReader(readerConfig, inputStream, readerConfig.allocFullBBuffer(inputBufferLength), 0, 0, true);
        } else {
            if (!strNormalize.startsWith(CharsetNames.CS_UTF32)) {
                try {
                    return new InputStreamReader(inputStream, str);
                } catch (UnsupportedEncodingException e10) {
                    throw new XMLStreamException("[unsupported encoding]: " + e10);
                }
            }
            uTF32Reader = new UTF32Reader(readerConfig, inputStream, readerConfig.allocFullBBuffer(inputBufferLength), 0, 0, true, strNormalize == CharsetNames.CS_UTF32BE);
        }
        if (z10) {
            uTF32Reader.setXmlCompliancy(XmlConsts.XML_V_11);
        }
        return uTF32Reader;
    }

    public static WstxInputSource resolveEntity(WstxInputSource wstxInputSource, URL url, String str, String str2, String str3, XMLResolver xMLResolver, ReaderConfig readerConfig, int i10) throws XMLStreamException, IOException {
        Object objResolveEntity;
        if (url == null && (url = wstxInputSource.getSource()) == null) {
            url = URLUtil.urlFromCurrentDir();
        }
        if (xMLResolver != null && (objResolveEntity = xMLResolver.resolveEntity(str2, str3, url.toExternalForm(), str)) != null) {
            return sourceFrom(wstxInputSource, readerConfig, str, i10, objResolveEntity);
        }
        if (str3 == null) {
            throw new XMLStreamException(j.g(new StringBuilder("Can not resolve "), str == null ? "[External DTD subset]" : a0.a.b("entity '", str, "'"), " without a system id (public id '", str2, "')"));
        }
        return sourceFromURL(wstxInputSource, readerConfig, str, i10, URLUtil.urlFromSystemId(str3, url), str2);
    }

    public static WstxInputSource resolveEntityUsing(WstxInputSource wstxInputSource, String str, String str2, String str3, XMLResolver xMLResolver, ReaderConfig readerConfig, int i10) throws XMLStreamException, IOException {
        URL source = wstxInputSource == null ? null : wstxInputSource.getSource();
        if (source == null) {
            source = URLUtil.urlFromCurrentDir();
        }
        Object objResolveEntity = xMLResolver.resolveEntity(str2, str3, source.toExternalForm(), str);
        if (objResolveEntity == null) {
            return null;
        }
        return sourceFrom(wstxInputSource, readerConfig, str, i10, objResolveEntity);
    }

    public static WstxInputSource sourceFrom(WstxInputSource wstxInputSource, ReaderConfig readerConfig, String str, int i10, Object obj) throws XMLStreamException, IOException, IllegalArgumentException {
        if (obj instanceof Source) {
            if (obj instanceof StreamSource) {
                return sourceFromSS(wstxInputSource, readerConfig, str, i10, (StreamSource) obj);
            }
            throw new IllegalArgumentException("Can not use other Source objects than StreamSource: got " + obj.getClass());
        }
        if (obj instanceof URL) {
            return sourceFromURL(wstxInputSource, readerConfig, str, i10, (URL) obj, null);
        }
        if (obj instanceof InputStream) {
            return sourceFromIS(wstxInputSource, readerConfig, str, i10, (InputStream) obj, null, null);
        }
        if (obj instanceof Reader) {
            return sourceFromR(wstxInputSource, readerConfig, str, i10, (Reader) obj, null, null);
        }
        if (obj instanceof String) {
            return sourceFromString(wstxInputSource, readerConfig, str, i10, (String) obj);
        }
        if (obj instanceof File) {
            return sourceFromURL(wstxInputSource, readerConfig, str, i10, URLUtil.toURL((File) obj), null);
        }
        throw new IllegalArgumentException("Unrecognized input argument type for sourceFrom(): " + obj.getClass());
    }

    private static WstxInputSource sourceFromIS(WstxInputSource wstxInputSource, ReaderConfig readerConfig, String str, int i10, InputStream inputStream, String str2, String str3) throws XMLStreamException, IOException {
        StreamBootstrapper streamBootstrapper = StreamBootstrapper.getInstance(str2, SystemId.construct(str3), inputStream);
        Reader readerBootstrapInput = streamBootstrapper.bootstrapInput(readerConfig, false, i10);
        URL source = wstxInputSource.getSource();
        if (str3 != null && str3.length() > 0) {
            source = URLUtil.urlFromSystemId(str3, source);
        }
        return InputSourceFactory.constructEntitySource(readerConfig, wstxInputSource, str, streamBootstrapper, str2, SystemId.construct(str3, source), i10, readerBootstrapInput);
    }

    private static WstxInputSource sourceFromR(WstxInputSource wstxInputSource, ReaderConfig readerConfig, String str, int i10, Reader reader, String str2, String str3) throws XMLStreamException, IOException {
        ReaderBootstrapper readerBootstrapper = ReaderBootstrapper.getInstance(str2, SystemId.construct(str3), reader, null);
        Reader readerBootstrapInput = readerBootstrapper.bootstrapInput(readerConfig, false, i10);
        URL source = wstxInputSource != null ? wstxInputSource.getSource() : null;
        if (str3 != null && str3.length() > 0) {
            source = URLUtil.urlFromSystemId(str3, source);
        }
        return InputSourceFactory.constructEntitySource(readerConfig, wstxInputSource, str, readerBootstrapper, str2, SystemId.construct(str3, source), i10, readerBootstrapInput);
    }

    private static WstxInputSource sourceFromSS(WstxInputSource wstxInputSource, ReaderConfig readerConfig, String str, int i10, StreamSource streamSource) throws XMLStreamException, IOException {
        InputBootstrapper readerBootstrapper;
        Reader reader = streamSource.getReader();
        String publicId = streamSource.getPublicId();
        String systemId = streamSource.getSystemId();
        URL source = wstxInputSource == null ? null : wstxInputSource.getSource();
        URL urlUrlFromSystemId = (systemId == null || systemId.length() == 0) ? null : URLUtil.urlFromSystemId(systemId, source);
        if (urlUrlFromSystemId != null) {
            source = urlUrlFromSystemId;
        }
        SystemId systemIdConstruct = SystemId.construct(systemId, source);
        if (reader == null) {
            InputStream inputStream = streamSource.getInputStream();
            if (inputStream == null) {
                if (urlUrlFromSystemId == null) {
                    throw new IllegalArgumentException("Can not create Stax reader for a StreamSource -- neither reader, input stream nor system id was set.");
                }
                inputStream = URLUtil.inputStreamFromURL(urlUrlFromSystemId);
            }
            readerBootstrapper = StreamBootstrapper.getInstance(publicId, systemIdConstruct, inputStream);
        } else {
            readerBootstrapper = ReaderBootstrapper.getInstance(publicId, systemIdConstruct, reader, null);
        }
        InputBootstrapper inputBootstrapper = readerBootstrapper;
        return InputSourceFactory.constructEntitySource(readerConfig, wstxInputSource, str, inputBootstrapper, publicId, systemIdConstruct, i10, inputBootstrapper.bootstrapInput(readerConfig, false, i10));
    }

    public static WstxInputSource sourceFromString(WstxInputSource wstxInputSource, ReaderConfig readerConfig, String str, int i10, String str2) throws XMLStreamException, IOException {
        return sourceFromR(wstxInputSource, readerConfig, str, i10, new StringReader(str2), null, str);
    }

    private static WstxInputSource sourceFromURL(WstxInputSource wstxInputSource, ReaderConfig readerConfig, String str, int i10, URL url, String str2) throws XMLStreamException, IOException {
        InputStream inputStreamInputStreamFromURL = URLUtil.inputStreamFromURL(url);
        SystemId systemIdConstruct = SystemId.construct(url);
        StreamBootstrapper streamBootstrapper = StreamBootstrapper.getInstance(str2, systemIdConstruct, inputStreamInputStreamFromURL);
        return InputSourceFactory.constructEntitySource(readerConfig, wstxInputSource, str, streamBootstrapper, str2, systemIdConstruct, i10, streamBootstrapper.bootstrapInput(readerConfig, false, i10));
    }
}
