###### Class gd.j (gd.j)
.class public final Lgd/j;
.super Lzc/y;


# static fields
.field public static final a:Lgd/j;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lgd/j;

    invoke-direct {v0}, Lzc/y;-><init>()V

    sput-object v0, Lgd/j;->a:Lgd/j;

    return-void
.end method


# virtual methods
.method public final P(Lgc/f;Ljava/lang/Runnable;)V
    .registers 5

    sget-object p1, Lgd/c;->b:Lgd/c;

    sget-object v0, Lgd/i;->h:Lcom/unity3d/scar/adapter/common/a;

    const/4 v1, 0x0

    iget-object p1, p1, Lgd/f;->a:Lgd/a;

    invoke-virtual {p1, p2, v0, v1}, Lgd/a;->b(Ljava/lang/Runnable;Lcom/unity3d/scar/adapter/common/a;Z)V

    return-void
.end method

.method public final Q(Lgc/f;Ljava/lang/Runnable;)V
    .registers 5

    sget-object p1, Lgd/c;->b:Lgd/c;

    sget-object v0, Lgd/i;->h:Lcom/unity3d/scar/adapter/common/a;

    const/4 v1, 0x1

    iget-object p1, p1, Lgd/f;->a:Lgd/a;

    invoke-virtual {p1, p2, v0, v1}, Lgd/a;->b(Ljava/lang/Runnable;Lcom/unity3d/scar/adapter/common/a;Z)V

    return-void
.end method

.method public final S(I)Lzc/y;
    .registers 3

    invoke-static {p1}, Landroidx/appcompat/widget/i;->f(I)V

    sget v0, Lgd/i;->d:I

    if-lt p1, v0, :cond_8

    return-object p0

    :cond_8
    invoke-super {p0, p1}, Lzc/y;->S(I)Lzc/y;

    move-result-object p1

    return-object p1
.end method
