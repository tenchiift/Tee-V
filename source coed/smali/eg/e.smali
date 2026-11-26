###### Class eg.e (eg.e)
.class public final Leg/e;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ljava/lang/String;)[B
    .registers 6

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length v0, p0

    new-array v0, v0, [B

    array-length v1, p0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_1b

    array-length v3, p0

    add-int/lit8 v3, v3, -0x1

    sub-int/2addr v3, v2

    aget-byte v4, p0, v2

    xor-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_1b
    return-object v0
.end method

.method public static b(Ljava/io/BufferedInputStream;)Ljava/lang/Integer;
    .registers 4

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    if-ltz v0, :cond_27

    if-ltz v1, :cond_27

    if-ltz v2, :cond_27

    if-gez p0, :cond_19

    goto :goto_27

    :cond_19
    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    shl-int/lit8 v1, v2, 0x8

    or-int/2addr v0, v1

    or-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_27
    :goto_27
    const/4 p0, 0x0

    return-object p0
.end method

.method public static c(Ljava/io/BufferedInputStream;)Leg/e$a;
    .registers 15

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_9

    goto/16 :goto_d3

    :cond_9
    and-int/lit16 v2, v0, 0x80

    const/4 v3, 0x0

    if-eqz v2, :cond_10

    const/4 v2, 0x1

    goto :goto_11

    :cond_10
    const/4 v2, 0x0

    :goto_11
    and-int/lit8 v0, v0, 0x7f

    if-nez v0, :cond_17

    goto/16 :goto_d3

    :cond_17
    new-array v4, v0, [B

    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-ge v5, v0, :cond_21

    goto/16 :goto_d3

    :cond_21
    new-array v5, v0, [B

    const/4 v6, 0x0

    :goto_24
    if-ge v6, v0, :cond_33

    add-int/lit8 v7, v0, -0x1

    sub-int/2addr v7, v6

    aget-byte v8, v4, v6

    xor-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    aput-byte v8, v5, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_24

    :cond_33
    new-instance v0, Ljava/lang/String;

    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v0, v5, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    if-nez v2, :cond_42

    new-instance p0, Leg/e$a$b;

    invoke-direct {p0, v0}, Leg/e$a$b;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_42
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v4

    if-ltz v2, :cond_58

    if-gez v4, :cond_4f

    goto :goto_58

    :cond_4f
    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v2, v4

    int-to-short v2, v2

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    goto :goto_59

    :cond_58
    :goto_58
    move-object v2, v1

    :goto_59
    if-eqz v2, :cond_d3

    invoke-virtual {v2}, Ljava/lang/Short;->shortValue()S

    move-result v2

    const v4, 0xffff

    and-int v5, v2, v4

    shr-int/lit8 v5, v5, 0x7

    and-int/lit16 v5, v5, 0x1ff

    and-int/lit8 v2, v2, 0x7f

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {p0}, Leg/e;->b(Ljava/io/BufferedInputStream;)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_d3

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static {p0}, Leg/e;->b(Ljava/io/BufferedInputStream;)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_d3

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v6

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v7

    if-ltz v6, :cond_a4

    if-gez v7, :cond_9b

    goto :goto_a4

    :cond_9b
    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v6, v7

    int-to-short v6, v6

    invoke-static {v6}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v6

    goto :goto_a5

    :cond_a4
    :goto_a4
    move-object v6, v1

    :goto_a5
    if-eqz v6, :cond_d3

    invoke-virtual {v6}, Ljava/lang/Short;->shortValue()S

    move-result v6

    and-int/2addr v4, v6

    if-nez v4, :cond_b0

    const/4 v11, 0x0

    goto :goto_bc

    :cond_b0
    int-to-long v3, v4

    const/16 v6, 0x258

    int-to-long v6, v6

    mul-long v3, v3, v6

    const-wide/32 v6, 0x6955b900

    add-long/2addr v3, v6

    long-to-int v3, v3

    move v11, v3

    :goto_bc
    invoke-static {p0}, Leg/e;->b(Ljava/io/BufferedInputStream;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_d3

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v12

    new-instance p0, Leg/e$a$a;

    new-instance v7, Leg/d$a;

    int-to-short v8, v5

    int-to-byte v13, v2

    invoke-direct/range {v7 .. v13}, Leg/d$a;-><init>(SIIIIB)V

    invoke-direct {p0, v0, v7}, Leg/e$a$a;-><init>(Ljava/lang/String;Leg/d$a;)V

    return-object p0

    :cond_d3
    :goto_d3
    return-object v1
.end method

.method public static d(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;Leg/d$a;)V
    .registers 9

    invoke-static {p1}, Leg/e;->a(Ljava/lang/String;)[B

    move-result-object p1

    array-length v0, p1

    const/16 v1, 0x7f

    if-gt v0, v1, :cond_8d

    array-length v0, p1

    and-int/2addr v0, v1

    const/16 v2, 0x80

    or-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    iget-short p1, p2, Leg/d$a;->a:S

    iget-byte v0, p2, Leg/d$a;->f:B

    and-int/2addr v0, v1

    if-ltz p1, :cond_7d

    const/16 v1, 0x200

    if-ge p1, v1, :cond_7d

    if-ltz v0, :cond_6d

    if-ge v0, v2, :cond_6d

    shl-int/lit8 p1, p1, 0x7

    or-int/2addr p1, v0

    int-to-short p1, p1

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    iget p1, p2, Leg/d$a;->b:I

    invoke-static {p0, p1}, Leg/e;->f(Ljava/io/ByteArrayOutputStream;I)V

    iget p1, p2, Leg/d$a;->c:I

    invoke-static {p0, p1}, Leg/e;->f(Ljava/io/ByteArrayOutputStream;I)V

    iget p1, p2, Leg/d$a;->d:I

    if-nez p1, :cond_43

    const/4 p1, 0x0

    goto :goto_5b

    :cond_43
    int-to-long v0, p1

    const-wide/32 v2, 0x6955b900

    sub-long/2addr v0, v2

    const/16 p1, 0x258

    int-to-long v2, p1

    add-long/2addr v0, v2

    const-wide/16 v4, 0x1

    sub-long/2addr v0, v4

    div-long/2addr v0, v2

    long-to-int p1, v0

    if-ltz p1, :cond_59

    const/high16 v0, 0x10000

    if-ge p1, v0, :cond_59

    int-to-short p1, p1

    goto :goto_5b

    :cond_59
    const/16 p1, 0x1b0

    :goto_5b
    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    iget p1, p2, Leg/d$a;->e:I

    invoke-static {p0, p1}, Leg/e;->f(Ljava/io/ByteArrayOutputStream;I)V

    return-void

    :cond_6d
    const-string p0, "Version must be 0-127, got "

    invoke-static {v0, p0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7d
    const-string p0, "Shard ID must be 0-511, got "

    invoke-static {p1, p0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8d
    array-length p0, p1

    const-string p1, "Key too long: "

    const-string p2, " bytes (max 127)"

    invoke-static {p0, p1, p2}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static e(Ljava/io/ByteArrayOutputStream;Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Leg/e;->a(Ljava/lang/String;)[B

    move-result-object p1

    array-length v0, p1

    const/16 v1, 0x7f

    if-gt v0, v1, :cond_12

    array-length v0, p1

    and-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void

    :cond_12
    array-length p0, p1

    const-string p1, "Key too long: "

    const-string v0, " bytes (max 127)"

    invoke-static {p0, p1, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static f(Ljava/io/ByteArrayOutputStream;I)V
    .registers 3

    shr-int/lit8 v0, p1, 0x18

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

###### Class eg.e.a (eg.e$a)
.class public abstract Leg/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leg/e$a$a;,
        Leg/e$a$b;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class eg.e.a.C0224a (eg.e$a$a)
.class public final Leg/e$a$a;
.super Leg/e$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Leg/d$a;


# direct methods
.method public constructor <init>(Ljava/lang/String;Leg/d$a;)V
    .registers 3

    invoke-direct {p0}, Leg/e$a;-><init>()V

    iput-object p1, p0, Leg/e$a$a;->a:Ljava/lang/String;

    iput-object p2, p0, Leg/e$a$a;->b:Leg/d$a;

    return-void
.end method

###### Class eg.e.a.b (eg.e$a$b)
.class public final Leg/e$a$b;
.super Leg/e$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Leg/e$a;-><init>()V

    iput-object p1, p0, Leg/e$a$b;->a:Ljava/lang/String;

    return-void
.end method
