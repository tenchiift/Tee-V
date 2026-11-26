###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl (com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;
.super Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;


# instance fields
.field protected final factory:Ljavax/xml/parsers/SAXParserFactory;

.field private resolver:Lorg/xml/sax/EntityResolver;

.field private usePanicMode:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->usePanicMode:Z

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object v1

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v1, v0}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    return-void
.end method

.method public constructor <init>(Ljavax/xml/parsers/SAXParserFactory;)V
    .registers 3

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->usePanicMode:Z

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    return-void
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;)Lorg/xml/sax/EntityResolver;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->resolver:Lorg/xml/sax/EntityResolver;

    return-object p0
.end method

.method public static createVerifier(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;
    .registers 3

    instance-of v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    if-eqz v0, :cond_11

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    check-cast p0, Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/util/ErrorHandlerImpl;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/util/ErrorHandlerImpl;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/xmlschema/XMLSchemaGrammar;Lorg/xml/sax/ErrorHandler;)V

    return-object v0

    :cond_11
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    invoke-direct {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V

    new-instance p0, Lcom/ctc/wstx/shaded/msv_core/verifier/util/ErrorHandlerImpl;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/util/ErrorHandlerImpl;-><init>()V

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/Verifier;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;Lorg/xml/sax/ErrorHandler;)V

    return-object v0
.end method


# virtual methods
.method public compileSchema(Lorg/xml/sax/InputSource;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$ThrowController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$ThrowController;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$1;)V

    invoke-virtual {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    move-result-object p1

    if-eqz p1, :cond_1a

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    iget-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->usePanicMode:Z

    invoke-direct {v0, p1, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;Ljavax/xml/parsers/SAXParserFactory;Z)V

    return-object v0

    :catch_16
    move-exception p1

    goto :goto_22

    :catch_18
    move-exception p1

    goto :goto_28

    :cond_1a
    new-instance p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;

    const-string v0, "unable to parse the schema"

    invoke-direct {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_22
    .catch Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$WrapperException; {:try_start_0 .. :try_end_22} :catch_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_22} :catch_16

    :goto_22
    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;

    invoke-direct {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;-><init>(Ljava/lang/Exception;)V

    throw v0

    :goto_28
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$WrapperException;->e:Lorg/xml/sax/SAXException;

    throw p1
.end method

.method public getEntityResolver()Lorg/xml/sax/EntityResolver;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->resolver:Lorg/xml/sax/EntityResolver;

    return-object v0
.end method

.method public isFeature(Ljava/lang/String;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    const-string v0, "http://www.sun.com/xmlns/msv/features/panicMode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->usePanicMode:Z

    return p1

    :cond_b
    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->isFeature(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public abstract parse(Lorg/xml/sax/InputSource;Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;)Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;
        }
    .end annotation
.end method

.method public setEntityResolver(Lorg/xml/sax/EntityResolver;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->resolver:Lorg/xml/sax/EntityResolver;

    return-void
.end method

.method public setFeature(Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXNotRecognizedException;,
            Lorg/xml/sax/SAXNotSupportedException;
        }
    .end annotation

    const-string v0, "http://www.sun.com/xmlns/msv/features/panicMode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iput-boolean p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->usePanicMode:Z

    return-void

    :cond_b
    invoke-super {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;->setFeature(Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl$1)
.class synthetic Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl.ThrowController (com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl$ThrowController)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$ThrowController;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReaderController;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ThrowController"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$ThrowController;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$ThrowController;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;)V

    return-void
.end method


# virtual methods
.method public error([Lorg/xml/sax/Locator;Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_18

    aget-object v1, p1, v0

    if-nez v1, :cond_b

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$WrapperException;

    new-instance v2, Lorg/xml/sax/SAXParseException;

    aget-object p1, p1, v0

    invoke-direct {v2, p2, p1, p3}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;Ljava/lang/Exception;)V

    invoke-direct {v1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$WrapperException;-><init>(Lorg/xml/sax/SAXException;)V

    throw v1

    :cond_18
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$WrapperException;

    new-instance v0, Lorg/xml/sax/SAXException;

    invoke-direct {v0, p2, p3}, Lorg/xml/sax/SAXException;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    invoke-direct {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$WrapperException;-><init>(Lorg/xml/sax/SAXException;)V

    throw p1
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$ThrowController;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->access$100(Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;)Lorg/xml/sax/EntityResolver;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$ThrowController;->this$0:Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->access$100(Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;)Lorg/xml/sax/EntityResolver;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lorg/xml/sax/EntityResolver;->resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    return-object p1
.end method

.method public warning([Lorg/xml/sax/Locator;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl.WrapperException (com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryImpl$WrapperException)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$WrapperException;
.super Ljava/lang/RuntimeException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WrapperException"
.end annotation


# instance fields
.field public final e:Lorg/xml/sax/SAXException;


# direct methods
.method public constructor <init>(Lorg/xml/sax/SAXException;)V
    .registers 3

    invoke-virtual {p1}, Lorg/xml/sax/SAXException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl$WrapperException;->e:Lorg/xml/sax/SAXException;

    return-void
.end method
