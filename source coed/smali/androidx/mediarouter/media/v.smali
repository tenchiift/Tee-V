###### Class androidx.mediarouter.media.v (androidx.mediarouter.media.v)
.class public final Landroidx/mediarouter/media/v;
.super Ljava/lang/Object;


# static fields
.field public static final c:Landroidx/mediarouter/media/v;


# instance fields
.field public final a:Landroid/os/Bundle;

.field public b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Landroidx/mediarouter/media/v;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroidx/mediarouter/media/v;-><init>(Landroid/os/Bundle;Ljava/util/ArrayList;)V

    sput-object v0, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/v;->a:Landroid/os/Bundle;

    iput-object p2, p0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    return-void
.end method

.method public static b(Landroid/os/Bundle;)Landroidx/mediarouter/media/v;
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_9

    new-instance v1, Landroidx/mediarouter/media/v;

    invoke-direct {v1, p0, v0}, Landroidx/mediarouter/media/v;-><init>(Landroid/os/Bundle;Ljava/util/ArrayList;)V

    return-object v1

    :cond_9
    return-object v0
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    if-nez v0, :cond_1a

    iget-object v0, p0, Landroidx/mediarouter/media/v;->a:Landroid/os/Bundle;

    const-string v1, "controlCategories"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_16
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    :cond_1a
    return-void
.end method

.method public final c()Z
    .registers 2

    invoke-virtual {p0}, Landroidx/mediarouter/media/v;->a()V

    iget-object v0, p0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Landroidx/mediarouter/media/v;

    if-eqz v0, :cond_15

    check-cast p1, Landroidx/mediarouter/media/v;

    invoke-virtual {p0}, Landroidx/mediarouter/media/v;->a()V

    invoke-virtual {p1}, Landroidx/mediarouter/media/v;->a()V

    iget-object v0, p0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    iget-object p1, p1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    invoke-virtual {p0}, Landroidx/mediarouter/media/v;->a()V

    iget-object v0, p0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MediaRouteSelector{ controlCategories="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/mediarouter/media/v;->a()V

    iget-object v1, p0, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class androidx.mediarouter.media.v.a (androidx.mediarouter.media.v$a)
.class public final Landroidx/mediarouter/media/v$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/v;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Landroidx/mediarouter/media/v;->a()V

    iget-object v0, p1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    new-instance v0, Ljava/util/ArrayList;

    iget-object p1, p1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroidx/mediarouter/media/v$a;->a:Ljava/util/ArrayList;

    :cond_19
    return-void

    :cond_1a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "selector must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Ljava/util/Collection;)V
    .registers 4

    if-eqz p1, :cond_3c

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3b

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_33

    iget-object v1, p0, Landroidx/mediarouter/media/v$a;->a:Ljava/util/ArrayList;

    if-nez v1, :cond_25

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroidx/mediarouter/media/v$a;->a:Ljava/util/ArrayList;

    :cond_25
    iget-object v1, p0, Landroidx/mediarouter/media/v$a;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    iget-object v1, p0, Landroidx/mediarouter/media/v$a;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_33
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "category must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3b
    return-void

    :cond_3c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "categories must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Landroidx/mediarouter/media/v;)V
    .registers 3

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroidx/mediarouter/media/v;->a()V

    iget-object p1, p1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v$a;->a(Ljava/util/Collection;)V

    return-void

    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "selector must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c()Landroidx/mediarouter/media/v;
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/v$a;->a:Ljava/util/ArrayList;

    if-nez v0, :cond_7

    sget-object v0, Landroidx/mediarouter/media/v;->c:Landroidx/mediarouter/media/v;

    return-object v0

    :cond_7
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "controlCategories"

    iget-object v2, p0, Landroidx/mediarouter/media/v$a;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v1, Landroidx/mediarouter/media/v;

    iget-object v2, p0, Landroidx/mediarouter/media/v$a;->a:Ljava/util/ArrayList;

    invoke-direct {v1, v0, v2}, Landroidx/mediarouter/media/v;-><init>(Landroid/os/Bundle;Ljava/util/ArrayList;)V

    return-object v1
.end method
