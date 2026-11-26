###### Class androidx.work.OverwritingInputMerger (androidx.work.OverwritingInputMerger)
.class public final Landroidx/work/OverwritingInputMerger;
.super Lk2/h;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lk2/h;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)Landroidx/work/b;
    .registers 7

    new-instance v0, Landroidx/work/b$a;

    invoke-direct {v0}, Landroidx/work/b$a;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_23

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/work/b;

    iget-object v4, v4, Landroidx/work/b;->a:Ljava/util/HashMap;

    invoke-static {v4}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    goto :goto_f

    :cond_23
    invoke-virtual {v0, v1}, Landroidx/work/b$a;->a(Ljava/util/Map;)V

    new-instance p1, Landroidx/work/b;

    iget-object v0, v0, Landroidx/work/b$a;->a:Ljava/util/HashMap;

    invoke-direct {p1, v0}, Landroidx/work/b;-><init>(Ljava/util/HashMap;)V

    invoke-static {p1}, Landroidx/work/b;->d(Landroidx/work/b;)[B

    return-object p1
.end method
