###### Class c4.p (c4.p)
.class public final Lc4/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ld4/b$f;

.field public final synthetic b:Lc4/r;


# direct methods
.method public constructor <init>(Lc4/r;Ld4/b$f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/p;->b:Lc4/r;

    iput-object p2, p0, Lc4/p;->a:Ld4/b$f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lc4/p;->b:Lc4/r;

    iget-object v0, v0, Lc4/r;->T:Lc4/r$a;

    iget-object v1, p0, Lc4/p;->a:Ld4/b$f;

    invoke-interface {v0, v1}, Lc4/r$a;->m(Ld4/b$f;)V

    return-void
.end method
