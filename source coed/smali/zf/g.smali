###### Class zf.g (zf.g)
.class public final synthetic Lzf/g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lzf/h$a;

.field public final synthetic b:Lzf/e;

.field public final synthetic c:Lzf/a;

.field public final synthetic d:Lpc/p;

.field public final synthetic e:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lzf/h$a;Lzf/e;Lzf/a;Lpc/p;Lpc/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzf/g;->a:Lzf/h$a;

    iput-object p2, p0, Lzf/g;->b:Lzf/e;

    iput-object p3, p0, Lzf/g;->c:Lzf/a;

    iput-object p4, p0, Lzf/g;->d:Lpc/p;

    iput-object p5, p0, Lzf/g;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget-object v1, p0, Lzf/g;->a:Lzf/h$a;

    iget-object v3, p0, Lzf/g;->b:Lzf/e;

    iget-object v2, p0, Lzf/g;->c:Lzf/a;

    iget-object v5, p0, Lzf/g;->d:Lpc/p;

    iget-object v4, p0, Lzf/g;->e:Lpc/l;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v6, 0x3b00000000L

    invoke-static {v6, v7}, Lxa/f;->a(J)V

    if-nez p1, :cond_38

    iput-object v3, v1, Lzf/h$a;->a:Lzf/e;

    iget-object p1, v1, Lzf/h$a;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const-wide v0, 0x4500000000L

    invoke-static {v0, v1}, Lxa/f;->a(J)V

    move-object v6, v4

    move-object v4, v2

    new-instance v2, Ljh/h;

    const/4 v7, 0x5

    invoke-direct/range {v2 .. v7}, Ljh/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    goto :goto_5f

    :cond_38
    move-object v6, v4

    move-object v4, v2

    const/16 v0, 0x1ad

    if-ne p1, v0, :cond_53

    iget-object p1, v1, Lzf/h$a;->c:Ljava/util/Set;

    invoke-interface {p1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_53

    const-wide v7, 0x4f00000000L

    invoke-static {v7, v8}, Lxa/f;->a(J)V

    iget-object p1, v1, Lzf/h$a;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_53
    new-instance v0, Lwg/c;

    move-object v3, v5

    const/4 v5, 0x1

    move-object v2, v4

    move-object v4, v6

    invoke-direct/range {v0 .. v5}, Lwg/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    :goto_5f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
