###### Class c7.q (c7.q)
.class public final Lc7/q;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i$a;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lc7/r$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lc7/r$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lc7/q;->a:Landroid/content/Context;

    iput-object p2, p0, Lc7/q;->b:Lc7/r$a;

    return-void
.end method


# virtual methods
.method public final a()Lc7/i;
    .registers 4

    new-instance v0, Lc7/p;

    iget-object v1, p0, Lc7/q;->b:Lc7/r$a;

    invoke-virtual {v1}, Lc7/r$a;->a()Lc7/i;

    move-result-object v1

    iget-object v2, p0, Lc7/q;->a:Landroid/content/Context;

    invoke-direct {v0, v2, v1}, Lc7/p;-><init>(Landroid/content/Context;Lc7/i;)V

    return-object v0
.end method
