###### Class de.a (de.a)
.class public final Lde/a;
.super Lne/e;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# static fields
.field public static final j:Lde/a;

.field public static final k:Z


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public transient c:[B

.field public transient d:Ljava/lang/String;

.field public transient e:[Lbe/b;

.field public transient f:[Lbe/b;

.field public transient g:I

.field public h:I

.field public transient i:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lde/a;

    const-string v1, "."

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lde/a;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lde/a;->j:Lde/a;

    new-instance v0, Lde/a;

    const-string v1, "in-addr.arpa"

    invoke-direct {v0, v1, v2}, Lde/a;-><init>(Ljava/lang/String;Z)V

    new-instance v0, Lde/a;

    const-string v1, "ip6.arpa"

    invoke-direct {v0, v1, v2}, Lde/a;-><init>(Ljava/lang/String;Z)V

    sput-boolean v2, Lde/a;->k:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lde/a;->h:I

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    sget-object v1, Lde/a;->j:Lde/a;

    if-eqz v0, :cond_13

    iget-object p1, v1, Lde/a;->b:Ljava/lang/String;

    iput-object p1, p0, Lde/a;->b:Ljava/lang/String;

    goto :goto_43

    :cond_13
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v2, v0, -0x1

    const/4 v3, 0x2

    if-lt v0, v3, :cond_2d

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x2e

    if-ne v0, v3, :cond_2d

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_2d
    if-eqz p2, :cond_32

    iput-object p1, p0, Lde/a;->b:Ljava/lang/String;

    goto :goto_43

    :cond_32
    iget-object p2, v1, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3d

    iget-object p1, v1, Lde/a;->a:Ljava/lang/String;

    goto :goto_41

    :cond_3d
    invoke-static {p1}, Ljava/net/IDN;->toASCII(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_41
    iput-object p1, p0, Lde/a;->b:Ljava/lang/String;

    :goto_43
    iget-object p1, p0, Lde/a;->b:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/a;->a:Ljava/lang/String;

    sget-boolean p2, Lde/a;->k:Z

    if-nez p2, :cond_52

    goto :goto_5c

    :cond_52
    invoke-virtual {p0}, Lde/a;->u()V

    iget-object p2, p0, Lde/a;->c:[B

    array-length p2, p2

    const/16 v0, 0xff

    if-gt p2, v0, :cond_5d

    :goto_5c
    return-void

    :cond_5d
    new-instance p2, Lde/b$a;

    iget-object v0, p0, Lde/a;->c:[B

    invoke-direct {p2, p1, v0}, Lde/b$a;-><init>(Ljava/lang/String;[B)V

    throw p2
.end method

.method public constructor <init>([Lbe/b;Z)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lde/a;->h:I

    iput-object p1, p0, Lde/a;->f:[Lbe/b;

    array-length v0, p1

    new-array v0, v0, [Lbe/b;

    iput-object v0, p0, Lde/a;->e:[Lbe/b;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_f
    array-length v2, p1

    if-ge v0, v2, :cond_28

    aget-object v2, p1, v0

    invoke-virtual {v2}, Lne/e;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    iget-object v2, p0, Lde/a;->e:[Lbe/b;

    aget-object v3, p1, v0

    invoke-virtual {v3}, Lbe/b;->k()Lbe/b;

    move-result-object v3

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    :cond_28
    invoke-static {p1, v1}, Lde/a;->q([Lbe/b;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/a;->b:Ljava/lang/String;

    iget-object p1, p0, Lde/a;->e:[Lbe/b;

    invoke-static {p1, v1}, Lde/a;->q([Lbe/b;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lde/a;->a:Ljava/lang/String;

    if-eqz p2, :cond_50

    sget-boolean p2, Lde/a;->k:Z

    if-nez p2, :cond_3d

    goto :goto_50

    :cond_3d
    invoke-virtual {p0}, Lde/a;->u()V

    iget-object p2, p0, Lde/a;->c:[B

    array-length p2, p2

    const/16 v0, 0xff

    if-gt p2, v0, :cond_48

    goto :goto_50

    :cond_48
    new-instance p2, Lde/b$a;

    iget-object v0, p0, Lde/a;->c:[B

    invoke-direct {p2, p1, v0}, Lde/b$a;-><init>(Ljava/lang/String;[B)V

    throw p2

    :cond_50
    :goto_50
    return-void
.end method

.method public static a(Lde/a;Lde/a;)Lde/a;
    .registers 6

    invoke-virtual {p0}, Lde/a;->v()V

    invoke-virtual {p1}, Lde/a;->v()V

    iget-object v0, p0, Lde/a;->f:[Lbe/b;

    array-length v0, v0

    iget-object v1, p1, Lde/a;->f:[Lbe/b;

    array-length v2, v1

    add-int/2addr v0, v2

    new-array v0, v0, [Lbe/b;

    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p0, p0, Lde/a;->f:[Lbe/b;

    iget-object p1, p1, Lde/a;->f:[Lbe/b;

    array-length p1, p1

    array-length v1, p0

    invoke-static {p0, v3, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance p0, Lde/a;

    const/4 p1, 0x1

    invoke-direct {p0, v0, p1}, Lde/a;-><init>([Lbe/b;Z)V

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Lde/a;
    .registers 3

    new-instance v0, Lde/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lde/a;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method

.method public static l(Ljava/lang/String;)[Lbe/b;
    .registers 7

    const-string v0, "[.\u3002\uff0e\uff61]"

    const/16 v1, 0x80

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_a
    array-length v3, v0

    div-int/lit8 v3, v3, 0x2

    if-ge v2, v3, :cond_1e

    aget-object v3, v0, v2

    array-length v4, v0

    sub-int/2addr v4, v2

    add-int/lit8 v4, v4, -0x1

    aget-object v5, v0, v4

    aput-object v5, v0, v2

    aput-object v3, v0, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1e
    :try_start_1e
    sget-object v2, Lbe/b;->e:Lbe/b;

    array-length v2, v0

    new-array v2, v2, [Lbe/b;

    :goto_23
    array-length v3, v0

    if-ge v1, v3, :cond_31

    aget-object v3, v0, v1

    invoke-static {v3}, Lbe/b;->l(Ljava/lang/String;)Lbe/b;

    move-result-object v3

    aput-object v3, v2, v1
    :try_end_2e
    .catch Lbe/b$a; {:try_start_1e .. :try_end_2e} :catch_32

    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_31
    return-object v2

    :catch_32
    move-exception v0

    new-instance v1, Lde/b$b;

    iget-object v0, v0, Lbe/b$a;->a:Ljava/lang/String;

    invoke-direct {v1, p0, v0}, Lde/b$b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v1
.end method

.method public static q([Lbe/b;I)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    :goto_8
    if-ltz p1, :cond_17

    aget-object v1, p0, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, -0x1

    goto :goto_8

    :cond_17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->setLength(I)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static r(Ljava/io/DataInputStream;[B)Lde/a;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v0

    and-int/lit16 v1, v0, 0xc0

    const/16 v2, 0xc0

    if-ne v1, v2, :cond_24

    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0x8

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result p0

    add-int/2addr p0, v0

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-static {p1, p0, v0}, Lde/a;->s([BILjava/util/HashSet;)Lde/a;

    move-result-object p0

    return-object p0

    :cond_24
    if-nez v0, :cond_29

    sget-object p0, Lde/a;->j:Lde/a;

    return-object p0

    :cond_29
    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v0, Lde/a;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lde/a;-><init>(Ljava/lang/String;Z)V

    invoke-static {p0, p1}, Lde/a;->r(Ljava/io/DataInputStream;[B)Lde/a;

    move-result-object p0

    invoke-static {v0, p0}, Lde/a;->a(Lde/a;Lde/a;)Lde/a;

    move-result-object p0

    return-object p0
.end method

.method public static s([BILjava/util/HashSet;)Lde/a;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lde/a;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    aget-byte v0, p0, p1

    and-int/lit16 v1, v0, 0xff

    and-int/lit16 v2, v0, 0xc0

    const/4 v3, 0x1

    const/16 v4, 0xc0

    if-ne v2, v4, :cond_33

    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0x8

    add-int/2addr p1, v3

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    add-int/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-static {p0, v0, p2}, Lde/a;->s([BILjava/util/HashSet;)Lde/a;

    move-result-object p0

    return-object p0

    :cond_2b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Cyclic offsets detected."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_33
    if-nez v1, :cond_38

    sget-object p0, Lde/a;->j:Lde/a;

    return-object p0

    :cond_38
    new-instance v0, Ljava/lang/String;

    add-int/2addr p1, v3

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    new-instance v2, Lde/a;

    invoke-direct {v2, v0, v3}, Lde/a;-><init>(Ljava/lang/String;Z)V

    add-int/2addr p1, v1

    invoke-static {p0, p1, p2}, Lde/a;->s([BILjava/util/HashSet;)Lde/a;

    move-result-object p0

    invoke-static {v2, p0}, Lde/a;->a(Lde/a;Lde/a;)Lde/a;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lde/a;

    iget-object v0, p0, Lde/a;->a:Ljava/lang/String;

    iget-object p1, p1, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lde/a;

    if-eqz v1, :cond_19

    check-cast p1, Lde/a;

    invoke-virtual {p0}, Lde/a;->u()V

    invoke-virtual {p1}, Lde/a;->u()V

    iget-object v0, p0, Lde/a;->c:[B

    iget-object p1, p1, Lde/a;->c:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1

    :cond_19
    return v0
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Lde/a;->g:I

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lde/a;->p()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lde/a;->u()V

    iget-object v0, p0, Lde/a;->c:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    iput v0, p0, Lde/a;->g:I

    :cond_15
    iget v0, p0, Lde/a;->g:I

    return v0
.end method

.method public final k()I
    .registers 2

    invoke-virtual {p0}, Lde/a;->v()V

    iget-object v0, p0, Lde/a;->e:[Lbe/b;

    array-length v0, v0

    return v0
.end method

.method public final m(Lde/a;)Z
    .registers 6

    invoke-virtual {p0}, Lde/a;->v()V

    invoke-virtual {p1}, Lde/a;->v()V

    iget-object v0, p0, Lde/a;->e:[Lbe/b;

    array-length v0, v0

    iget-object v1, p1, Lde/a;->e:[Lbe/b;

    array-length v1, v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_10

    return v2

    :cond_10
    const/4 v0, 0x0

    :goto_11
    iget-object v1, p1, Lde/a;->e:[Lbe/b;

    array-length v3, v1

    if-ge v0, v3, :cond_26

    iget-object v3, p0, Lde/a;->e:[Lbe/b;

    aget-object v3, v3, v0

    aget-object v1, v1, v0

    invoke-virtual {v3, v1}, Lbe/b;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    return v2

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_26
    const/4 p1, 0x1

    return p1
.end method

.method public final p()Z
    .registers 3

    iget-object v0, p0, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    return v0

    :cond_13
    :goto_13
    const/4 v0, 0x1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lde/a;->i:Ljava/lang/String;

    if-nez v0, :cond_36

    invoke-virtual {p0}, Lde/a;->v()V

    iget-object v0, p0, Lde/a;->e:[Lbe/b;

    array-length v0, v0

    if-nez v0, :cond_f

    const-string v0, "."

    return-object v0

    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lde/a;->e:[Lbe/b;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    :goto_19
    if-ltz v1, :cond_30

    iget-object v2, p0, Lde/a;->e:[Lbe/b;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lbe/b;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_2d

    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2d
    add-int/lit8 v1, v1, -0x1

    goto :goto_19

    :cond_30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/a;->i:Ljava/lang/String;

    :cond_36
    iget-object v0, p0, Lde/a;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final u()V
    .registers 8

    iget-object v0, p0, Lde/a;->c:[B

    if-eqz v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Lde/a;->v()V

    iget-object v0, p0, Lde/a;->e:[Lbe/b;

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    const/16 v2, 0x40

    invoke-direct {v1, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    :goto_14
    const/4 v3, 0x0

    if-ltz v2, :cond_36

    aget-object v4, v0, v2

    iget-object v5, v4, Lbe/b;->d:[B

    if-nez v5, :cond_27

    iget-object v5, v4, Lbe/b;->a:Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    iput-object v5, v4, Lbe/b;->d:[B

    :cond_27
    iget-object v5, v4, Lbe/b;->d:[B

    array-length v5, v5

    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    iget-object v4, v4, Lbe/b;->d:[B

    array-length v5, v4

    invoke-virtual {v1, v4, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_14

    :cond_36
    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    iput-object v0, p0, Lde/a;->c:[B

    return-void
.end method

.method public final v()V
    .registers 2

    iget-object v0, p0, Lde/a;->e:[Lbe/b;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lde/a;->f:[Lbe/b;

    if-eqz v0, :cond_9

    return-void

    :cond_9
    invoke-virtual {p0}, Lde/a;->p()Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 v0, 0x0

    new-array v0, v0, [Lbe/b;

    iput-object v0, p0, Lde/a;->e:[Lbe/b;

    iput-object v0, p0, Lde/a;->f:[Lbe/b;

    return-void

    :cond_17
    iget-object v0, p0, Lde/a;->a:Ljava/lang/String;

    invoke-static {v0}, Lde/a;->l(Ljava/lang/String;)[Lbe/b;

    move-result-object v0

    iput-object v0, p0, Lde/a;->e:[Lbe/b;

    iget-object v0, p0, Lde/a;->b:Ljava/lang/String;

    invoke-static {v0}, Lde/a;->l(Ljava/lang/String;)[Lbe/b;

    move-result-object v0

    iput-object v0, p0, Lde/a;->f:[Lbe/b;

    return-void
.end method

.method public final x()I
    .registers 2

    iget v0, p0, Lde/a;->h:I

    if-gez v0, :cond_18

    invoke-virtual {p0}, Lde/a;->p()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    iput v0, p0, Lde/a;->h:I

    goto :goto_18

    :cond_e
    iget-object v0, p0, Lde/a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    iput v0, p0, Lde/a;->h:I

    :cond_18
    :goto_18
    iget v0, p0, Lde/a;->h:I

    return v0
.end method

.method public final y(I)Lde/a;
    .registers 4

    invoke-virtual {p0}, Lde/a;->v()V

    iget-object v0, p0, Lde/a;->e:[Lbe/b;

    array-length v1, v0

    if-gt p1, v1, :cond_20

    array-length v0, v0

    if-ne p1, v0, :cond_c

    return-object p0

    :cond_c
    if-nez p1, :cond_11

    sget-object p1, Lde/a;->j:Lde/a;

    return-object p1

    :cond_11
    iget-object v0, p0, Lde/a;->f:[Lbe/b;

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lbe/b;

    new-instance v0, Lde/a;

    invoke-direct {v0, p1, v1}, Lde/a;-><init>([Lbe/b;Z)V

    return-object v0

    :cond_20
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final z(Ljava/io/DataOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lde/a;->u()V

    iget-object v0, p0, Lde/a;->c:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method
