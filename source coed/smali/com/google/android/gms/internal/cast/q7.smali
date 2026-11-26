###### Class com.google.android.gms.internal.cast.q7 (com.google.android.gms.internal.cast.q7)
.class public final Lcom/google/android/gms/internal/cast/q7;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lcom/google/android/gms/internal/cast/q7;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/a7;

.field public final b:Lj$/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/android/gms/internal/cast/q7;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/q7;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/q7;->c:Lcom/google/android/gms/internal/cast/q7;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/q7;->b:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v0, Lcom/google/android/gms/internal/cast/a7;

    invoke-direct {v0}, Lcom/google/android/gms/internal/cast/a7;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/q7;->a:Lcom/google/android/gms/internal/cast/a7;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/t7;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcom/google/android/gms/internal/cast/t7<",
            "TT;>;"
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    if-eqz p1, :cond_c6

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/q7;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/t7;

    if-nez v1, :cond_c5

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/q7;->a:Lcom/google/android/gms/internal/cast/a7;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    const-class v2, Lcom/google/android/gms/internal/cast/i6;

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-nez v3, :cond_30

    sget-object v3, Lcom/google/android/gms/internal/cast/u7;->a:Ljava/lang/Class;

    if-eqz v3, :cond_30

    invoke-virtual {v3, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_28

    goto :goto_30

    :cond_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Message classes must extend GeneratedMessage or GeneratedMessageLite"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_30
    :goto_30
    iget-object v1, v1, Lcom/google/android/gms/internal/cast/a7;->a:Lcom/google/android/gms/internal/cast/z6;

    invoke-virtual {v1, p1}, Lcom/google/android/gms/internal/cast/z6;->a(Ljava/lang/Class;)Lcom/google/android/gms/internal/cast/g7;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/android/gms/internal/cast/g7;->a0()Z

    move-result v3

    const-string v4, "Protobuf runtime is not correctly loaded."

    if-eqz v3, :cond_68

    invoke-virtual {v2, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_52

    sget-object v2, Lcom/google/android/gms/internal/cast/u7;->d:Lcom/google/android/gms/internal/cast/h8;

    sget-object v3, Lcom/google/android/gms/internal/cast/b6;->a:Lcom/google/android/gms/internal/cast/a6;

    invoke-interface {v1}, Lcom/google/android/gms/internal/cast/g7;->b0()Lcom/google/android/gms/internal/cast/i7;

    move-result-object v1

    new-instance v4, Lcom/google/android/gms/internal/cast/m7;

    invoke-direct {v4, v2, v3, v1}, Lcom/google/android/gms/internal/cast/m7;-><init>(Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/i7;)V

    goto :goto_bb

    :cond_52
    sget-object v2, Lcom/google/android/gms/internal/cast/u7;->b:Lcom/google/android/gms/internal/cast/f8;

    sget-object v3, Lcom/google/android/gms/internal/cast/b6;->b:Lcom/google/android/gms/internal/cast/z5;

    if-eqz v3, :cond_62

    invoke-interface {v1}, Lcom/google/android/gms/internal/cast/g7;->b0()Lcom/google/android/gms/internal/cast/i7;

    move-result-object v1

    new-instance v4, Lcom/google/android/gms/internal/cast/m7;

    invoke-direct {v4, v2, v3, v1}, Lcom/google/android/gms/internal/cast/m7;-><init>(Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/i7;)V

    goto :goto_bb

    :cond_62
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_68
    invoke-virtual {v2, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    const/4 v3, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_92

    invoke-interface {v1}, Lcom/google/android/gms/internal/cast/g7;->zzc()I

    move-result v2

    if-ne v2, v5, :cond_85

    sget v2, Lcom/google/android/gms/internal/cast/o7;->a:I

    sget-object v2, Lcom/google/android/gms/internal/cast/w6;->b:Lcom/google/android/gms/internal/cast/v6;

    sget-object v3, Lcom/google/android/gms/internal/cast/u7;->d:Lcom/google/android/gms/internal/cast/h8;

    sget-object v4, Lcom/google/android/gms/internal/cast/b6;->a:Lcom/google/android/gms/internal/cast/a6;

    sget-object v5, Lcom/google/android/gms/internal/cast/f7;->b:Lcom/google/android/gms/internal/cast/d7;

    invoke-static {v1, v2, v3, v4, v5}, Lcom/google/android/gms/internal/cast/l7;->l(Lcom/google/android/gms/internal/cast/g7;Lcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)Lcom/google/android/gms/internal/cast/l7;

    move-result-object v4

    goto :goto_bb

    :cond_85
    sget v2, Lcom/google/android/gms/internal/cast/o7;->a:I

    sget-object v2, Lcom/google/android/gms/internal/cast/w6;->b:Lcom/google/android/gms/internal/cast/v6;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->d:Lcom/google/android/gms/internal/cast/h8;

    sget-object v5, Lcom/google/android/gms/internal/cast/f7;->b:Lcom/google/android/gms/internal/cast/d7;

    invoke-static {v1, v2, v4, v3, v5}, Lcom/google/android/gms/internal/cast/l7;->l(Lcom/google/android/gms/internal/cast/g7;Lcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)Lcom/google/android/gms/internal/cast/l7;

    move-result-object v4

    goto :goto_bb

    :cond_92
    invoke-interface {v1}, Lcom/google/android/gms/internal/cast/g7;->zzc()I

    move-result v2

    if-ne v2, v5, :cond_af

    sget v2, Lcom/google/android/gms/internal/cast/o7;->a:I

    sget-object v2, Lcom/google/android/gms/internal/cast/w6;->a:Lcom/google/android/gms/internal/cast/u6;

    sget-object v3, Lcom/google/android/gms/internal/cast/u7;->b:Lcom/google/android/gms/internal/cast/f8;

    sget-object v5, Lcom/google/android/gms/internal/cast/b6;->b:Lcom/google/android/gms/internal/cast/z5;

    if-eqz v5, :cond_a9

    sget-object v4, Lcom/google/android/gms/internal/cast/f7;->a:Lcom/google/android/gms/internal/cast/d7;

    invoke-static {v1, v2, v3, v5, v4}, Lcom/google/android/gms/internal/cast/l7;->l(Lcom/google/android/gms/internal/cast/g7;Lcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)Lcom/google/android/gms/internal/cast/l7;

    move-result-object v4

    goto :goto_bb

    :cond_a9
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_af
    sget v2, Lcom/google/android/gms/internal/cast/o7;->a:I

    sget-object v2, Lcom/google/android/gms/internal/cast/w6;->a:Lcom/google/android/gms/internal/cast/u6;

    sget-object v4, Lcom/google/android/gms/internal/cast/u7;->c:Lcom/google/android/gms/internal/cast/f8;

    sget-object v5, Lcom/google/android/gms/internal/cast/f7;->a:Lcom/google/android/gms/internal/cast/d7;

    invoke-static {v1, v2, v4, v3, v5}, Lcom/google/android/gms/internal/cast/l7;->l(Lcom/google/android/gms/internal/cast/g7;Lcom/google/android/gms/internal/cast/w6;Lcom/google/android/gms/internal/cast/f8;Lcom/google/android/gms/internal/cast/z5;Lcom/google/android/gms/internal/cast/d7;)Lcom/google/android/gms/internal/cast/l7;

    move-result-object v4

    :goto_bb
    invoke-virtual {v0, p1, v4}, Lj$/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/internal/cast/t7;

    if-nez p1, :cond_c4

    return-object v4

    :cond_c4
    return-object p1

    :cond_c5
    return-object v1

    :cond_c6
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "messageType"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
