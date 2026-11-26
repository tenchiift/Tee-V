###### Class com.ctc.wstx.msv.RelaxNGSchema (com.ctc.wstx.msv.RelaxNGSchema)
.class public Lcom/ctc/wstx/msv/RelaxNGSchema;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/validation/XMLValidationSchema;


# instance fields
.field protected final mGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/msv/RelaxNGSchema;->mGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    return-void
.end method


# virtual methods
.method public createValidator(Lorg/codehaus/stax2/validation/ValidationContext;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;

    iget-object v1, p0, Lcom/ctc/wstx/msv/RelaxNGSchema;->mGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/REDocumentDeclaration;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;)V

    new-instance v1, Lcom/ctc/wstx/msv/GenericMsvValidator;

    invoke-direct {v1, p0, p1, v0}, Lcom/ctc/wstx/msv/GenericMsvValidator;-><init>(Lorg/codehaus/stax2/validation/XMLValidationSchema;Lorg/codehaus/stax2/validation/ValidationContext;Lcom/ctc/wstx/shaded/msv_core/verifier/DocumentDeclaration;)V

    return-object v1
.end method

.method public getSchemaType()Ljava/lang/String;
    .registers 2

    const-string v0, "http://relaxng.org/ns/structure/0.9"

    return-object v0
.end method
