###### Class be.b (be.b)
.class public abstract Lbe/b;
.super Lne/e;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lne/e;",
        "Ljava/lang/Comparable<",
        "Lbe/b;",
        ">;"
    }
.end annotation


# static fields
.field public static final e:Lbe/b;

.field public static final f:Z


# instance fields
.field public final a:Ljava/lang/String;

.field public transient b:Ljava/lang/String;

.field public transient c:Lbe/b;

.field public transient d:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "*"

    invoke-static {v0}, Lbe/b;->l(Ljava/lang/String;)Lbe/b;

    move-result-object v0

    sput-object v0, Lbe/b;->e:Lbe/b;

    const/4 v0, 0x1

    sput-boolean v0, Lbe/b;->f:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbe/b;->a:Ljava/lang/String;

    sget-boolean v0, Lbe/b;->f:Z

    if-nez v0, :cond_a

    goto :goto_1d

    :cond_a
    iget-object v0, p0, Lbe/b;->d:[B

    if-nez v0, :cond_16

    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    iput-object v0, p0, Lbe/b;->d:[B

    :cond_16
    iget-object v0, p0, Lbe/b;->d:[B

    array-length v0, v0

    const/16 v1, 0x3f

    if-gt v0, v1, :cond_1e

    :goto_1d
    return-void

    :cond_1e
    new-instance v0, Lbe/b$a;

    invoke-direct {v0, p1}, Lbe/b$a;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static l(Ljava/lang/String;)Lbe/b;
    .registers 5

    if-eqz p0, :cond_f5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/16 v1, 0x2d

    const/4 v2, 0x0

    if-eqz v0, :cond_12

    goto :goto_41

    :cond_12
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_2d

    :cond_19
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_20

    goto :goto_41

    :cond_20
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_2d

    goto :goto_41

    :cond_2d
    :goto_2d
    const/4 v0, 0x0

    :goto_2e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_75

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3, v2}, Lbe/b;->m(CZ)Z

    move-result v3

    if-eqz v3, :cond_41

    add-int/lit8 v0, v0, 0x1

    goto :goto_2e

    :cond_41
    :goto_41
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v3, 0x5f

    if-ne v0, v3, :cond_4f

    new-instance v0, Lbe/j;

    invoke-direct {v0, p0}, Lbe/b;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_4f
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_56

    goto :goto_6f

    :cond_56
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_5d

    goto :goto_69

    :cond_5d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_6f

    :goto_69
    new-instance v0, Lbe/e;

    invoke-direct {v0, p0}, Lbe/b;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_6f
    :goto_6f
    new-instance v0, Lbe/h;

    invoke-direct {v0, p0}, Lbe/b;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_75
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7d

    goto/16 :goto_ef

    :cond_7d
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_84

    goto :goto_98

    :cond_84
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_8b

    goto :goto_ef

    :cond_8b
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne v0, v1, :cond_98

    goto :goto_ef

    :cond_98
    :goto_98
    const/4 v0, 0x0

    :goto_99
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_ac

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3, v2}, Lbe/b;->m(CZ)Z

    move-result v3

    if-eqz v3, :cond_ef

    add-int/lit8 v0, v0, 0x1

    goto :goto_99

    :cond_ac
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v3, 0x4

    if-lt v0, v3, :cond_ef

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v1, :cond_ef

    const/4 v3, 0x3

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v1, :cond_ef

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "xn"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e9

    invoke-static {p0}, Ljava/net/IDN;->toUnicode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e3

    new-instance v0, Lbe/c;

    invoke-direct {v0, p0}, Lbe/b;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_e3
    new-instance v0, Lbe/a;

    invoke-direct {v0, p0}, Lbe/b;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_e9
    new-instance v0, Lbe/i;

    invoke-direct {v0, p0}, Lbe/b;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_ef
    :goto_ef
    new-instance v0, Lbe/g;

    invoke-direct {v0, p0}, Lbe/b;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_f5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Label is null or empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static m(CZ)Z
    .registers 3

    const/16 v0, 0x61

    if-lt p0, v0, :cond_8

    const/16 v0, 0x7a

    if-le p0, v0, :cond_25

    :cond_8
    const/16 v0, 0x41

    if-lt p0, v0, :cond_10

    const/16 v0, 0x5a

    if-le p0, v0, :cond_25

    :cond_10
    const/16 v0, 0x30

    if-lt p0, v0, :cond_18

    const/16 v0, 0x39

    if-le p0, v0, :cond_25

    :cond_18
    const/16 v0, 0x2d

    if-eq p0, v0, :cond_25

    if-eqz p1, :cond_23

    const/16 p1, 0x5f

    if-ne p0, p1, :cond_23

    goto :goto_25

    :cond_23
    const/4 p0, 0x0

    return p0

    :cond_25
    :goto_25
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lbe/b;

    invoke-virtual {p0}, Lbe/b;->k()Lbe/b;

    move-result-object v0

    iget-object v0, v0, Lbe/b;->a:Ljava/lang/String;

    invoke-virtual {p1}, Lbe/b;->k()Lbe/b;

    move-result-object p1

    iget-object p1, p1, Lbe/b;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lbe/b;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    check-cast p1, Lbe/b;

    iget-object v0, p0, Lbe/b;->a:Ljava/lang/String;

    iget-object p1, p1, Lbe/b;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lbe/b;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final k()Lbe/b;
    .registers 3

    iget-object v0, p0, Lbe/b;->c:Lbe/b;

    if-nez v0, :cond_12

    iget-object v0, p0, Lbe/b;->a:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lbe/b;->l(Ljava/lang/String;)Lbe/b;

    move-result-object v0

    iput-object v0, p0, Lbe/b;->c:Lbe/b;

    :cond_12
    iget-object v0, p0, Lbe/b;->c:Lbe/b;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lbe/b;->b:Ljava/lang/String;

    if-nez v0, :cond_c1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_6
    iget-object v2, p0, Lbe/b;->a:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_bf

    invoke-virtual {v2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lbe/b;->m(CZ)Z

    move-result v3

    if-eqz v3, :cond_1c

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v3, 0x0

    :goto_28
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v3, v5, :cond_bb

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v4}, Lbe/b;->m(CZ)Z

    move-result v6

    if-eqz v6, :cond_3d

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_b7

    :cond_3d
    const/16 v6, 0x20

    if-eq v5, v6, :cond_b2

    const/16 v7, 0x2e

    if-eq v5, v7, :cond_ac

    const/16 v7, 0x5c

    if-eq v5, v7, :cond_a6

    const/16 v7, 0x7f

    if-eq v5, v7, :cond_a0

    if-ge v5, v6, :cond_56

    add-int/lit16 v5, v5, 0x2400

    int-to-char v5, v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b7

    :cond_56
    if-ge v5, v7, :cond_5c

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b7

    :cond_5c
    const/16 v6, 0xff

    if-gt v5, v6, :cond_7c

    const-string v6, "\u301a"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v5, v6, v0

    const-string v5, "%02X"

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u301b"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b7

    :cond_7c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "The string \'"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\' contains characters outside the 8-bit range: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, " at position "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a0
    const/16 v5, 0x2421

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b7

    :cond_a6
    const/16 v5, 0x29f7

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b7

    :cond_ac
    const/16 v5, 0x25cf

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_b7

    :cond_b2
    const/16 v5, 0x2423

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_b7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_28

    :cond_bb
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_bf
    iput-object v2, p0, Lbe/b;->b:Ljava/lang/String;

    :cond_c1
    iget-object v0, p0, Lbe/b;->b:Ljava/lang/String;

    return-object v0
.end method

###### Class be.b.a (be.b$a)
.class public final Lbe/b$a;
.super Ljava/lang/IllegalArgumentException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    iput-object p1, p0, Lbe/b$a;->a:Ljava/lang/String;

    return-void
.end method
