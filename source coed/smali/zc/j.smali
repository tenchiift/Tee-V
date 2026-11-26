###### Class zc.j (zc.j)
.class public final Lzc/j;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;

.field public static final b:Led/z;

.field public static final c:Led/z;

.field public static final d:Led/z;

.field public static final e:Led/z;

.field public static final f:Led/z;

.field public static final g:Lzc/v0;

.field public static final h:Lzc/v0;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "RESUME_TOKEN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lzc/j;->a:Led/z;

    new-instance v0, Led/z;

    const-string v1, "COMPLETING_ALREADY"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lzc/j;->b:Led/z;

    new-instance v0, Led/z;

    const-string v1, "COMPLETING_WAITING_CHILDREN"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lzc/j;->c:Led/z;

    new-instance v0, Led/z;

    const-string v1, "COMPLETING_RETRY"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lzc/j;->d:Led/z;

    new-instance v0, Led/z;

    const-string v1, "TOO_LATE_TO_CANCEL"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lzc/j;->e:Led/z;

    new-instance v0, Led/z;

    const-string v1, "SEALED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lzc/j;->f:Led/z;

    new-instance v0, Lzc/v0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lzc/v0;-><init>(Z)V

    sput-object v0, Lzc/j;->g:Lzc/v0;

    new-instance v0, Lzc/v0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lzc/v0;-><init>(Z)V

    sput-object v0, Lzc/j;->h:Lzc/v0;

    return-void
.end method

.method public static final a(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    instance-of v0, p0, Lzc/e1;

    if-eqz v0, :cond_8

    move-object v0, p0

    check-cast v0, Lzc/e1;

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_11

    iget-object v0, v0, Lzc/e1;->a:Lzc/d1;

    if-nez v0, :cond_10

    goto :goto_11

    :cond_10
    return-object v0

    :cond_11
    :goto_11
    return-object p0
.end method
