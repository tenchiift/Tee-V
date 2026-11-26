###### Class com.google.protobuf.f0 (com.google.protobuf.f0)
.class public final Lcom/google/protobuf/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/protobuf/r0;


# instance fields
.field public final a:Lcom/google/protobuf/MessageLite;

.field public final b:Lcom/google/protobuf/v0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/v0<",
            "**>;"
        }
    .end annotation
.end field

.field public final c:Z

.field public final d:Lcom/google/protobuf/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/j<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/MessageLite;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/protobuf/v0<",
            "**>;",
            "Lcom/google/protobuf/j<",
            "*>;",
            "Lcom/google/protobuf/MessageLite;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/protobuf/f0;->b:Lcom/google/protobuf/v0;

    invoke-virtual {p2, p3}, Lcom/google/protobuf/j;->e(Lcom/google/protobuf/MessageLite;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/protobuf/f0;->c:Z

    iput-object p2, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    iput-object p3, p0, Lcom/google/protobuf/f0;->a:Lcom/google/protobuf/MessageLite;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)V"
        }
    .end annotation

    sget-object v0, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    iget-object v0, p0, Lcom/google/protobuf/f0;->b:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    invoke-virtual {v0, p2}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/google/protobuf/v0;->k(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/google/protobuf/v0;->o(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/google/protobuf/f0;->c:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    invoke-virtual {v0, p2}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p2

    iget-object v1, p2, Lcom/google/protobuf/FieldSet;->a:Lcom/google/protobuf/t0;

    invoke-virtual {v1}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2c

    invoke-virtual {v0, p1}, Lcom/google/protobuf/j;->d(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/google/protobuf/FieldSet;->n(Lcom/google/protobuf/FieldSet;)V

    :cond_2c
    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/f0;->b:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->j(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/j;->f(Ljava/lang/Object;)V

    return-void
.end method

.method public final c(Ljava/lang/Object;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/protobuf/FieldSet;->j()Z

    move-result p1

    return p1
.end method

.method public final d(Lcom/google/protobuf/MessageLite;Lcom/google/protobuf/Writer;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/protobuf/FieldSet;->l()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_64

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/protobuf/FieldSet$FieldDescriptorLite;

    invoke-interface {v2}, Lcom/google/protobuf/FieldSet$FieldDescriptorLite;->getLiteJavaType()Lcom/google/protobuf/WireFormat$JavaType;

    move-result-object v3

    sget-object v4, Lcom/google/protobuf/WireFormat$JavaType;->MESSAGE:Lcom/google/protobuf/WireFormat$JavaType;

    if-ne v3, v4, :cond_5c

    invoke-interface {v2}, Lcom/google/protobuf/FieldSet$FieldDescriptorLite;->isRepeated()Z

    move-result v3

    if-nez v3, :cond_5c

    invoke-interface {v2}, Lcom/google/protobuf/FieldSet$FieldDescriptorLite;->isPacked()Z

    move-result v3

    if-nez v3, :cond_5c

    instance-of v3, v1, Lcom/google/protobuf/LazyField$a;

    if-eqz v3, :cond_4d

    invoke-interface {v2}, Lcom/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v2

    check-cast v1, Lcom/google/protobuf/LazyField$a;

    iget-object v1, v1, Lcom/google/protobuf/LazyField$a;->a:Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/protobuf/LazyField;

    invoke-virtual {v1}, Lcom/google/protobuf/LazyFieldLite;->toByteString()Lcom/google/protobuf/ByteString;

    move-result-object v1

    move-object v3, p2

    check-cast v3, Lcom/google/protobuf/g;

    invoke-virtual {v3, v2, v1}, Lcom/google/protobuf/g;->h(ILjava/lang/Object;)V

    goto :goto_a

    :cond_4d
    invoke-interface {v2}, Lcom/google/protobuf/FieldSet$FieldDescriptorLite;->getNumber()I

    move-result v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v3, p2

    check-cast v3, Lcom/google/protobuf/g;

    invoke-virtual {v3, v2, v1}, Lcom/google/protobuf/g;->h(ILjava/lang/Object;)V

    goto :goto_a

    :cond_5c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Found invalid MessageSet item."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_64
    iget-object v0, p0, Lcom/google/protobuf/f0;->b:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object p1

    invoke-virtual {v0, p1, p2}, Lcom/google/protobuf/v0;->q(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V

    return-void
.end method

.method public final e(Lcom/google/protobuf/AbstractMessageLite;)I
    .registers 4

    iget-object v0, p0, Lcom/google/protobuf/f0;->b:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/protobuf/v0;->i(Ljava/lang/Object;)I

    move-result v0

    iget-boolean v1, p0, Lcom/google/protobuf/f0;->c:Z

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    invoke-virtual {v1, p1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/protobuf/FieldSet;->g()I

    move-result p1

    add-int/2addr p1, v0

    return p1

    :cond_1a
    return v0
.end method

.method public final f(Ljava/lang/Object;Lcom/google/protobuf/f;Lcom/google/protobuf/ExtensionRegistryLite;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v6, p0, Lcom/google/protobuf/f0;->b:Lcom/google/protobuf/v0;

    invoke-virtual {v6, p1}, Lcom/google/protobuf/v0;->f(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v7

    iget-object v4, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    invoke-virtual {v4, p1}, Lcom/google/protobuf/j;->d(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object v5

    :goto_c
    :try_start_c
    invoke-virtual {p2}, Lcom/google/protobuf/f;->a()I

    move-result v0
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_29

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_19

    invoke-virtual {v6, p1, v7}, Lcom/google/protobuf/v0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_19
    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    :try_start_1c
    invoke-virtual/range {v1 .. v7}, Lcom/google/protobuf/f0;->j(Lcom/google/protobuf/f;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/j;Lcom/google/protobuf/FieldSet;Lcom/google/protobuf/v0;Ljava/lang/Object;)Z

    move-result p2
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_29

    if-eqz p2, :cond_25

    move-object p2, v2

    move-object p3, v3

    goto :goto_c

    :cond_25
    invoke-virtual {v6, p1, v7}, Lcom/google/protobuf/v0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :catchall_29
    move-exception v0

    move-object p2, v0

    invoke-virtual {v6, p1, v7}, Lcom/google/protobuf/v0;->n(Ljava/lang/Object;Ljava/lang/Object;)V

    throw p2
.end method

.method public final g(Ljava/lang/Object;[BIILcom/google/protobuf/c$b;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;[BII",
            "Lcom/google/protobuf/c$b;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move/from16 v4, p4

    move-object/from16 v6, p5

    move-object/from16 v1, p1

    check-cast v1, Lcom/google/protobuf/GeneratedMessageLite;

    iget-object v3, v1, Lcom/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/google/protobuf/UnknownFieldSetLite;

    invoke-static {}, Lcom/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v5

    if-ne v3, v5, :cond_1a

    invoke-static {}, Lcom/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v3

    iput-object v3, v1, Lcom/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/google/protobuf/UnknownFieldSetLite;

    :cond_1a
    move-object v5, v3

    move-object/from16 v1, p1

    check-cast v1, Lcom/google/protobuf/GeneratedMessageLite$ExtendableMessage;

    invoke-virtual {v1}, Lcom/google/protobuf/GeneratedMessageLite$ExtendableMessage;->ensureExtensionsAreMutable()Lcom/google/protobuf/FieldSet;

    move-result-object v7

    move/from16 v1, p3

    const/4 v3, 0x0

    :goto_26
    if-ge v1, v4, :cond_d8

    move-object v9, v3

    invoke-static {v2, v1, v6}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v1, v6, Lcom/google/protobuf/c$b;->a:I

    iget-object v10, v6, Lcom/google/protobuf/c$b;->d:Lcom/google/protobuf/ExtensionRegistryLite;

    sget v11, Lcom/google/protobuf/WireFormat;->MESSAGE_SET_ITEM_TAG:I

    iget-object v12, v0, Lcom/google/protobuf/f0;->a:Lcom/google/protobuf/MessageLite;

    iget-object v13, v0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    const/4 v14, 0x2

    if-eq v1, v11, :cond_6f

    invoke-static {v1}, Lcom/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v11

    if-ne v11, v14, :cond_6a

    invoke-static {v1}, Lcom/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v9

    invoke-virtual {v13, v10, v12, v9}, Lcom/google/protobuf/j;->b(Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/MessageLite;I)Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v9

    if-eqz v9, :cond_65

    sget-object v1, Lcom/google/protobuf/m0;->c:Lcom/google/protobuf/m0;

    invoke-virtual {v9}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Lcom/google/protobuf/MessageLite;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v1, v10}, Lcom/google/protobuf/m0;->a(Ljava/lang/Class;)Lcom/google/protobuf/r0;

    move-result-object v1

    invoke-static {v1, v2, v3, v4, v6}, Lcom/google/protobuf/c;->e(Lcom/google/protobuf/r0;[BIILcom/google/protobuf/c$b;)I

    move-result v1

    iget-object v3, v9, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    iget-object v10, v6, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-virtual {v7, v3, v10}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    :goto_63
    move-object v3, v9

    goto :goto_26

    :cond_65
    invoke-static/range {v1 .. v6}, Lcom/google/protobuf/c;->p(I[BIILcom/google/protobuf/UnknownFieldSetLite;Lcom/google/protobuf/c$b;)I

    move-result v1

    goto :goto_63

    :cond_6a
    invoke-static {v1, v2, v3, v4, v6}, Lcom/google/protobuf/c;->w(I[BIILcom/google/protobuf/c$b;)I

    move-result v1

    goto :goto_63

    :cond_6f
    const/4 v1, 0x0

    const/4 v11, 0x0

    :goto_71
    if-ge v3, v4, :cond_ca

    invoke-static {v2, v3, v6}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v15, v6, Lcom/google/protobuf/c$b;->a:I

    invoke-static {v15}, Lcom/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v8

    invoke-static {v15}, Lcom/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v8, v14, :cond_b3

    const/4 v14, 0x3

    if-eq v8, v14, :cond_87

    goto :goto_c0

    :cond_87
    if-eqz v9, :cond_a6

    sget-object v0, Lcom/google/protobuf/m0;->c:Lcom/google/protobuf/m0;

    invoke-virtual {v9}, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->getMessageDefaultInstance()Lcom/google/protobuf/MessageLite;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/google/protobuf/m0;->a(Ljava/lang/Class;)Lcom/google/protobuf/r0;

    move-result-object v0

    invoke-static {v0, v2, v3, v4, v6}, Lcom/google/protobuf/c;->e(Lcom/google/protobuf/r0;[BIILcom/google/protobuf/c$b;)I

    move-result v3

    iget-object v0, v9, Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;->descriptor:Lcom/google/protobuf/GeneratedMessageLite$b;

    iget-object v8, v6, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    invoke-virtual {v7, v0, v8}, Lcom/google/protobuf/FieldSet;->p(Lcom/google/protobuf/FieldSet$FieldDescriptorLite;Ljava/lang/Object;)V

    :goto_a2
    const/4 v14, 0x2

    move-object/from16 v0, p0

    goto :goto_71

    :cond_a6
    const/4 v8, 0x2

    if-ne v0, v8, :cond_c0

    invoke-static {v2, v3, v6}, Lcom/google/protobuf/c;->a([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget-object v0, v6, Lcom/google/protobuf/c$b;->c:Ljava/lang/Object;

    move-object v11, v0

    check-cast v11, Lcom/google/protobuf/ByteString;

    goto :goto_a2

    :cond_b3
    if-nez v0, :cond_c0

    invoke-static {v2, v3, v6}, Lcom/google/protobuf/c;->r([BILcom/google/protobuf/c$b;)I

    move-result v3

    iget v1, v6, Lcom/google/protobuf/c$b;->a:I

    invoke-virtual {v13, v10, v12, v1}, Lcom/google/protobuf/j;->b(Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/MessageLite;I)Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v9

    goto :goto_a2

    :cond_c0
    :goto_c0
    sget v0, Lcom/google/protobuf/WireFormat;->MESSAGE_SET_ITEM_END_TAG:I

    if-ne v15, v0, :cond_c5

    goto :goto_ca

    :cond_c5
    invoke-static {v15, v2, v3, v4, v6}, Lcom/google/protobuf/c;->w(I[BIILcom/google/protobuf/c$b;)I

    move-result v3

    goto :goto_a2

    :cond_ca
    :goto_ca
    if-eqz v11, :cond_d4

    const/4 v8, 0x2

    invoke-static {v1, v8}, Lcom/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {v5, v0, v11}, Lcom/google/protobuf/UnknownFieldSetLite;->storeField(ILjava/lang/Object;)V

    :cond_d4
    move-object/from16 v0, p0

    move v1, v3

    goto :goto_63

    :cond_d8
    if-ne v1, v4, :cond_db

    return-void

    :cond_db
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public final h(Lcom/google/protobuf/GeneratedMessageLite;)I
    .registers 4

    iget-object v0, p0, Lcom/google/protobuf/f0;->b:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/protobuf/UnknownFieldSetLite;->hashCode()I

    move-result v0

    iget-boolean v1, p0, Lcom/google/protobuf/f0;->c:Z

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    invoke-virtual {v1, p1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    mul-int/lit8 v0, v0, 0x35

    iget-object p1, p1, Lcom/google/protobuf/FieldSet;->a:Lcom/google/protobuf/t0;

    invoke-virtual {p1}, Lcom/google/protobuf/u0;->hashCode()I

    move-result p1

    add-int/2addr p1, v0

    return p1

    :cond_1e
    return v0
.end method

.method public final i(Lcom/google/protobuf/GeneratedMessageLite;Lcom/google/protobuf/GeneratedMessageLite;)Z
    .registers 5

    iget-object v0, p0, Lcom/google/protobuf/f0;->b:Lcom/google/protobuf/v0;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v1

    invoke-virtual {v0, p2}, Lcom/google/protobuf/v0;->g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/google/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    const/4 p1, 0x0

    return p1

    :cond_12
    iget-boolean v0, p0, Lcom/google/protobuf/f0;->c:Z

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/google/protobuf/f0;->d:Lcom/google/protobuf/j;

    invoke-virtual {v0, p1}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p1

    invoke-virtual {v0, p2}, Lcom/google/protobuf/j;->c(Ljava/lang/Object;)Lcom/google/protobuf/FieldSet;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/google/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_25
    const/4 p1, 0x1

    return p1
.end method

.method public final j(Lcom/google/protobuf/f;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/j;Lcom/google/protobuf/FieldSet;Lcom/google/protobuf/v0;Ljava/lang/Object;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p1, Lcom/google/protobuf/f;->b:I

    sget v1, Lcom/google/protobuf/WireFormat;->MESSAGE_SET_ITEM_TAG:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/google/protobuf/f0;->a:Lcom/google/protobuf/MessageLite;

    if-eq v0, v1, :cond_29

    invoke-static {v0}, Lcom/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    const/4 v5, 0x2

    if-ne v1, v5, :cond_24

    invoke-static {v0}, Lcom/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    invoke-virtual {p3, p2, v4, v0}, Lcom/google/protobuf/j;->b(Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/MessageLite;I)Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {p3, p1, v0, p2, p4}, Lcom/google/protobuf/j;->h(Lcom/google/protobuf/p0;Ljava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/FieldSet;)V

    return v3

    :cond_1f
    invoke-virtual {p5, p6, p1, v2}, Lcom/google/protobuf/v0;->l(Ljava/lang/Object;Lcom/google/protobuf/p0;I)Z

    move-result p1

    return p1

    :cond_24
    invoke-virtual {p1}, Lcom/google/protobuf/f;->y()Z

    move-result p1

    return p1

    :cond_29
    const/4 v0, 0x0

    move-object v1, v0

    const/4 v5, 0x0

    :cond_2c
    :goto_2c
    invoke-virtual {p1}, Lcom/google/protobuf/f;->a()I

    move-result v6

    const v7, 0x7fffffff

    if-ne v6, v7, :cond_36

    goto :goto_5f

    :cond_36
    iget v6, p1, Lcom/google/protobuf/f;->b:I

    sget v7, Lcom/google/protobuf/WireFormat;->MESSAGE_SET_TYPE_ID_TAG:I

    if-ne v6, v7, :cond_4a

    invoke-virtual {p1, v2}, Lcom/google/protobuf/f;->x(I)V

    iget-object v0, p1, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v5

    invoke-virtual {p3, p2, v4, v5}, Lcom/google/protobuf/j;->b(Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/MessageLite;I)Lcom/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    move-result-object v0

    goto :goto_2c

    :cond_4a
    sget v7, Lcom/google/protobuf/WireFormat;->MESSAGE_SET_MESSAGE_TAG:I

    if-ne v6, v7, :cond_59

    if-eqz v0, :cond_54

    invoke-virtual {p3, p1, v0, p2, p4}, Lcom/google/protobuf/j;->h(Lcom/google/protobuf/p0;Ljava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/FieldSet;)V

    goto :goto_2c

    :cond_54
    invoke-virtual {p1}, Lcom/google/protobuf/f;->e()Lcom/google/protobuf/ByteString;

    move-result-object v1

    goto :goto_2c

    :cond_59
    invoke-virtual {p1}, Lcom/google/protobuf/f;->y()Z

    move-result v6

    if-nez v6, :cond_2c

    :goto_5f
    iget p1, p1, Lcom/google/protobuf/f;->b:I

    sget v2, Lcom/google/protobuf/WireFormat;->MESSAGE_SET_ITEM_END_TAG:I

    if-ne p1, v2, :cond_71

    if-eqz v1, :cond_70

    if-eqz v0, :cond_6d

    invoke-virtual {p3, v1, v0, p2, p4}, Lcom/google/protobuf/j;->i(Lcom/google/protobuf/ByteString;Ljava/lang/Object;Lcom/google/protobuf/ExtensionRegistryLite;Lcom/google/protobuf/FieldSet;)V

    return v3

    :cond_6d
    invoke-virtual {p5, p6, v5, v1}, Lcom/google/protobuf/v0;->d(Ljava/lang/Object;ILcom/google/protobuf/ByteString;)V

    :cond_70
    return v3

    :cond_71
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1
.end method

.method public final newInstance()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/protobuf/f0;->a:Lcom/google/protobuf/MessageLite;

    instance-of v1, v0, Lcom/google/protobuf/GeneratedMessageLite;

    if-eqz v1, :cond_d

    check-cast v0, Lcom/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    return-object v0

    :cond_d
    invoke-interface {v0}, Lcom/google/protobuf/MessageLite;->newBuilderForType()Lcom/google/protobuf/MessageLite$Builder;

    move-result-object v0

    invoke-interface {v0}, Lcom/google/protobuf/MessageLite$Builder;->buildPartial()Lcom/google/protobuf/MessageLite;

    move-result-object v0

    return-object v0
.end method
