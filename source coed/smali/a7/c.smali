###### Class a7.c (a7.c)
.class public final La7/c;
.super Ljava/lang/Object;


# static fields
.field public static final c:Ljava/util/regex/Pattern;

.field public static final d:Ljava/util/regex/Pattern;


# instance fields
.field public final a:Ld7/x;

.field public final b:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "\\[voice=\"([^\"]*)\"\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La7/c;->c:Ljava/util/regex/Pattern;

    const-string v0, "^((?:[0-9]*\\.)?[0-9]+)(px|em|%)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, La7/c;->d:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, La7/c;->a:Ld7/x;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, La7/c;->b:Ljava/lang/StringBuilder;

    return-void
.end method

.method public static a(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    iget v1, p0, Ld7/x;->b:I

    iget v2, p0, Ld7/x;->c:I

    :goto_8
    if-ge v1, v2, :cond_42

    if-nez v0, :cond_42

    iget-object v3, p0, Ld7/x;->a:[B

    aget-byte v3, v3, v1

    int-to-char v3, v3

    const/16 v4, 0x41

    if-lt v3, v4, :cond_19

    const/16 v4, 0x5a

    if-le v3, v4, :cond_3c

    :cond_19
    const/16 v4, 0x61

    if-lt v3, v4, :cond_21

    const/16 v4, 0x7a

    if-le v3, v4, :cond_3c

    :cond_21
    const/16 v4, 0x30

    if-lt v3, v4, :cond_29

    const/16 v4, 0x39

    if-le v3, v4, :cond_3c

    :cond_29
    const/16 v4, 0x23

    if-eq v3, v4, :cond_3c

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_3c

    const/16 v4, 0x2e

    if-eq v3, v4, :cond_3c

    const/16 v4, 0x5f

    if-ne v3, v4, :cond_3a

    goto :goto_3c

    :cond_3a
    const/4 v0, 0x1

    goto :goto_8

    :cond_3c
    :goto_3c
    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8

    :cond_42
    iget v0, p0, Ld7/x;->b:I

    sub-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ld7/x;->B(I)V

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, La7/c;->c(Ld7/x;)V

    invoke-virtual {p0}, Ld7/x;->a()I

    move-result v0

    if-nez v0, :cond_b

    const/4 p0, 0x0

    return-object p0

    :cond_b
    invoke-static {p0, p1}, La7/c;->a(Ld7/x;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    return-object p1

    :cond_18
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result p0

    int-to-char p0, p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ld7/x;)V
    .registers 9

    const/4 v0, 0x1

    :goto_1
    const/4 v1, 0x1

    :goto_2
    invoke-virtual {p0}, Ld7/x;->a()I

    move-result v2

    if-lez v2, :cond_58

    if-eqz v1, :cond_58

    iget v1, p0, Ld7/x;->b:I

    iget-object v2, p0, Ld7/x;->a:[B

    aget-byte v3, v2, v1

    int-to-char v4, v3

    const/16 v5, 0x9

    if-eq v4, v5, :cond_54

    const/16 v5, 0xa

    if-eq v4, v5, :cond_54

    const/16 v5, 0xc

    if-eq v4, v5, :cond_54

    const/16 v5, 0xd

    if-eq v4, v5, :cond_54

    const/16 v5, 0x20

    if-eq v4, v5, :cond_54

    iget v4, p0, Ld7/x;->c:I

    add-int/lit8 v5, v1, 0x2

    if-gt v5, v4, :cond_52

    add-int/lit8 v1, v1, 0x1

    const/16 v6, 0x2f

    if-ne v3, v6, :cond_52

    aget-byte v1, v2, v1

    const/16 v3, 0x2a

    if-ne v1, v3, :cond_52

    :goto_37
    add-int/lit8 v1, v5, 0x1

    if-ge v1, v4, :cond_4b

    aget-byte v7, v2, v5

    int-to-char v7, v7

    if-ne v7, v3, :cond_49

    aget-byte v7, v2, v1

    int-to-char v7, v7

    if-ne v7, v6, :cond_49

    add-int/lit8 v5, v5, 0x2

    move v4, v5

    goto :goto_37

    :cond_49
    move v5, v1

    goto :goto_37

    :cond_4b
    iget v1, p0, Ld7/x;->b:I

    sub-int/2addr v4, v1

    invoke-virtual {p0, v4}, Ld7/x;->B(I)V

    goto :goto_1

    :cond_52
    const/4 v1, 0x0

    goto :goto_2

    :cond_54
    invoke-virtual {p0, v0}, Ld7/x;->B(I)V

    goto :goto_1

    :cond_58
    return-void
.end method
