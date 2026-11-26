###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.ElementToken (com.ctc.wstx.shaded.msv_core.verifier.regexp.ElementToken)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;
.super Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;


# instance fields
.field final acceptedPatterns:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# direct methods
.method public constructor <init>([Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/Token;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;->acceptedPatterns:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    return-void
.end method


# virtual methods
.method public match(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;->acceptedPatterns:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    array-length v3, v2

    if-ge v1, v3, :cond_10

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_d

    const/4 p1, 0x1

    return p1

    :cond_d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_10
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    const-string v0, "ElementToken"

    const/4 v1, 0x0

    :goto_3
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;->acceptedPatterns:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    array-length v2, v2

    if-ge v1, v2, :cond_24

    const-string v2, "/"

    invoke-static {v0, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/ElementToken;->acceptedPatterns:[Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_24
    return-object v0
.end method
