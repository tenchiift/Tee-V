###### Class com.ctc.wstx.msv.BaseSchemaFactory (com.ctc.wstx.msv.BaseSchemaFactory)
.class public abstract Lcom/ctc/wstx/msv/BaseSchemaFactory;
.super Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;


# static fields
.field protected static sSaxFactory:Ljavax/xml/parsers/SAXParserFactory;


# instance fields
.field protected final mConfig:Lcom/ctc/wstx/api/ValidatorConfig;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/validation/XMLValidationSchemaFactory;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/ctc/wstx/api/ValidatorConfig;->createDefaults()Lcom/ctc/wstx/api/ValidatorConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory;->mConfig:Lcom/ctc/wstx/api/ValidatorConfig;

    return-void
.end method

.method public static declared-synchronized getSaxFactory()Ljavax/xml/parsers/SAXParserFactory;
    .registers 3

    const-class v0, Lcom/ctc/wstx/msv/BaseSchemaFactory;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/ctc/wstx/msv/BaseSchemaFactory;->sSaxFactory:Ljavax/xml/parsers/SAXParserFactory;

    if-nez v1, :cond_14

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v1

    sput-object v1, Lcom/ctc/wstx/msv/BaseSchemaFactory;->sSaxFactory:Ljavax/xml/parsers/SAXParserFactory;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    goto :goto_14

    :catchall_12
    move-exception v1

    goto :goto_18

    :cond_14
    :goto_14
    sget-object v1, Lcom/ctc/wstx/msv/BaseSchemaFactory;->sSaxFactory:Ljavax/xml/parsers/SAXParserFactory;
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_12

    monitor-exit v0

    return-object v1

    :goto_18
    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_12

    throw v1
.end method


# virtual methods
.method public createSchema(Ljava/io/File;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->toURL()Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/msv/BaseSchemaFactory;->createSchema(Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public createSchema(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v0, p2}, Lorg/xml/sax/InputSource;->setEncoding(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lorg/xml/sax/InputSource;->setPublicId(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    invoke-virtual {p0, v0, p4}, Lcom/ctc/wstx/msv/BaseSchemaFactory;->loadSchema(Lorg/xml/sax/InputSource;Ljava/lang/Object;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1

    return-object p1
.end method

.method public createSchema(Ljava/io/Reader;Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-direct {v0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0, p2}, Lorg/xml/sax/InputSource;->setPublicId(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    invoke-virtual {p0, v0, p3}, Lcom/ctc/wstx/msv/BaseSchemaFactory;->loadSchema(Lorg/xml/sax/InputSource;Ljava/lang/Object;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1

    return-object p1
.end method

.method public createSchema(Ljava/net/URL;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Lcom/ctc/wstx/util/URLUtil;->inputStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Lorg/xml/sax/InputSource;

    invoke-direct {v1, v0}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {p1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    invoke-virtual {p0, v1, p1}, Lcom/ctc/wstx/msv/BaseSchemaFactory;->loadSchema(Lorg/xml/sax/InputSource;Ljava/lang/Object;)Lorg/codehaus/stax2/validation/XMLValidationSchema;

    move-result-object p1
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_14} :catch_15

    return-object p1

    :catch_15
    move-exception p1

    new-instance v0, Lcom/ctc/wstx/exc/WstxIOException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/exc/WstxIOException;-><init>(Ljava/io/IOException;)V

    throw v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory;->mConfig:Lcom/ctc/wstx/api/ValidatorConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ValidatorConfig;->getProperty(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isPropertySupported(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory;->mConfig:Lcom/ctc/wstx/api/ValidatorConfig;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/api/ValidatorConfig;->isPropertySupported(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public abstract loadSchema(Lorg/xml/sax/InputSource;Ljava/lang/Object;)Lorg/codehaus/stax2/validation/XMLValidationSchema;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory;->mConfig:Lcom/ctc/wstx/api/ValidatorConfig;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/api/ValidatorConfig;->setProperty(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

###### Class com.ctc.wstx.msv.BaseSchemaFactory.MyGrammarController (com.ctc.wstx.msv.BaseSchemaFactory$MyGrammarController)
.class final Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;
.super Lcom/ctc/wstx/shaded/msv_core/reader/util/IgnoreController;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "MyGrammarController"
.end annotation


# instance fields
.field public mErrorMsg:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/util/IgnoreController;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;->mErrorMsg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 5

    iget-object p1, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;->mErrorMsg:Ljava/lang/String;

    if-nez p1, :cond_7

    iput-object p2, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;->mErrorMsg:Ljava/lang/String;

    return-void

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;->mErrorMsg:Ljava/lang/String;

    const-string v0, "; "

    invoke-static {p1, p3, v0, p2}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/msv/BaseSchemaFactory$MyGrammarController;->mErrorMsg:Ljava/lang/String;

    return-void
.end method
