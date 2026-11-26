###### Class l5.x (l5.x)
.class public final Ll5/x;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ld7/x;ZZ)Ll5/x$a;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    const/4 p1, 0x3

    invoke-static {p1, p0, v0}, Ll5/x;->b(ILd7/x;Z)Z

    :cond_7
    invoke-virtual {p0}, Ld7/x;->h()J

    move-result-wide v1

    long-to-int p1, v1

    sget-object v1, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1, v1}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    invoke-virtual {p0}, Ld7/x;->h()J

    move-result-wide v1

    long-to-int p1, v1

    new-array p1, p1, [Ljava/lang/String;

    :goto_18
    int-to-long v3, v0

    cmp-long v5, v3, v1

    if-gez v5, :cond_2d

    invoke-virtual {p0}, Ld7/x;->h()J

    move-result-wide v3

    long-to-int v4, v3

    sget-object v3, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v4, v3}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    :cond_2d
    if-eqz p2, :cond_40

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result p0

    and-int/lit8 p0, p0, 0x1

    if-eqz p0, :cond_38

    goto :goto_40

    :cond_38
    const-string p0, "framing bit expected to be set"

    const/4 p1, 0x0

    invoke-static {p1, p0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_40
    :goto_40
    new-instance p0, Ll5/x$a;

    invoke-direct {p0, p1}, Ll5/x$a;-><init>([Ljava/lang/String;)V

    return-object p0
.end method

.method public static b(ILd7/x;Z)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v0

    const/4 v1, 0x7

    const/4 v2, 0x0

    if-ge v0, v1, :cond_22

    if-eqz p2, :cond_b

    goto :goto_77

    :cond_b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "too short header: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_22
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v0

    if-eq v0, p0, :cond_42

    if-eqz p2, :cond_2b

    goto :goto_77

    :cond_2b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "expected header type "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_42
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result p0

    const/16 v0, 0x76

    if-ne p0, v0, :cond_75

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result p0

    const/16 v0, 0x6f

    if-ne p0, v0, :cond_75

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result p0

    const/16 v0, 0x72

    if-ne p0, v0, :cond_75

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result p0

    const/16 v0, 0x62

    if-ne p0, v0, :cond_75

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result p0

    const/16 v0, 0x69

    if-ne p0, v0, :cond_75

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result p0

    const/16 p1, 0x73

    if-eq p0, p1, :cond_73

    goto :goto_75

    :cond_73
    const/4 p0, 0x1

    return p0

    :cond_75
    :goto_75
    if-eqz p2, :cond_79

    :goto_77
    const/4 p0, 0x0

    return p0

    :cond_79
    const-string p0, "expected characters \'vorbis\'"

    invoke-static {v2, p0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0
.end method

###### Class l5.x.a (l5.x$a)
.class public final Ll5/x$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:[Ljava/lang/String;


# direct methods
.method public constructor <init>([Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll5/x$a;->a:[Ljava/lang/String;

    return-void
.end method

###### Class l5.x.b (l5.x$b)
.class public final Ll5/x$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Ll5/x$b;->a:Z

    return-void
.end method

###### Class l5.x.c (l5.x$c)
.class public final Ll5/x$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:[B


# direct methods
.method public constructor <init>(IIIIII[B)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll5/x$c;->a:I

    iput p2, p0, Ll5/x$c;->b:I

    iput p3, p0, Ll5/x$c;->c:I

    iput p4, p0, Ll5/x$c;->d:I

    iput p5, p0, Ll5/x$c;->e:I

    iput p6, p0, Ll5/x$c;->f:I

    iput-object p7, p0, Ll5/x$c;->g:[B

    return-void
.end method
