###### Class com.google.protobuf.MixinKtKt (com.google.protobuf.MixinKtKt)
.class public final Lcom/google/protobuf/MixinKtKt;
.super Ljava/lang/Object;


# direct methods
.method public static final -initializemixin(Lpc/l;)Lcom/google/protobuf/Mixin;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/MixinKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Mixin;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/MixinKt$Dsl;->Companion:Lcom/google/protobuf/MixinKt$Dsl$Companion;

    invoke-static {}, Lcom/google/protobuf/Mixin;->newBuilder()Lcom/google/protobuf/Mixin$Builder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/MixinKt$Dsl$Companion;->_create(Lcom/google/protobuf/Mixin$Builder;)Lcom/google/protobuf/MixinKt$Dsl;

    move-result-object v0

    invoke-interface {p0, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Lcom/google/protobuf/MixinKt$Dsl;->_build()Lcom/google/protobuf/Mixin;

    move-result-object p0

    return-object p0
.end method

.method public static final copy(Lcom/google/protobuf/Mixin;Lpc/l;)Lcom/google/protobuf/Mixin;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/Mixin;",
            "Lpc/l<",
            "-",
            "Lcom/google/protobuf/MixinKt$Dsl;",
            "Lcc/r;",
            ">;)",
            "Lcom/google/protobuf/Mixin;"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/MixinKt$Dsl;->Companion:Lcom/google/protobuf/MixinKt$Dsl$Companion;

    invoke-virtual {p0}, Lcom/google/protobuf/GeneratedMessageLite;->toBuilder()Lcom/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object p0

    check-cast p0, Lcom/google/protobuf/Mixin$Builder;

    invoke-virtual {v0, p0}, Lcom/google/protobuf/MixinKt$Dsl$Companion;->_create(Lcom/google/protobuf/Mixin$Builder;)Lcom/google/protobuf/MixinKt$Dsl;

    move-result-object p0

    invoke-interface {p1, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/google/protobuf/MixinKt$Dsl;->_build()Lcom/google/protobuf/Mixin;

    move-result-object p0

    return-object p0
.end method
