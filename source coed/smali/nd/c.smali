###### Class nd.c (nd.c)
.class public final Lnd/c;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/j;


# static fields
.field public static final e:[B

.field public static final f:Lnd/c$a;


# instance fields
.field public final a:Lnd/b;

.field public b:Ljava/lang/String;

.field public c:[B

.field public final d:Lnd/c$b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lnd/c$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lnd/c;->f:Lnd/c$a;

    const-string v0, "\r\n"

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lnd/c;->e:[B

    return-void
.end method

.method public constructor <init>(Lnd/c$b;Lnd/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnd/c;->d:Lnd/c$b;

    if-nez p2, :cond_f

    new-instance p1, Lnd/b;

    invoke-direct {p1}, Lnd/b;-><init>()V

    iput-object p1, p0, Lnd/c;->a:Lnd/b;

    return-void

    :cond_f
    new-instance p1, Lnd/b;

    iget-object v0, p2, Lnd/c;->a:Lnd/b;

    invoke-direct {p1, v0}, Lnd/b;-><init>(Lnd/b;)V

    iput-object p1, p0, Lnd/c;->a:Lnd/b;

    iget-object p1, p2, Lnd/c;->b:Ljava/lang/String;

    iput-object p1, p0, Lnd/c;->b:Ljava/lang/String;

    iget-object p1, p2, Lnd/c;->c:[B

    if-eqz p1, :cond_26

    array-length p2, p1

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    :goto_27
    iput-object p1, p0, Lnd/c;->c:[B

    return-void
.end method


# virtual methods
.method public final a(Ljava/io/OutputStream;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Lnd/c;->d()Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1
    :try_end_f
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_f} :catch_10

    goto :goto_15

    :catch_10
    invoke-static {}, Landroidx/lifecycle/s;->x()V

    new-array v1, v0, [B

    :goto_15
    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    iget-object v1, p0, Lnd/c;->c:[B

    if-eqz v1, :cond_6e

    iget-object v2, p0, Lnd/c;->a:Lnd/b;

    const-string v3, "Transfer-Encoding"

    invoke-virtual {v2, v3}, Lnd/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2e

    const/4 v3, 0x1

    const-string v4, "chunked"

    invoke-static {v2, v4, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    goto :goto_2f

    :cond_2e
    const/4 v2, 0x0

    :goto_2f
    if-eqz v2, :cond_6b

    const/4 v2, 0x0

    :goto_32
    array-length v3, v1

    sget-object v4, Lnd/c;->e:[B

    if-ge v2, v3, :cond_57

    array-length v3, v1

    sub-int/2addr v3, v2

    const/16 v5, 0x400

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p1, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write([B)V

    add-int/2addr v2, v3

    goto :goto_32

    :cond_57
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {p1, v4}, Ljava/io/OutputStream;->write([B)V

    goto :goto_6e

    :cond_6b
    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    :cond_6e
    :goto_6e
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public final b(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lnd/c;->a:Lnd/b;

    invoke-virtual {v0, p1}, Lnd/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final c()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lnd/c;->b:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lnd/c;->c:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    array-length v2, v0

    if-nez v2, :cond_10

    const-string v0, ""

    goto :goto_1d

    :cond_10
    :try_start_10
    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_17} :catch_19

    move-object v0, v3

    goto :goto_1d

    :catch_19
    invoke-static {}, Landroidx/lifecycle/s;->x()V

    move-object v0, v1

    :goto_1d
    if-eqz v0, :cond_22

    iput-object v0, p0, Lnd/c;->b:Ljava/lang/String;

    move-object v1, v0

    :cond_22
    return-object v1
.end method

.method public final d()Ljava/lang/StringBuilder;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lnd/c;->d:Lnd/c$b;

    invoke-interface {v1}, Lnd/c$b;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lnd/c;->a:Lnd/b;

    iget-object v2, v2, Lnd/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_21
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_40

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnd/b$b;

    iget-object v4, v3, Lnd/b$b;->a:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Lnd/b$b;->b:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_21

    :cond_40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v0
.end method

.method public final e()Z
    .registers 6

    iget-object v0, p0, Lnd/c;->d:Lnd/c$b;

    invoke-interface {v0}, Lnd/c$b;->getVersion()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HTTP/1.0"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "Connection"

    iget-object v4, p0, Lnd/c;->a:Lnd/b;

    if-eqz v0, :cond_22

    invoke-virtual {v4, v3}, Lnd/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    const-string v1, "keep-alive"

    invoke-static {v0, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    return v0

    :cond_21
    return v1

    :cond_22
    invoke-virtual {v4, v3}, Lnd/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    const-string v3, "close"

    invoke-static {v0, v3, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    if-nez v0, :cond_33

    return v2

    :cond_33
    return v1
.end method

.method public final f(Ljava/io/InputStream;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lnd/c;->d:Lnd/c$b;

    sget-object v1, Lnd/c;->f:Lnd/c$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lnd/c$a;->b(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const-string v3, "Illegal start line:"

    if-eqz v2, :cond_129

    :try_start_13
    invoke-interface {v0, v1}, Lnd/c$b;->c(Ljava/lang/String;)V
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_13 .. :try_end_16} :catch_11f

    :goto_16
    invoke-static {p1}, Lnd/c$a;->b(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-nez v2, :cond_da

    iget-object v1, p0, Lnd/c;->a:Lnd/b;

    const-string v2, "Transfer-Encoding"

    invoke-virtual {v1, v2}, Lnd/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_34

    const-string v6, "chunked"

    invoke-static {v2, v6, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    goto :goto_35

    :cond_34
    const/4 v2, 0x0

    :goto_35
    const/16 v3, 0x5dc

    if-eqz v2, :cond_95

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v1

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    :goto_46
    invoke-static {p1}, Lnd/c$a;->b(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_8d

    const-string v2, ";"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v4, v4}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/16 v2, 0x10

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_81

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_7a

    invoke-static {p1}, Lnd/c$a;->b(Ljava/io/InputStream;)Ljava/lang/String;

    sget-object p1, Lcc/r;->a:Lcc/r;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    iput-object p1, p0, Lnd/c;->c:[B

    return-void

    :cond_7a
    invoke-static {p1, v0, v1}, Lnd/c$a;->a(Ljava/io/InputStream;Ljava/io/ByteArrayOutputStream;I)V

    invoke-static {p1}, Lnd/c$a;->b(Ljava/io/InputStream;)Ljava/lang/String;

    goto :goto_46

    :cond_81
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Chunk format error! "

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8d
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Can not read chunk size!"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_95
    const-string v2, "Content-Length"

    invoke-virtual {v1, v2}, Lnd/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_aa

    const/16 v2, 0xa

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_aa

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_ab

    :cond_aa
    const/4 v1, -0x1

    :goto_ab
    if-gez v1, :cond_be

    invoke-virtual {p0}, Lnd/c;->e()Z

    move-result v2

    if-nez v2, :cond_be

    invoke-interface {v0}, Lnd/c$b;->a()Z

    move-result v0

    if-eqz v0, :cond_be

    invoke-static {p1}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object p1

    goto :goto_d7

    :cond_be
    if-gtz v1, :cond_c3

    new-array p1, v5, [B

    goto :goto_d7

    :cond_c3
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    invoke-static {p1, v0, v1}, Lnd/c$a;->a(Ljava/io/InputStream;Ljava/io/ByteArrayOutputStream;I)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    :goto_d7
    iput-object p1, p0, Lnd/c;->c:[B

    return-void

    :cond_da
    const-string v2, ":"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v4, v4}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v4, :cond_ec

    goto/16 :goto_16

    :cond_ec
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v4, "null cannot be cast to non-null type kotlin.CharSequence"

    if-eqz v2, :cond_119

    invoke-static {v2}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_113

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lnd/c;->setHeader(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_16

    :cond_113
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_119
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1, v4}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_11f
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_129
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setHeader(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lnd/c;->a:Lnd/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lnd/b$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lnd/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnd/b$b;

    if-eqz v2, :cond_30

    iget-object v0, v2, Lnd/b$b;->a:Ljava/lang/String;

    invoke-static {v0}, Lnd/b$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lnd/b$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    iput-object p1, v2, Lnd/b$b;->a:Ljava/lang/String;

    iput-object p2, v2, Lnd/b$b;->b:Ljava/lang/String;

    return-void

    :cond_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Failed requirement."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_30
    new-instance v2, Lnd/b$b;

    invoke-direct {v2, p1, p2}, Lnd/b$b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lnd/c;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lnd/c;->d()Ljava/lang/StringBuilder;

    move-result-object v1

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_f

    goto :goto_12

    :cond_f
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_12
    :goto_12
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class nd.c.a (nd.c$a)
.class public final Lnd/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/io/InputStream;Ljava/io/ByteArrayOutputStream;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x5dc

    new-array v1, v0, [B

    move v2, p2

    :goto_5
    if-lez v2, :cond_37

    if-le v2, v0, :cond_c

    const/16 v3, 0x5dc

    goto :goto_d

    :cond_c
    move v3, v2

    :goto_d
    const/4 v4, 0x0

    invoke-virtual {p0, v1, v4, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    if-ltz v3, :cond_19

    invoke-virtual {p1, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    sub-int/2addr v2, v3

    goto :goto_5

    :cond_19
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "can\'t read from InputStream: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-int v0, p2, v2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " / "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_37
    return-void
.end method

.method public static b(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    move-result v1

    const/16 v2, 0x5dc

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    :goto_f
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    if-gez v1, :cond_24

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-eqz p0, :cond_1c

    goto :goto_28

    :cond_1c
    new-instance p0, Ljava/io/IOException;

    const-string v0, "can\'t read from InputStream"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_24
    const/16 v2, 0xa

    if-ne v1, v2, :cond_33

    :goto_28
    sget-object p0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_33
    const/16 v2, 0xd

    if-ne v1, v2, :cond_38

    goto :goto_f

    :cond_38
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_f
.end method

###### Class nd.c.b (nd.c$b)
.class public interface abstract Lnd/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()Z
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public abstract c(Ljava/lang/String;)V
.end method

.method public abstract getVersion()Ljava/lang/String;
.end method
