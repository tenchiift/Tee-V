###### Class m7.a (m7.a)
.class public abstract Lm7/a;
.super Ljava/lang/Object;


# instance fields
.field public a:Lk7/d;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public b()V
    .registers 1

    return-void
.end method

.method public c()V
    .registers 1

    return-void
.end method

.method public d(Lj7/c;)V
    .registers 2
    .param p1    # Lj7/c;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lj7/c;->i()Lk7/d;

    move-result-object p1

    :goto_6
    iput-object p1, p0, Lm7/a;->a:Lk7/d;

    return-void

    :cond_9
    const/4 p1, 0x0

    goto :goto_6
.end method

.method public e()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    return-void
.end method
