###### Class qa.b (qa.b)
.class public final Lqa/b;
.super Lqa/d;


# static fields
.field public static final d:Lqa/b;
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "StaticFieldLeak"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lqa/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lqa/b;->d:Lqa/b;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 8

    sget-object v0, Lqa/c;->c:Lqa/c;

    iget-object v0, v0, Lqa/c;->a:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Loa/l;

    iget-object v1, v1, Loa/l;->e:Lsa/a;

    iget-object v2, v1, Lsa/a;->b:Lwa/b;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_c

    if-eqz p1, :cond_27

    const-string v2, "foregrounded"

    goto :goto_29

    :cond_27
    const-string v2, "backgrounded"

    :goto_29
    invoke-virtual {v1}, Lsa/a;->f()Landroid/webkit/WebView;

    move-result-object v3

    iget-object v1, v1, Lsa/a;->a:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x1

    aput-object v1, v4, v2

    const-string v1, "setState"

    sget-object v2, Lqa/g;->a:Lqa/g;

    invoke-virtual {v2, v3, v1, v4}, Lqa/g;->a(Landroid/webkit/WebView;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_c

    :cond_40
    return-void
.end method

.method public final b()Z
    .registers 3

    sget-object v0, Lqa/c;->c:Lqa/c;

    iget-object v0, v0, Lqa/c;->b:Ljava/util/ArrayList;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Loa/l;

    iget-object v1, v1, Loa/l;->d:Lwa/a;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Landroid/view/View;->hasWindowFocus()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_2a
    const/4 v0, 0x0

    return v0
.end method
