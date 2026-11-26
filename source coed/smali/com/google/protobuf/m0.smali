###### Class com.google.protobuf.m0 (com.google.protobuf.m0)
.class public final Lcom/google/protobuf/m0;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lcom/google/protobuf/m0;


# instance fields
.field public final a:Lcom/google/protobuf/x;

.field public final b:Lj$/util/concurrent/ConcurrentHashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/protobuf/m0;

    invoke-direct {v0}, Lcom/google/protobuf/m0;-><init>()V

    sput-object v0, Lcom/google/protobuf/m0;->c:Lcom/google/protobuf/m0;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/google/protobuf/m0;->b:Lj$/util/concurrent/ConcurrentHashMap;

    new-instance v0, Lcom/google/protobuf/x;

    invoke-direct {v0}, Lcom/google/protobuf/x;-><init>()V

    iput-object v0, p0, Lcom/google/protobuf/m0;->a:Lcom/google/protobuf/x;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;)Lcom/google/protobuf/r0;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcom/google/protobuf/r0<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "messageType"

    invoke-static {p1, v0}, Lcom/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/google/protobuf/m0;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/protobuf/r0;

    if-nez v2, :cond_e1

    iget-object v2, p0, Lcom/google/protobuf/m0;->a:Lcom/google/protobuf/x;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    const-class v3, Lcom/google/protobuf/GeneratedMessageLite;

    invoke-virtual {v3, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-nez v4, :cond_31

    sget-object v4, Lcom/google/protobuf/s0;->a:Ljava/lang/Class;

    if-eqz v4, :cond_31

    invoke-virtual {v4, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_29

    goto :goto_31

    :cond_29
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Message classes must extend GeneratedMessageV3 or GeneratedMessageLite"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    :goto_31
    iget-object v2, v2, Lcom/google/protobuf/x;->a:Lcom/google/protobuf/c0;

    invoke-interface {v2, p1}, Lcom/google/protobuf/c0;->a(Ljava/lang/Class;)Lcom/google/protobuf/b0;

    move-result-object v4

    invoke-interface {v4}, Lcom/google/protobuf/b0;->a()Z

    move-result v2

    const-string v5, "Protobuf runtime is not correctly loaded."

    if-eqz v2, :cond_6a

    invoke-virtual {v3, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_54

    sget-object v2, Lcom/google/protobuf/s0;->c:Lcom/google/protobuf/w0;

    sget-object v3, Lcom/google/protobuf/l;->a:Lcom/google/protobuf/k;

    invoke-interface {v4}, Lcom/google/protobuf/b0;->b()Lcom/google/protobuf/MessageLite;

    move-result-object v4

    new-instance v5, Lcom/google/protobuf/f0;

    invoke-direct {v5, v2, v3, v4}, Lcom/google/protobuf/f0;-><init>(Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/MessageLite;)V

    goto/16 :goto_cf

    :cond_54
    sget-object v2, Lcom/google/protobuf/s0;->b:Lcom/google/protobuf/v0;

    sget-object v3, Lcom/google/protobuf/l;->b:Lcom/google/protobuf/j;

    if-eqz v3, :cond_64

    invoke-interface {v4}, Lcom/google/protobuf/b0;->b()Lcom/google/protobuf/MessageLite;

    move-result-object v4

    new-instance v5, Lcom/google/protobuf/f0;

    invoke-direct {v5, v2, v3, v4}, Lcom/google/protobuf/f0;-><init>(Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/MessageLite;)V

    goto :goto_cf

    :cond_64
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6a
    invoke-virtual {v3, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_9c

    sget-object v2, Lcom/google/protobuf/x$b;->a:[I

    invoke-interface {v4}, Lcom/google/protobuf/b0;->getSyntax()Lcom/google/protobuf/ProtoSyntax;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v2, v2, v5

    if-eq v2, v3, :cond_8e

    sget-object v5, Lcom/google/protobuf/i0;->b:Lcom/google/protobuf/h0;

    sget-object v6, Lcom/google/protobuf/v;->b:Lcom/google/protobuf/v$b;

    sget-object v7, Lcom/google/protobuf/s0;->c:Lcom/google/protobuf/w0;

    sget-object v8, Lcom/google/protobuf/l;->a:Lcom/google/protobuf/k;

    sget-object v9, Lcom/google/protobuf/a0;->b:Lcom/google/protobuf/z;

    invoke-static/range {v4 .. v9}, Lcom/google/protobuf/e0;->A(Lcom/google/protobuf/b0;Lcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)Lcom/google/protobuf/e0;

    move-result-object v5

    goto :goto_cf

    :cond_8e
    sget-object v5, Lcom/google/protobuf/i0;->b:Lcom/google/protobuf/h0;

    sget-object v6, Lcom/google/protobuf/v;->b:Lcom/google/protobuf/v$b;

    sget-object v7, Lcom/google/protobuf/s0;->c:Lcom/google/protobuf/w0;

    const/4 v8, 0x0

    sget-object v9, Lcom/google/protobuf/a0;->b:Lcom/google/protobuf/z;

    invoke-static/range {v4 .. v9}, Lcom/google/protobuf/e0;->A(Lcom/google/protobuf/b0;Lcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)Lcom/google/protobuf/e0;

    move-result-object v5

    goto :goto_cf

    :cond_9c
    sget-object v2, Lcom/google/protobuf/x$b;->a:[I

    invoke-interface {v4}, Lcom/google/protobuf/b0;->getSyntax()Lcom/google/protobuf/ProtoSyntax;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    aget v2, v2, v6

    if-eq v2, v3, :cond_c2

    move-object v2, v5

    sget-object v5, Lcom/google/protobuf/i0;->a:Lcom/google/protobuf/g0;

    sget-object v6, Lcom/google/protobuf/v;->a:Lcom/google/protobuf/v$a;

    sget-object v7, Lcom/google/protobuf/s0;->b:Lcom/google/protobuf/v0;

    sget-object v8, Lcom/google/protobuf/l;->b:Lcom/google/protobuf/j;

    if-eqz v8, :cond_bc

    sget-object v9, Lcom/google/protobuf/a0;->a:Lcom/google/protobuf/y;

    invoke-static/range {v4 .. v9}, Lcom/google/protobuf/e0;->A(Lcom/google/protobuf/b0;Lcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)Lcom/google/protobuf/e0;

    move-result-object v5

    goto :goto_cf

    :cond_bc
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_c2
    sget-object v5, Lcom/google/protobuf/i0;->a:Lcom/google/protobuf/g0;

    sget-object v6, Lcom/google/protobuf/v;->a:Lcom/google/protobuf/v$a;

    sget-object v7, Lcom/google/protobuf/s0;->b:Lcom/google/protobuf/v0;

    const/4 v8, 0x0

    sget-object v9, Lcom/google/protobuf/a0;->a:Lcom/google/protobuf/y;

    invoke-static/range {v4 .. v9}, Lcom/google/protobuf/e0;->A(Lcom/google/protobuf/b0;Lcom/google/protobuf/g0;Lcom/google/protobuf/v;Lcom/google/protobuf/v0;Lcom/google/protobuf/j;Lcom/google/protobuf/y;)Lcom/google/protobuf/e0;

    move-result-object v5

    :goto_cf
    invoke-static {p1, v0}, Lcom/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    const-string v0, "schema"

    invoke-static {v5, v0}, Lcom/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    invoke-virtual {v1, p1, v5}, Lj$/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/protobuf/r0;

    if-eqz p1, :cond_e0

    return-object p1

    :cond_e0
    return-object v5

    :cond_e1
    return-object v2
.end method
