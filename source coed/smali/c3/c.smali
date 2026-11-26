###### Class c3.c (c3.c)
.class public final Lc3/c;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h;


# instance fields
.field public final a:Ljava/nio/ByteBuffer;

.field public final b:Lh3/l;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;Lh3/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc3/c;->a:Ljava/nio/ByteBuffer;

    iput-object p2, p0, Lc3/c;->b:Lh3/l;

    return-void
.end method


# virtual methods
.method public final a(Lgc/d;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lc3/g;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object p1, p0, Lc3/c;->a:Ljava/nio/ByteBuffer;

    const/4 v0, 0x0

    :try_start_3
    new-instance v1, Lvd/e;

    invoke-direct {v1}, Lvd/e;-><init>()V

    invoke-virtual {v1, p1}, Lvd/e;->write(Ljava/nio/ByteBuffer;)I
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_26

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    new-instance p1, Lc3/m;

    iget-object v0, p0, Lc3/c;->b:Lh3/l;

    iget-object v0, v0, Lh3/l;->a:Landroid/content/Context;

    new-instance v2, Lz2/t;

    new-instance v3, Lrh/v;

    const/4 v4, 0x1

    invoke-direct {v3, v0, v4}, Lrh/v;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    invoke-direct {v2, v1, v3, v0}, Lz2/t;-><init>(Lvd/g;Lpc/a;Lz2/r$a;)V

    sget-object v1, Lz2/d;->b:Lz2/d;

    invoke-direct {p1, v2, v0, v1}, Lc3/m;-><init>(Lz2/r;Ljava/lang/String;Lz2/d;)V

    return-object p1

    :catchall_26
    move-exception v1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    throw v1
.end method

###### Class c3.c.a (c3.c$a)
.class public final Lc3/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc3/h$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc3/h$a<",
        "Ljava/nio/ByteBuffer;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Lc3/h;
    .registers 4

    check-cast p1, Ljava/nio/ByteBuffer;

    new-instance v0, Lc3/c;

    invoke-direct {v0, p1, p2}, Lc3/c;-><init>(Ljava/nio/ByteBuffer;Lh3/l;)V

    return-object v0
.end method
