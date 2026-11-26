package com.ctc.wstx.osgi;

import com.ctc.wstx.api.CommonConfig;
import com.ctc.wstx.dtd.DTDSchemaFactory;
import com.ctc.wstx.msv.RelaxNGSchemaFactory;
import com.ctc.wstx.msv.W3CSchemaFactory;
import java.util.Properties;
import org.codehaus.stax2.osgi.Stax2ValidationSchemaFactoryProvider;
import org.codehaus.stax2.validation.XMLValidationSchema;
import org.codehaus.stax2.validation.XMLValidationSchemaFactory;

/* JADX INFO: loaded from: classes.dex */
public abstract class ValidationSchemaFactoryProviderImpl implements Stax2ValidationSchemaFactoryProvider {
    final String mSchemaType;

    public static final class DTD extends ValidationSchemaFactoryProviderImpl {
        public DTD() {
            super(XMLValidationSchema.SCHEMA_ID_DTD);
        }

        @Override // com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl, org.codehaus.stax2.osgi.Stax2ValidationSchemaFactoryProvider
        public XMLValidationSchemaFactory createValidationSchemaFactory() {
            return new DTDSchemaFactory();
        }
    }

    public static final class RelaxNG extends ValidationSchemaFactoryProviderImpl {
        public RelaxNG() {
            super(XMLValidationSchema.SCHEMA_ID_RELAXNG);
        }

        @Override // com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl, org.codehaus.stax2.osgi.Stax2ValidationSchemaFactoryProvider
        public XMLValidationSchemaFactory createValidationSchemaFactory() {
            return new RelaxNGSchemaFactory();
        }
    }

    public static final class W3CSchema extends ValidationSchemaFactoryProviderImpl {
        public W3CSchema() {
            super("http://www.w3.org/2001/XMLSchema");
        }

        @Override // com.ctc.wstx.osgi.ValidationSchemaFactoryProviderImpl, org.codehaus.stax2.osgi.Stax2ValidationSchemaFactoryProvider
        public XMLValidationSchemaFactory createValidationSchemaFactory() {
            return new W3CSchemaFactory();
        }
    }

    public ValidationSchemaFactoryProviderImpl(String str) {
        this.mSchemaType = str;
    }

    public static ValidationSchemaFactoryProviderImpl[] createAll() {
        return new ValidationSchemaFactoryProviderImpl[]{new DTD(), new RelaxNG(), new W3CSchema()};
    }

    @Override // org.codehaus.stax2.osgi.Stax2ValidationSchemaFactoryProvider
    public abstract XMLValidationSchemaFactory createValidationSchemaFactory();

    public Properties getProperties() {
        Properties properties = new Properties();
        properties.setProperty("org.codehaus.stax2.implName", CommonConfig.getImplName());
        properties.setProperty("org.codehaus.stax2.implVersion", CommonConfig.getImplVersion());
        properties.setProperty(Stax2ValidationSchemaFactoryProvider.OSGI_SVC_PROP_SCHEMA_TYPE, this.mSchemaType);
        return properties;
    }

    @Override // org.codehaus.stax2.osgi.Stax2ValidationSchemaFactoryProvider
    public String getSchemaType() {
        return this.mSchemaType;
    }
}
