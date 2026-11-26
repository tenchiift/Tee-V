###### Class sh.d4 (sh.d4)
.class public final synthetic Lsh/d4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Lah/p1;

.field public final synthetic b:Lsh/g4;


# direct methods
.method public synthetic constructor <init>(Lah/p1;Lsh/g4;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/d4;->a:Lah/p1;

    iput-object p2, p0, Lsh/d4;->b:Lsh/g4;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lng/h;

    check-cast p2, Lng/e;

    check-cast p3, Lng/c;

    iget-object v0, p0, Lsh/d4;->a:Lah/p1;

    invoke-virtual {v0}, Lah/p1;->invoke()Ljava/lang/Object;

    iget-object v0, p0, Lsh/d4;->b:Lsh/g4;

    iget-boolean v1, v0, Lsh/g4;->e:Z

    if-eqz v1, :cond_1a

    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_16

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_1a
    iget-object v0, v0, Lsh/g4;->i:Lpc/q;

    invoke-interface {v0, p1, p2, p3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
