package com.ctc.wstx.osgi;

import com.ctc.wstx.api.CommonConfig;
import com.ctc.wstx.stax.WstxInputFactory;
import java.util.Properties;
import org.codehaus.stax2.XMLInputFactory2;
import org.codehaus.stax2.osgi.Stax2InputFactoryProvider;

/* JADX INFO: loaded from: classes.dex */
public class InputFactoryProviderImpl implements Stax2InputFactoryProvider {
    @Override // org.codehaus.stax2.osgi.Stax2InputFactoryProvider
    public XMLInputFactory2 createInputFactory() {
        return new WstxInputFactory();
    }

    public Properties getProperties() {
        Properties properties = new Properties();
        properties.setProperty("org.codehaus.stax2.implName", CommonConfig.getImplName());
        properties.setProperty("org.codehaus.stax2.implVersion", CommonConfig.getImplVersion());
        return properties;
    }
}
