###### Class com.ctc.wstx.osgi.WstxBundleActivator (com.ctc.wstx.osgi.WstxBundleActivator)
.class public Lcom/ctc/wstx/osgi/WstxBundleActivator;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/osgi/framework/BundleActivator;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public start(Lorg/osgi/framework/BundleContext;)V
    .registers 8

    new-instance v0, Lcom/ctc/wstx/osgi/InputFactoryProviderImpl;

    invoke-direct {v0}, Lcom/ctc/wstx/osgi/InputFactoryProviderImpl;-><init>()V

    invoke-virtual {v0}, Lcom/ctc/wstx/osgi/InputFactoryProviderImpl;->getProperties()Ljava/util/Properties;

    move-result-object v1

    const-class v2, Lorg/codehaus/stax2/osgi/Stax2InputFactoryProvider;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v0, v1}, Lorg/osgi/framework/BundleContext;->registerService(Ljava/lang/String;Ljava/lang/Object;Ljava/util/Dictionary;)Lorg/osgi/framework/ServiceRegistration;

    new-instance v0, Lcom/ctc/wstx/osgi/OutputFactoryProviderImpl;

    invoke-direct {v0}, Lcom/ctc/wstx/osgi/OutputFactoryProviderImpl;-><init>()V

    invoke-virtual {v0}, Lcom/ctc/wstx/osgi/OutputFactoryProviderImpl;->getProperties()Ljava/util/Properties;

    move-result-object v1

    const-class v2, Lorg/codehaus/stax2/osgi/Stax2OutputFactoryProvider;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2, v0, v1}, Lorg/osgi/framework/BundleContext;->registerService(Ljava/lang/String;Ljava/lang/Object;Ljava/util/Dictionary;)Lorg/osgi/framework/ServiceRegistration;

    invoke-static {}, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;->createAll()[Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_2a
    if-ge v2, v1, :cond_3e

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lcom/ctc/wstx/osgi/ValidationSchemaFactoryProviderImpl;->getProperties()Ljava/util/Properties;

    move-result-object v4

    const-class v5, Lorg/codehaus/stax2/osgi/Stax2ValidationSchemaFactoryProvider;

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p1, v5, v3, v4}, Lorg/osgi/framework/BundleContext;->registerService(Ljava/lang/String;Ljava/lang/Object;Ljava/util/Dictionary;)Lorg/osgi/framework/ServiceRegistration;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2a

    :cond_3e
    return-void
.end method

.method public stop(Lorg/osgi/framework/BundleContext;)V
    .registers 2

    return-void
.end method
