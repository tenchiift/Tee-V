###### Class zc.n (zc.n)
.class public final Lzc/n;
.super Lzc/l1;

# interfaces
.implements Lzc/m;


# instance fields
.field public final e:Lzc/p1;


# direct methods
.method public constructor <init>(Lzc/p1;)V
    .registers 2

    invoke-direct {p0}, Lzc/l1;-><init>()V

    iput-object p1, p0, Lzc/n;->e:Lzc/p1;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 3

    iget-object p1, p0, Lzc/o1;->d:Lzc/p1;

    if-eqz p1, :cond_5

    goto :goto_6

    :cond_5
    const/4 p1, 0x0

    :goto_6
    iget-object v0, p0, Lzc/n;->e:Lzc/p1;

    invoke-virtual {v0, p1}, Lzc/p1;->C(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(Ljava/lang/Throwable;)Z
    .registers 3

    iget-object v0, p0, Lzc/o1;->d:Lzc/p1;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    invoke-virtual {v0, p1}, Lzc/p1;->H(Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method

.method public final getParent()Lzc/j1;
    .registers 2

    iget-object v0, p0, Lzc/o1;->d:Lzc/p1;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method
