###### Class z4.a (z4.a)
.class public final Lz4/a;
.super Ljava/lang/Object;

# interfaces
.implements Lu4/f;


# static fields
.field public static final c:I

.field public static final d:I

.field public static final e:I


# instance fields
.field public final a:Lb5/m;

.field public final b:Lz4/b$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "payl"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lz4/a;->c:I

    const-string v0, "sttg"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lz4/a;->d:I

    const-string v0, "vttc"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lz4/a;->e:I

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb5/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lz4/a;->a:Lb5/m;

    new-instance v0, Lz4/b$b;

    invoke-direct {v0}, Lz4/b$b;-><init>()V

    iput-object v0, p0, Lz4/a;->b:Lz4/b$b;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "application/x-mp4vtt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final b(I[B)Lu4/e;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    iget-object v0, p0, Lz4/a;->a:Lb5/m;

    invoke-virtual {v0, p1, p2}, Lb5/m;->u(I[B)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lb5/m;->w(I)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_e
    invoke-virtual {v0}, Lb5/m;->a()I

    move-result p2

    if-lez p2, :cond_7d

    invoke-virtual {v0}, Lb5/m;->a()I

    move-result p2

    const/16 v1, 0x8

    if-lt p2, v1, :cond_75

    invoke-virtual {v0}, Lb5/m;->e()I

    move-result p2

    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v2

    sget v3, Lz4/a;->e:I

    if-ne v2, v3, :cond_6f

    add-int/lit8 p2, p2, -0x8

    iget-object v2, p0, Lz4/a;->b:Lz4/b$b;

    invoke-virtual {v2}, Lz4/b$b;->b()V

    :cond_2f
    :goto_2f
    if-lez p2, :cond_67

    if-lt p2, v1, :cond_5f

    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v3

    invoke-virtual {v0}, Lb5/m;->e()I

    move-result v4

    add-int/lit8 p2, p2, -0x8

    sub-int/2addr v3, v1

    new-instance v5, Ljava/lang/String;

    iget-object v6, v0, Lb5/m;->a:[B

    iget v7, v0, Lb5/m;->b:I

    invoke-direct {v5, v6, v7, v3}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v0, v3}, Lb5/m;->x(I)V

    sub-int/2addr p2, v3

    sget v3, Lz4/a;->d:I

    if-ne v4, v3, :cond_53

    invoke-static {v5, v2}, Lz4/c;->c(Ljava/lang/String;Lz4/b$b;)V

    goto :goto_2f

    :cond_53
    sget v3, Lz4/a;->c:I

    if-ne v4, v3, :cond_2f

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lz4/c;->d(Ljava/lang/String;Lz4/b$b;)V

    goto :goto_2f

    :cond_5f
    new-instance p1, Lc4/b0;

    const-string p2, "Incomplete vtt cue box header found."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_67
    invoke-virtual {v2}, Lz4/b$b;->a()Lz4/b;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_6f
    add-int/lit8 p2, p2, -0x8

    invoke-virtual {v0, p2}, Lb5/m;->x(I)V

    goto :goto_e

    :cond_75
    new-instance p1, Lc4/b0;

    const-string p2, "Incomplete Mp4Webvtt Top Level box header found."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7d
    new-instance p2, Lbb/a;

    invoke-direct {p2, p1}, Lbb/a;-><init>(Ljava/util/ArrayList;)V

    return-object p2
.end method
