###### Class com.google.protobuf.SourceContextKtKt (com.google.protobuf.SourceContextKtKt)
.class public final Lcom/google/protobuf/SourceContextKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializesourceContext(Lpc/l;)Lcom/google/protobuf/SourceContext;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/SourceContextKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/SourceContext;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/SourceContextKt$Dsl;->Companion:Lcom/google/protobuf/SourceContextKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/SourceContext;->newBuilder()Lcom/google/protobuf/SourceContext$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/SourceContextKt$Dsl$Companion;->_create(Lcom/google/protobuf/SourceContext$Builder;)Lcom/google/protobuf/SourceContextKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/SourceContextKt$Dsl;->_build()Lcom/google/protobuf/SourceContext;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/SourceContext;Lpc/l;)Lcom/google/protobuf/SourceContext;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/SourceContext;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/SourceContextKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/SourceContext;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/SourceContextKt$Dsl;->Companion:Lcom/google/protobuf/SourceContextKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/SourceContext$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/SourceContextKt$Dsl$Companion;->_create(Lcom/google/protobuf/SourceContext$Builder;)Lcom/google/protobuf/SourceContextKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/SourceContextKt$Dsl;->_build()Lcom/google/protobuf/SourceContext;

    move-result-object p0

    return-object p0
.end method
