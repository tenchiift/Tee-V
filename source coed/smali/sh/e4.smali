###### Class sh.e4 (sh.e4)
.class public final synthetic Lsh/e4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/w;

.field public final synthetic b:Lsh/g4;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/w;Lsh/g4;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/e4;->a:Lkotlin/jvm/internal/w;

    iput-object p2, p0, Lsh/e4;->b:Lsh/g4;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Lng/e;

    check-cast p2, Lng/c;

    const/4 v0, 0x1

    iget-object v1, p0, Lsh/e4;->a:Lkotlin/jvm/internal/w;

    iput-boolean v0, v1, Lkotlin/jvm/internal/w;->a:Z

    iget-object v0, p0, Lsh/e4;->b:Lsh/g4;

    iget-boolean v1, v0, Lsh/g4;->e:Z

    if-eqz v1, :cond_18

    iget-object v1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_14

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    :cond_18
    iget-object v0, v0, Lsh/g4;->h:Lpc/p;

    invoke-interface {v0, p1, p2}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
