###### Class com.google.protobuf.FieldKtKt (com.google.protobuf.FieldKtKt)
.class public final Lcom/google/protobuf/FieldKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializefield(Lpc/l;)Lcom/google/protobuf/Field;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/FieldKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Field;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/FieldKt$Dsl;->Companion:Lcom/google/protobuf/FieldKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/Field;->newBuilder()Lcom/google/protobuf/Field$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/FieldKt$Dsl$Companion;->_create(Lcom/google/protobuf/Field$Builder;)Lcom/google/protobuf/FieldKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/FieldKt$Dsl;->_build()Lcom/google/protobuf/Field;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/Field;Lpc/l;)Lcom/google/protobuf/Field;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/Field;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/FieldKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Field;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/FieldKt$Dsl;->Companion:Lcom/google/protobuf/FieldKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/Field$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/FieldKt$Dsl$Companion;->_create(Lcom/google/protobuf/Field$Builder;)Lcom/google/protobuf/FieldKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/FieldKt$Dsl;->_build()Lcom/google/protobuf/Field;

    move-result-object p0

    return-object p0
.end method
