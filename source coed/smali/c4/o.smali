###### Class c4.o (c4.o)
.class public final Lc4/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ld4/b$e;

.field public final synthetic b:Lc4/r;


# direct methods
.method public constructor <init>(Lc4/r;Ld4/b$e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/o;->b:Lc4/r;

    iput-object p2, p0, Lc4/o;->a:Ld4/b$e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lc4/o;->b:Lc4/r;

    iget-object v0, v0, Lc4/r;->T:Lc4/r$a;

    iget-object v1, p0, Lc4/o;->a:Ld4/b$e;

    invoke-interface {v0, v1}, Lc4/r$a;->r(Ld4/b$e;)V

    return-void
.end method
