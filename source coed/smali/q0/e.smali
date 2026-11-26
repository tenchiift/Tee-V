###### Class q0.e (q0.e)
.class public final Lq0/e;
.super Ljava/lang/Object;

# interfaces
.implements Ls0/b;


# instance fields
.field public final synthetic a:Lq0/a;


# direct methods
.method public constructor <init>(Lq0/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/e;->a:Lq0/a;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Lq0/h$a;

    if-nez p1, :cond_a

    new-instance p1, Lq0/h$a;

    const/4 v0, -0x3

    invoke-direct {p1, v0}, Lq0/h$a;-><init>(I)V

    :cond_a
    iget-object v0, p0, Lq0/e;->a:Lq0/a;

    invoke-virtual {v0, p1}, Lq0/a;->a(Lq0/h$a;)V

    return-void
.end method
