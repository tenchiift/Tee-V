###### Class gd.c (gd.c)
.class public final Lgd/c;
.super Lgd/f;


# static fields
.field public static final b:Lgd/c;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lgd/c;

    sget v2, Lgd/i;->c:I

    sget v3, Lgd/i;->d:I

    sget-wide v4, Lgd/i;->e:J

    sget-object v6, Lgd/i;->a:Ljava/lang/String;

    invoke-direct {v0}, Lzc/a1;-><init>()V

    new-instance v1, Lgd/a;

    invoke-direct/range {v1 .. v6}, Lgd/a;-><init>(IIJLjava/lang/String;)V

    iput-object v1, v0, Lgd/f;->a:Lgd/a;

    sput-object v0, Lgd/c;->b:Lgd/c;

    return-void
.end method


# virtual methods
.method public final S(I)Lzc/y;
    .registers 3

    const/4 p1, 0x1

    invoke-static {p1}, Landroidx/appcompat/widget/i;->f(I)V

    sget v0, Lgd/i;->c:I

    if-lt p1, v0, :cond_9

    return-object p0

    :cond_9
    invoke-super {p0, p1}, Lzc/y;->S(I)Lzc/y;

    move-result-object p1

    return-object p1
.end method

.method public final close()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Dispatchers.Default cannot be closed"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Dispatchers.Default"

    return-object v0
.end method
