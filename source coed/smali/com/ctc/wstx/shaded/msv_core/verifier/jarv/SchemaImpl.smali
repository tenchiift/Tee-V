###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.SchemaImpl (com.ctc.wstx.shaded.msv_core.verifier.jarv.SchemaImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Schema;


# instance fields
.field protected final factory:Ljavax/xml/parsers/SAXParserFactory;

.field protected final grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

.field private usePanicMode:Z


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    invoke-static {}, Ljavax/xml/parsers/SAXParserFactory;->newInstance()Ljavax/xml/parsers/SAXParserFactory;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljavax/xml/parsers/SAXParserFactory;->setNamespaceAware(Z)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->usePanicMode:Z

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;Ljavax/xml/parsers/SAXParserFactory;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    iput-boolean p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->usePanicMode:Z

    return-void
.end method

.method private declared-synchronized createXMLReader()Lorg/xml/sax/XMLReader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->factory:Ljavax/xml/parsers/SAXParserFactory;

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParserFactory;->newSAXParser()Ljavax/xml/parsers/SAXParser;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/parsers/SAXParser;->getXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v0
    :try_end_b
    .catch Lorg/xml/sax/SAXException; {:try_start_1 .. :try_end_b} :catch_11
    .catch Ljavax/xml/parsers/ParserConfigurationException; {:try_start_1 .. :try_end_b} :catch_f
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-object v0

    :catchall_d
    move-exception v0

    goto :goto_1f

    :catch_f
    move-exception v0

    goto :goto_13

    :catch_11
    move-exception v0

    goto :goto_19

    :goto_13
    :try_start_13
    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;-><init>(Ljava/lang/Exception;)V

    throw v1

    :goto_19
    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;

    invoke-direct {v1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;-><init>(Ljava/lang/Exception;)V

    throw v1

    :goto_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_d

    throw v0
.end method


# virtual methods
.method public newVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/Verifier;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryImpl;->createVerifier(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    move-result-object v0

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->usePanicMode:Z

    invoke-interface {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->setPanicMode(Z)V

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/VerifierImpl;

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/SchemaImpl;->createXMLReader()Lorg/xml/sax/XMLReader;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/VerifierImpl;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;Lorg/xml/sax/XMLReader;)V

    return-object v1
.end method
