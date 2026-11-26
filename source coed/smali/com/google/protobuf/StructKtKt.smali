###### Class com.google.protobuf.StructKtKt (com.google.protobuf.StructKtKt)
.class public final Lcom/google/protobuf/StructKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializestruct(Lpc/l;)Lcom/google/protobuf/Struct;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/StructKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Struct;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/StructKt$Dsl;->Companion:Lcom/google/protobuf/StructKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/Struct;->newBuilder()Lcom/google/protobuf/Struct$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/StructKt$Dsl$Companion;->_create(Lcom/google/protobuf/Struct$Builder;)Lcom/google/protobuf/StructKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/StructKt$Dsl;->_build()Lcom/google/protobuf/Struct;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/Struct;Lpc/l;)Lcom/google/protobuf/Struct;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/Struct;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/StructKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Struct;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/StructKt$Dsl;->Companion:Lcom/google/protobuf/StructKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/Struct$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/StructKt$Dsl$Companion;->_create(Lcom/google/protobuf/Struct$Builder;)Lcom/google/protobuf/StructKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/StructKt$Dsl;->_build()Lcom/google/protobuf/Struct;

    move-result-object p0

    return-object p0
.end method
