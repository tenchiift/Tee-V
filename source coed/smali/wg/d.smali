###### Class wg.d (wg.d)
.class public final synthetic Lwg/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Ljava/util/LinkedHashMap;

.field public final synthetic b:Lkotlin/jvm/internal/w;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:Lhh/n;


# direct methods
.method public synthetic constructor <init>(Ljava/util/LinkedHashMap;Lkotlin/jvm/internal/w;Ljava/util/ArrayList;Lhh/n;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwg/d;->a:Ljava/util/LinkedHashMap;

    iput-object p2, p0, Lwg/d;->b:Lkotlin/jvm/internal/w;

    iput-object p3, p0, Lwg/d;->c:Ljava/util/ArrayList;

    iput-object p4, p0, Lwg/d;->d:Lhh/n;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/List;

    const-wide v0, 0x29c200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x29cc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lwg/d;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lng/e;

    if-nez p1, :cond_23

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_23
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2c

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_2c
    const/4 v0, 0x1

    iget-object v1, p0, Lwg/d;->b:Lkotlin/jvm/internal/w;

    iput-boolean v0, v1, Lkotlin/jvm/internal/w;->a:Z

    iget-object v0, p0, Lwg/d;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    sget-object v1, Lwg/a;->d:Lcc/n;

    invoke-static {p2, p1, v0}, Lwg/a$c;->a(Ljava/util/List;Lng/e;Ljava/util/ArrayList;)V

    iget-object p2, p0, Lwg/d;->d:Lhh/n;

    invoke-virtual {p2, v0, p1}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
