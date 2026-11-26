###### Class com.google.protobuf.FieldMaskKtKt (com.google.protobuf.FieldMaskKtKt)
.class public final Lcom/google/protobuf/FieldMaskKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializefieldMask(Lpc/l;)Lcom/google/protobuf/FieldMask;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/FieldMaskKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/FieldMask;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/FieldMaskKt$Dsl;->Companion:Lcom/google/protobuf/FieldMaskKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/FieldMask;->newBuilder()Lcom/google/protobuf/FieldMask$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/FieldMaskKt$Dsl$Companion;->_create(Lcom/google/protobuf/FieldMask$Builder;)Lcom/google/protobuf/FieldMaskKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/FieldMaskKt$Dsl;->_build()Lcom/google/protobuf/FieldMask;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/FieldMask;Lpc/l;)Lcom/google/protobuf/FieldMask;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/FieldMask;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/FieldMaskKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/FieldMask;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/FieldMaskKt$Dsl;->Companion:Lcom/google/protobuf/FieldMaskKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/FieldMask$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/FieldMaskKt$Dsl$Companion;->_create(Lcom/google/protobuf/FieldMask$Builder;)Lcom/google/protobuf/FieldMaskKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/FieldMaskKt$Dsl;->_build()Lcom/google/protobuf/FieldMask;

    move-result-object p0

    return-object p0
.end method
