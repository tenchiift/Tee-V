###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.StringRecoveryToken (com.ctc.wstx.shaded.msv_core.verifier.regexp.StringRecoveryToken)
.class Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;


# instance fields
.field final failedExps:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V
    .registers 3

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;Ljava/util/Set;)V

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;Ljava/util/Set;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;",
            "Ljava/util/Set<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;->failedExps:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public createChildStringToken(Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;
    .registers 7

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->resCalc:Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->context:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;

    invoke-direct {v1, v2, p1, v3, p2}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ResidualCalculator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;Lcom/ctc/wstx/shaded/msv_core/util/DatatypeRef;)V

    invoke-direct {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;-><init>(Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V

    return-object v0
.end method

.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)Z
    .registers 4

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->match(Lcom/ctc/wstx/shaded/msv_core/grammar/DataExp;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;->failedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v1
.end method

.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->match(Lcom/ctc/wstx/shaded/msv_core/grammar/ListExp;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Z
    .registers 4

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->match(Lcom/ctc/wstx/shaded/msv_core/grammar/ValueExp;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringRecoveryToken;->failedExps:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return v1
.end method
