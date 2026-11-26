###### Class com.google.android.gms.internal.cast.u6 (com.google.android.gms.internal.cast.u6)
.class public final Lcom/google/android/gms/internal/cast/u6;
.super Lcom/google/android/gms/internal/cast/w6;


# static fields
.field public static final c:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/cast/u6;->c:Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;J)V
    .registers 7

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p1, p2, p3}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    instance-of v1, v0, Lcom/google/android/gms/internal/cast/t6;

    if-eqz v1, :cond_13

    check-cast v0, Lcom/google/android/gms/internal/cast/t6;

    invoke-interface {v0}, Lcom/google/android/gms/internal/cast/t6;->p()Lcom/google/android/gms/internal/cast/t6;

    move-result-object v0

    goto :goto_38

    :cond_13
    sget-object v1, Lcom/google/android/gms/internal/cast/u6;->c:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_33

    :cond_20
    instance-of v1, v0, Lcom/google/android/gms/internal/cast/p7;

    if-eqz v1, :cond_34

    instance-of v1, v0, Lcom/google/android/gms/internal/cast/o6;

    if-eqz v1, :cond_34

    check-cast v0, Lcom/google/android/gms/internal/cast/o6;

    invoke-interface {v0}, Lcom/google/android/gms/internal/cast/o6;->zzc()Z

    move-result p1

    if-eqz p1, :cond_33

    invoke-interface {v0}, Lcom/google/android/gms/internal/cast/o6;->a0()V

    :cond_33
    :goto_33
    return-void

    :cond_34
    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    :goto_38
    invoke-static {p2, p3, p1, v0}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public final b(JLjava/lang/Object;Ljava/lang/Object;)V
    .registers 9

    sget-object v0, Lcom/google/android/gms/internal/cast/p8;->c:Lcom/google/android/gms/internal/cast/o8;

    invoke-virtual {v0, p4, p1, p2}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, p3, p1, p2}, Lcom/google/android/gms/internal/cast/o8;->m(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3a

    instance-of v2, v0, Lcom/google/android/gms/internal/cast/t6;

    if-eqz v2, :cond_22

    new-instance v0, Lcom/google/android/gms/internal/cast/s6;

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cast/s6;-><init>(I)V

    goto :goto_36

    :cond_22
    instance-of v2, v0, Lcom/google/android/gms/internal/cast/p7;

    if-eqz v2, :cond_31

    instance-of v2, v0, Lcom/google/android/gms/internal/cast/o6;

    if-eqz v2, :cond_31

    check-cast v0, Lcom/google/android/gms/internal/cast/o6;

    invoke-interface {v0, v1}, Lcom/google/android/gms/internal/cast/o6;->c(I)Lcom/google/android/gms/internal/cast/o6;

    move-result-object v0

    goto :goto_36

    :cond_31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    :goto_36
    invoke-static {p1, p2, p3, v0}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_92

    :cond_3a
    sget-object v2, Lcom/google/android/gms/internal/cast/u6;->c:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_58

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v3, v1

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {p1, p2, p3, v2}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    :goto_56
    move-object v0, v2

    goto :goto_92

    :cond_58
    instance-of v2, v0, Lcom/google/android/gms/internal/cast/k8;

    if-eqz v2, :cond_75

    new-instance v2, Lcom/google/android/gms/internal/cast/s6;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v3, v1

    invoke-direct {v2, v3}, Lcom/google/android/gms/internal/cast/s6;-><init>(I)V

    check-cast v0, Lcom/google/android/gms/internal/cast/k8;

    iget-object v1, v2, Lcom/google/android/gms/internal/cast/s6;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v2, v1, v0}, Lcom/google/android/gms/internal/cast/s6;->addAll(ILjava/util/Collection;)Z

    invoke-static {p1, p2, p3, v2}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_56

    :cond_75
    instance-of v2, v0, Lcom/google/android/gms/internal/cast/p7;

    if-eqz v2, :cond_92

    instance-of v2, v0, Lcom/google/android/gms/internal/cast/o6;

    if-eqz v2, :cond_92

    move-object v2, v0

    check-cast v2, Lcom/google/android/gms/internal/cast/o6;

    invoke-interface {v2}, Lcom/google/android/gms/internal/cast/o6;->zzc()Z

    move-result v3

    if-nez v3, :cond_92

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v1

    invoke-interface {v2, v0}, Lcom/google/android/gms/internal/cast/o6;->c(I)Lcom/google/android/gms/internal/cast/o6;

    move-result-object v0

    invoke-static {p1, p2, p3, v0}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    :cond_92
    :goto_92
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    if-lez v1, :cond_a1

    if-lez v2, :cond_a1

    invoke-interface {v0, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_a1
    if-gtz v1, :cond_a4

    goto :goto_a5

    :cond_a4
    move-object p4, v0

    :goto_a5
    invoke-static {p1, p2, p3, p4}, Lcom/google/android/gms/internal/cast/p8;->h(JLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
