###### Class com.ctc.wstx.osgi.OutputFactoryProviderImpl (com.ctc.wstx.osgi.OutputFactoryProviderImpl)
.class public Lcom/ctc/wstx/osgi/OutputFactoryProviderImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/osgi/Stax2OutputFactoryProvider;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createOutputFactory()Lorg/codehaus/stax2/XMLOutputFactory2;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/stax/WstxOutputFactory;

    invoke-direct {v0}, Lcom/ctc/wstx/stax/WstxOutputFactory;-><init>()V

    return-object v0
.end method

.method public getProperties()Ljava/util/Properties;
    .registers 4

    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    const-string v1, "org.codehaus.stax2.implName"

    invoke-static {}, Lcom/ctc/wstx/api/ReaderConfig;->getImplName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    const-string v1, "org.codehaus.stax2.implVersion"

    invoke-static {}, Lcom/ctc/wstx/api/ReaderConfig;->getImplVersion()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    return-object v0
.end method
