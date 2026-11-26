###### Class rh.p (rh.p)
.class public final synthetic Lrh/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lpc/a;

.field public final synthetic b:I

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;


# direct methods
.method public synthetic constructor <init>(Lpc/a;ILstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/p;->a:Lpc/a;

    iput p2, p0, Lrh/p;->b:I

    iput-object p3, p0, Lrh/p;->c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lrh/p;->a:Lpc/a;

    if-eqz v0, :cond_14

    iget-object v1, p0, Lrh/p;->c:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget v2, p0, Lrh/p;->b:I

    if-ne v2, v1, :cond_16

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    goto :goto_16

    :cond_14
    sget v0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    :cond_16
    :goto_16
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
