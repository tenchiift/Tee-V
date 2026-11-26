###### Class qe.r (qe.r)
.class public final Lqe/r;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# static fields
.field public static final h:[I

.field public static final i:[I


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v0, 0xa

    new-array v0, v0, [I

    fill-array-data v0, :array_18

    sput-object v0, Lqe/r;->h:[I

    const/16 v0, 0x18

    const/16 v1, 0x30

    const/4 v2, 0x4

    const/16 v3, 0x8

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lqe/r;->i:[I

    return-void

    nop

    :array_18
    .array-data 4
        0x40000
        0x100000
        0x200000
        0x400000
        0x400000
        0x800000
        0x800000
        0x1000000
        0x2000000
        0x4000000
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lqe/r;-><init>(Z)V

    const/4 v0, 0x6

    :try_start_5
    invoke-virtual {p0, v0}, Lqe/r;->a(I)V
    :try_end_8
    .catch Lqe/y; {:try_start_5 .. :try_end_8} :catch_9

    return-void

    :catch_9
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

.method public constructor <init>(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/y;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lqe/r;-><init>(Z)V

    invoke-virtual {p0, p1}, Lqe/r;->a(I)V

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lqe/y;
        }
    .end annotation

    if-ltz p1, :cond_43

    const/16 v0, 0x9

    if-gt p1, v0, :cond_43

    const/4 v0, 0x3

    iput v0, p0, Lqe/r;->b:I

    const/4 v1, 0x2

    iput v1, p0, Lqe/r;->c:I

    sget-object v2, Lqe/r;->h:[I

    aget v2, v2, p1

    iput v2, p0, Lqe/r;->a:I

    const/4 v2, 0x4

    if-gt p1, v0, :cond_2a

    const/4 v0, 0x1

    iput v0, p0, Lqe/r;->d:I

    iput v2, p0, Lqe/r;->f:I

    if-gt p1, v0, :cond_1f

    const/16 v0, 0x80

    goto :goto_21

    :cond_1f
    const/16 v0, 0x111

    :goto_21
    iput v0, p0, Lqe/r;->e:I

    sget-object v0, Lqe/r;->i:[I

    aget p1, v0, p1

    iput p1, p0, Lqe/r;->g:I

    return-void

    :cond_2a
    iput v1, p0, Lqe/r;->d:I

    const/16 v0, 0x14

    iput v0, p0, Lqe/r;->f:I

    if-ne p1, v2, :cond_35

    const/16 p1, 0x10

    goto :goto_3d

    :cond_35
    const/4 v0, 0x5

    if-ne p1, v0, :cond_3b

    const/16 p1, 0x20

    goto :goto_3d

    :cond_3b
    const/16 p1, 0x40

    :goto_3d
    iput p1, p0, Lqe/r;->e:I

    const/4 p1, 0x0

    iput p1, p0, Lqe/r;->g:I

    return-void

    :cond_43
    new-instance v0, Lqe/y;

    const-string v1, "Unsupported preset: "

    invoke-static {p1, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final clone()Ljava/lang/Object;
    .registers 2

    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method
