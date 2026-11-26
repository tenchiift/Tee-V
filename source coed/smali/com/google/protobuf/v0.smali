###### Class com.google.protobuf.v0 (com.google.protobuf.v0)
.class public abstract Lcom/google/protobuf/v0;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(IILjava/lang/Object;)V
.end method

.method public abstract b(Ljava/lang/Object;JI)V
.end method

.method public abstract c(ILjava/lang/Object;Ljava/lang/Object;)V
.end method

.method public abstract d(Ljava/lang/Object;ILcom/google/protobuf/ByteString;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;I",
            "Lcom/google/protobuf/ByteString;",
            ")V"
        }
    .end annotation
.end method

.method public abstract e(Ljava/lang/Object;JI)V
.end method

.method public abstract f(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;
.end method

.method public abstract g(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;
.end method

.method public abstract h(Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation
.end method

.method public abstract i(Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)I"
        }
    .end annotation
.end method

.method public abstract j(Ljava/lang/Object;)V
.end method

.method public abstract k(Ljava/lang/Object;Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;
.end method

.method public final l(Ljava/lang/Object;Lcom/google/protobuf/p0;I)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TB;",
            "Lcom/google/protobuf/p0;",
            "I)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    check-cast p2, Lcom/google/protobuf/f;

    iget v0, p2, Lcom/google/protobuf/f;->b:I

    invoke-static {v0}, Lcom/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    invoke-static {v0}, Lcom/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_78

    if-eq v0, v3, :cond_6b

    const/4 v4, 0x2

    if-eq v0, v4, :cond_63

    const/4 v4, 0x3

    const/4 v5, 0x4

    if-eq v0, v4, :cond_31

    if-eq v0, v5, :cond_30

    const/4 p3, 0x5

    if-ne v0, p3, :cond_2b

    invoke-virtual {p2, p3}, Lcom/google/protobuf/f;->x(I)V

    iget-object p2, p2, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->readFixed32()I

    move-result p2

    invoke-virtual {p0, v1, p2, p1}, Lcom/google/protobuf/v0;->a(IILjava/lang/Object;)V

    return v3

    :cond_2b
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p1

    throw p1

    :cond_30
    return v2

    :cond_31
    invoke-virtual {p0}, Lcom/google/protobuf/v0;->m()Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object v0

    invoke-static {v1, v5}, Lcom/google/protobuf/WireFormat;->makeTag(II)I

    move-result v2

    add-int/2addr p3, v3

    const/16 v4, 0x64

    if-ge p3, v4, :cond_5e

    :cond_3e
    invoke-virtual {p2}, Lcom/google/protobuf/f;->a()I

    move-result v4

    const v5, 0x7fffffff

    if-eq v4, v5, :cond_4d

    invoke-virtual {p0, v0, p2, p3}, Lcom/google/protobuf/v0;->l(Ljava/lang/Object;Lcom/google/protobuf/p0;I)Z

    move-result v4

    if-nez v4, :cond_3e

    :cond_4d
    iget p2, p2, Lcom/google/protobuf/f;->b:I

    if-ne v2, p2, :cond_59

    invoke-virtual {p0, v0}, Lcom/google/protobuf/v0;->p(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;

    move-result-object p2

    invoke-virtual {p0, v1, p1, p2}, Lcom/google/protobuf/v0;->c(ILjava/lang/Object;Ljava/lang/Object;)V

    return v3

    :cond_59
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_5e
    invoke-static {}, Lcom/google/protobuf/InvalidProtocolBufferException;->recursionLimitExceeded()Lcom/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    :cond_63
    invoke-virtual {p2}, Lcom/google/protobuf/f;->e()Lcom/google/protobuf/ByteString;

    move-result-object p2

    invoke-virtual {p0, p1, v1, p2}, Lcom/google/protobuf/v0;->d(Ljava/lang/Object;ILcom/google/protobuf/ByteString;)V

    return v3

    :cond_6b
    invoke-virtual {p2, v3}, Lcom/google/protobuf/f;->x(I)V

    iget-object p2, p2, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/google/protobuf/v0;->b(Ljava/lang/Object;JI)V

    return v3

    :cond_78
    invoke-virtual {p2, v2}, Lcom/google/protobuf/f;->x(I)V

    iget-object p2, p2, Lcom/google/protobuf/f;->a:Lcom/google/protobuf/CodedInputStream;

    invoke-virtual {p2}, Lcom/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/google/protobuf/v0;->e(Ljava/lang/Object;JI)V

    return v3
.end method

.method public abstract m()Lcom/google/protobuf/UnknownFieldSetLite;
.end method

.method public abstract n(Ljava/lang/Object;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TB;)V"
        }
    .end annotation
.end method

.method public abstract o(Ljava/lang/Object;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "TT;)V"
        }
    .end annotation
.end method

.method public abstract p(Ljava/lang/Object;)Lcom/google/protobuf/UnknownFieldSetLite;
.end method

.method public abstract q(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract r(Ljava/lang/Object;Lcom/google/protobuf/Writer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lcom/google/protobuf/Writer;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
