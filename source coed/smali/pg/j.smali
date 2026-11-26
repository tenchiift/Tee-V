###### Class pg.j (pg.j)
.class public final Lpg/j;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/i$a;


# instance fields
.field public final a:Lc7/i$a;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lc7/q;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/j;->a:Lc7/i$a;

    iput-object p2, p0, Lpg/j;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Lc7/i;
    .registers 4

    new-instance v0, Lpg/i;

    iget-object v1, p0, Lpg/j;->a:Lc7/i$a;

    invoke-interface {v1}, Lc7/i$a;->a()Lc7/i;

    move-result-object v1

    iget-object v2, p0, Lpg/j;->b:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lpg/i;-><init>(Lc7/i;Ljava/lang/String;)V

    return-object v0
.end method
