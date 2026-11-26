###### Class c4.t (c4.t)
.class public final Lc4/t;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lc4/w$a;

.field public final synthetic b:Lc4/w;


# direct methods
.method public constructor <init>(Lc4/w;Lc4/w$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/t;->b:Lc4/w;

    iput-object p2, p0, Lc4/t;->a:Lc4/w$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lc4/t;->b:Lc4/w;

    iget-object v0, v0, Lc4/w;->n:Lc4/w$b;

    iget-object v1, p0, Lc4/t;->a:Lc4/w$a;

    invoke-interface {v0, v1}, Lc4/w$b;->d(Lc4/w$a;)V

    return-void
.end method
