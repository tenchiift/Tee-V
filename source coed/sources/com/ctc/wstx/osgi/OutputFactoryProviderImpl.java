package com.ctc.wstx.osgi;

import com.ctc.wstx.api.CommonConfig;
import com.ctc.wstx.stax.WstxOutputFactory;
import java.util.Properties;
import org.codehaus.stax2.XMLOutputFactory2;
import org.codehaus.stax2.osgi.Stax2OutputFactoryProvider;

/* JADX INFO: loaded from: classes.dex */
public class OutputFactoryProviderImpl implements Stax2OutputFactoryProvider {
    @Override // org.codehaus.stax2.osgi.Stax2OutputFactoryProvider
    public XMLOutputFactory2 createOutputFactory() {
        return new WstxOutputFactory();
    }

    public Properties getProperties() {
        Properties properties = new Properties();
        properties.setProperty("org.codehaus.stax2.implName", CommonConfig.getImplName());
        properties.setProperty("org.codehaus.stax2.implVersion", CommonConfig.getImplVersion());
        return properties;
    }
}
