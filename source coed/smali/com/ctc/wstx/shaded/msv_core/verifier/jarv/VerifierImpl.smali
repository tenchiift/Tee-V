###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.VerifierImpl (com.ctc.wstx.shaded.msv_core.verifier.jarv.VerifierImpl)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/VerifierImpl;
.super Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;


# instance fields
.field private final verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;Lorg/xml/sax/XMLReader;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierConfigurationException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/VerifierImpl;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->reader:Lorg/xml/sax/XMLReader;

    return-void
.end method


# virtual methods
.method public getVerifierHandler()Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierHandler;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/VerifierImpl;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    return-object v0
.end method

.method public prepareXMLReader()V
    .registers 1

    return-void
.end method

.method public setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/impl/VerifierImpl;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/VerifierImpl;->verifier:Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/IVerifier;->setErrorHandler(Lorg/xml/sax/ErrorHandler;)V

    return-void
.end method
