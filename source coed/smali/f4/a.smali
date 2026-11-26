###### Class f4.a (f4.a)
.class public final Lf4/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lc4/g0;

.field public final synthetic b:Lf4/b;


# direct methods
.method public constructor <init>(Lf4/b;Lc4/g0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf4/a;->b:Lf4/b;

    iput-object p2, p0, Lf4/a;->a:Lc4/g0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lf4/a;->b:Lf4/b;

    iget-object v1, v0, Lf4/b;->b:Lf4/b$a;

    iget v0, v0, Lf4/b;->o:I

    iget-object v2, p0, Lf4/a;->a:Lc4/g0;

    invoke-interface {v1, v0, v2}, Lf4/b$a;->f(ILc4/g0;)V

    return-void
.end method
