###### Class j7.i (j7.i)
.class public abstract Lj7/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lj7/a0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4
    .param p1    # Landroid/content/Context;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj7/a0;

    invoke-direct {v0, p0}, Lj7/a0;-><init>(Lj7/i;)V

    iput-object v0, p0, Lj7/i;->c:Lj7/a0;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lj7/i;->a:Landroid/content/Context;

    invoke-static {p2}, Lt7/g;->c(Ljava/lang/String;)V

    iput-object p2, p0, Lj7/i;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/String;)Lj7/c;
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation
.end method

.method public abstract b()Z
.end method
