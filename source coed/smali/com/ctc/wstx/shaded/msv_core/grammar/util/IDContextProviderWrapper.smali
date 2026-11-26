###### Class com.ctc.wstx.shaded.msv_core.grammar.util.IDContextProviderWrapper (com.ctc.wstx.shaded.msv_core.grammar.util.IDContextProviderWrapper)
.class public final Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;


# instance fields
.field private final core:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;->core:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;

    return-void
.end method

.method public static create(Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;)Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider2;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;)V

    return-object v0
.end method


# virtual methods
.method public getBaseUri()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;->core:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->getBaseUri()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isNotation(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;->core:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->isNotation(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public isUnparsedEntity(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;->core:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->isUnparsedEntity(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onID(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;->core:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/StringToken;->literal:Ljava/lang/String;

    invoke-interface {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;->onID(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;Ljava/lang/String;)V

    return-void
.end method

.method public resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/util/IDContextProviderWrapper;->core:Lcom/ctc/wstx/shaded/msv_core/grammar/IDContextProvider;

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/relaxng_datatype/ValidationContext;->resolveNamespacePrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
