###### Class com.google.protobuf.ApiKtKt (com.google.protobuf.ApiKtKt)
.class public final Lcom/google/protobuf/ApiKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializeapi(Lpc/l;)Lcom/google/protobuf/Api;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/ApiKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Api;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/ApiKt$Dsl;->Companion:Lcom/google/protobuf/ApiKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/Api;->newBuilder()Lcom/google/protobuf/Api$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/ApiKt$Dsl$Companion;->_create(Lcom/google/protobuf/Api$Builder;)Lcom/google/protobuf/ApiKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/ApiKt$Dsl;->_build()Lcom/google/protobuf/Api;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/Api;Lpc/l;)Lcom/google/protobuf/Api;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/Api;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/ApiKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Api;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/ApiKt$Dsl;->Companion:Lcom/google/protobuf/ApiKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/Api$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/ApiKt$Dsl$Companion;->_create(Lcom/google/protobuf/Api$Builder;)Lcom/google/protobuf/ApiKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/ApiKt$Dsl;->_build()Lcom/google/protobuf/Api;

    move-result-object p0

    return-object p0
.end method

.method public static final getSourceContextOrNull(Lcom/google/protobuf/ApiOrBuilder;)Lcom/google/protobuf/SourceContext;
    .registers 2

    invoke-interface {p0}, Lcom/google/protobuf/ApiOrBuilder;->hasSourceContext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {p0}, Lcom/google/protobuf/ApiOrBuilder;->getSourceContext()Lcom/google/protobuf/SourceContext;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method
