###### Class re.c (re.c)
.class public abstract Lre/c;
.super Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:Ljava/lang/String;


# direct methods
.method public static b(I)Lre/c;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/y;
        }
    .end annotation

    if-eqz p0, :cond_36

    const/4 v0, 0x1

    if-eq p0, v0, :cond_30

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1e

    const/16 v0, 0xa

    if-ne p0, v0, :cond_12

    :try_start_c
    new-instance v0, Lre/e;

    invoke-direct {v0}, Lre/e;-><init>()V
    :try_end_11
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_c .. :try_end_11} :catch_12

    return-object v0

    :catch_12
    :cond_12
    new-instance v0, Lqe/y;

    const-string v1, "Unsupported Check ID "

    invoke-static {p0, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1e
    new-instance p0, Lre/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lre/b;->c:J

    const/16 v0, 0x8

    iput v0, p0, Lre/c;->a:I

    const-string v0, "CRC64"

    iput-object v0, p0, Lre/c;->b:Ljava/lang/String;

    return-object p0

    :cond_30
    new-instance p0, Lre/a;

    invoke-direct {p0}, Lre/a;-><init>()V

    return-object p0

    :cond_36
    new-instance p0, Lre/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lre/c;->a:I

    const-string v0, "None"

    iput-object v0, p0, Lre/c;->b:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public abstract a()[B
.end method

.method public abstract c([BII)V
.end method
