package com.ctc.wstx.msv;

import androidx.appcompat.app.q;
import com.ctc.wstx.api.ValidatorConfig;
import com.ctc.wstx.exc.WstxIOException;
import com.ctc.wstx.shaded.msv_core.reader.util.IgnoreController;
import com.ctc.wstx.util.URLUtil;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import java.net.URL;
import javax.xml.parsers.SAXParserFactory;
import javax.xml.stream.XMLStreamException;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidationSchemaFactory;
import org.xml.sax.InputSource;
import org.xml.sax.Locator;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseSchemaFactory extends XMLValidationSchemaFactory {
    protected static SAXParserFactory sSaxFactory;
    protected final ValidatorConfig mConfig;

    public static final class MyGrammarController extends IgnoreController {
        public String mErrorMsg = null;

        @Override // com.ctc.wstx.shaded.msv_core.reader.util.IgnoreController, com.ctc.wstx.shaded.msv_core.reader.GrammarReaderController
        public void error(Locator[] locatorArr, String str, Exception exc) {
            if (this.mErrorMsg == null) {
                this.mErrorMsg = str;
            } else {
                this.mErrorMsg = q.c(new StringBuilder(), this.mErrorMsg, "; ", str);
            }
        }
    }

    public BaseSchemaFactory(String str) {
        super(str);
        this.mConfig = ValidatorConfig.createDefaults();
    }

    public static synchronized SAXParserFactory getSaxFactory() {
        try {
            if (sSaxFactory == null) {
                SAXParserFactory sAXParserFactoryNewInstance = SAXParserFactory.newInstance();
                sSaxFactory = sAXParserFactoryNewInstance;
                sAXParserFactoryNewInstance.setNamespaceAware(true);
            }
        } catch (Throwable th2) {
            throw th2;
        }
        return sSaxFactory;
    }

    @Override // org.codehaus.stax2.validation.XMLValidationSchemaFactory
    public XMLValidationSchema createSchema(File file) throws XMLStreamException {
        try {
            return createSchema(file.toURL());
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.validation.XMLValidationSchemaFactory
    public XMLValidationSchema createSchema(InputStream inputStream, String str, String str2, String str3) throws XMLStreamException {
        InputSource inputSource = new InputSource(inputStream);
        inputSource.setEncoding(str);
        inputSource.setPublicId(str2);
        inputSource.setSystemId(str3);
        return loadSchema(inputSource, str3);
    }

    @Override // org.codehaus.stax2.validation.XMLValidationSchemaFactory
    public XMLValidationSchema createSchema(Reader reader, String str, String str2) throws XMLStreamException {
        InputSource inputSource = new InputSource(reader);
        inputSource.setPublicId(str);
        inputSource.setSystemId(str2);
        return loadSchema(inputSource, str2);
    }

    @Override // org.codehaus.stax2.validation.XMLValidationSchemaFactory
    public XMLValidationSchema createSchema(URL url) throws XMLStreamException {
        try {
            InputSource inputSource = new InputSource(URLUtil.inputStreamFromURL(url));
            inputSource.setSystemId(url.toExternalForm());
            return loadSchema(inputSource, url);
        } catch (IOException e10) {
            throw new WstxIOException(e10);
        }
    }

    @Override // org.codehaus.stax2.validation.XMLValidationSchemaFactory
    public Object getProperty(String str) {
        return this.mConfig.getProperty(str);
    }

    @Override // org.codehaus.stax2.validation.XMLValidationSchemaFactory
    public boolean isPropertySupported(String str) {
        return this.mConfig.isPropertySupported(str);
    }

    public abstract XMLValidationSchema loadSchema(InputSource inputSource, Object obj) throws XMLStreamException;

    @Override // org.codehaus.stax2.validation.XMLValidationSchemaFactory
    public boolean setProperty(String str, Object obj) {
        return this.mConfig.setProperty(str, obj);
    }
}
