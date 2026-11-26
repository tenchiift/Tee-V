###### Class wc.o (wc.o)
.class public final Lwc/o;
.super Lic/h;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlin.sequences.SequencesKt___SequencesKt$runningFold$1"
    f = "_Sequences.kt"
    l = {
        0x977,
        0x97b
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/util/Iterator;

.field public c:I

.field public synthetic d:Ljava/lang/Object;

.field public final synthetic e:Lcc/j;

.field public final synthetic f:Lwc/p;

.field public final synthetic g:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcc/j;Lwc/p;Lpc/p;Lgc/d;)V
    .registers 5

    iput-object p1, p0, Lwc/o;->e:Lcc/j;

    iput-object p2, p0, Lwc/o;->f:Lwc/p;

    iput-object p3, p0, Lwc/o;->g:Lpc/p;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lic/h;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, Lwc/o;

    iget-object v1, p0, Lwc/o;->f:Lwc/p;

    iget-object v2, p0, Lwc/o;->g:Lpc/p;

    iget-object v3, p0, Lwc/o;->e:Lcc/j;

    invoke-direct {v0, v3, v1, v2, p2}, Lwc/o;-><init>(Lcc/j;Lwc/p;Lpc/p;Lgc/d;)V

    iput-object p1, v0, Lwc/o;->d:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lwc/j;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lwc/o;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lwc/o;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lwc/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget-object v0, p0, Lwc/o;->d:Ljava/lang/Object;

    check-cast v0, Lwc/j;

    iget v1, p0, Lwc/o;->c:I

    iget-object v2, p0, Lwc/o;->e:Lcc/j;

    const/4 v3, 0x1

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_4a

    const/4 v5, 0x2

    if-eq v1, v3, :cond_22

    if-ne v1, v5, :cond_1a

    iget-object v1, p0, Lwc/o;->b:Ljava/util/Iterator;

    iget-object v2, p0, Lwc/o;->a:Ljava/lang/Object;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_2b

    :cond_1a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_22
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lwc/o;->f:Lwc/p;

    invoke-virtual {p1}, Lwc/p;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    iget-object v3, p0, Lwc/o;->g:Lpc/p;

    invoke-interface {v3, v2, p1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object v0, p0, Lwc/o;->d:Ljava/lang/Object;

    iput-object p1, p0, Lwc/o;->a:Ljava/lang/Object;

    iput-object v1, p0, Lwc/o;->b:Ljava/util/Iterator;

    iput v5, p0, Lwc/o;->c:I

    invoke-virtual {v0, p1, p0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    return-object v4

    :cond_47
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_4a
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object v0, p0, Lwc/o;->d:Ljava/lang/Object;

    iput v3, p0, Lwc/o;->c:I

    invoke-virtual {v0, v2, p0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    return-object v4
.end method
