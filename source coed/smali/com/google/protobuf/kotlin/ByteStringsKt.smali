###### Class com.google.protobuf.kotlin.ByteStringsKt (com.google.protobuf.kotlin.ByteStringsKt)
.class public final Lcom/google/protobuf/kotlin/ByteStringsKt;
.super Ljava/lang/Object;


# direct methods
.method public static final get(Lcom/google/protobuf/ByteString;I)B
    .registers 2

    invoke-virtual {p0, p1}, Lcom/google/protobuf/ByteString;->byteAt(I)B

    move-result p0

    return p0
.end method

.method public static final isNotEmpty(Lcom/google/protobuf/ByteString;)Z
    .registers 1

    invoke-virtual {p0}, Lcom/google/protobuf/ByteString;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static final plus(Lcom/google/protobuf/ByteString;Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/ByteString;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/google/protobuf/ByteString;->concat(Lcom/google/protobuf/ByteString;)Lcom/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public static final toByteString(Ljava/nio/ByteBuffer;)Lcom/google/protobuf/ByteString;
    .registers 1

    invoke-static {p0}, Lcom/google/protobuf/ByteString;->copyFrom(Ljava/nio/ByteBuffer;)Lcom/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public static final toByteString([B)Lcom/google/protobuf/ByteString;
    .registers 1

    invoke-static {p0}, Lcom/google/protobuf/ByteString;->copyFrom([B)Lcom/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public static final toByteStringUtf8(Ljava/lang/String;)Lcom/google/protobuf/ByteString;
    .registers 1

    invoke-static {p0}, Lcom/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Lcom/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method
