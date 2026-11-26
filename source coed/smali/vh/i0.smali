###### Class vh.i0 (vh.i0)
.class public final Lvh/i0;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/c;


# instance fields
.field public final synthetic a:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lvh/h0$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/concurrent/CopyOnWriteArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lvh/h0$a;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/i0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method


# virtual methods
.method public final a(Lld/v;)V
    .registers 9

    const-wide v0, 0xd6500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Lld/v;->j:Ljava/lang/String;

    const-wide v3, 0xd6c00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_68

    :cond_1d
    const-wide v0, 0xd9600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lld/v;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :cond_2d
    if-ge v4, v3, :cond_43

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    move-object v6, v5

    check-cast v6, Lkd/p;

    invoke-interface {v6}, Lkd/p;->b()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2d

    goto :goto_44

    :cond_43
    const/4 v5, 0x0

    :goto_44
    check-cast v5, Lkd/p;

    if-nez v5, :cond_49

    goto :goto_68

    :cond_49
    const-wide v0, 0xdb900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lkd/p;->a(Ljava/lang/String;)Lkd/a;

    move-result-object v0

    if-nez v0, :cond_59

    goto :goto_68

    :cond_59
    const-wide v3, 0xdcb00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v5, v1}, Lkd/p;->a(Ljava/lang/String;)Lkd/a;

    move-result-object v1

    if-nez v1, :cond_69

    :goto_68
    return-void

    :cond_69
    new-instance v2, Lvh/h0$a;

    invoke-direct {v2, p1, v0, v1}, Lvh/h0$a;-><init>(Lld/v;Lkd/a;Lkd/a;)V

    iget-object p1, p0, Lvh/i0;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b()V
    .registers 4

    const-wide v0, 0xd5e00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
