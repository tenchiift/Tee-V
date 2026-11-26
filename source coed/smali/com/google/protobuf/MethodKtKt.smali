###### Class com.google.protobuf.MethodKtKt (com.google.protobuf.MethodKtKt)
.class public final Lcom/google/protobuf/MethodKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializemethod(Lpc/l;)Lcom/google/protobuf/Method;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/MethodKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Method;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/MethodKt$Dsl;->Companion:Lcom/google/protobuf/MethodKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/Method;->newBuilder()Lcom/google/protobuf/Method$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/MethodKt$Dsl$Companion;->_create(Lcom/google/protobuf/Method$Builder;)Lcom/google/protobuf/MethodKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/MethodKt$Dsl;->_build()Lcom/google/protobuf/Method;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/Method;Lpc/l;)Lcom/google/protobuf/Method;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/Method;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/MethodKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Method;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/MethodKt$Dsl;->Companion:Lcom/google/protobuf/MethodKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/Method$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/MethodKt$Dsl$Companion;->_create(Lcom/google/protobuf/Method$Builder;)Lcom/google/protobuf/MethodKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/MethodKt$Dsl;->_build()Lcom/google/protobuf/Method;

    move-result-object p0

    return-object p0
.end method
