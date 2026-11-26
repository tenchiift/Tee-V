###### Class x5.c (x5.c)
.class public interface abstract Lx5/c;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a()Landroid/media/MediaFormat;
.end method

.method public abstract b(I)V
.end method

.method public abstract c(I)Ljava/nio/ByteBuffer;
.end method

.method public abstract d(Landroid/view/Surface;)V
.end method

.method public abstract e(Le7/e$b;Landroid/os/Handler;)V
.end method

.method public abstract f(ILf5/c;J)V
.end method

.method public abstract flush()V
.end method

.method public abstract g(Landroid/os/Bundle;)V
.end method

.method public abstract h(JIII)V
.end method

.method public abstract i(IJ)V
.end method

.method public abstract j()I
.end method

.method public abstract k(Landroid/media/MediaCodec$BufferInfo;)I
.end method

.method public abstract l(IZ)V
.end method

.method public abstract m(I)Ljava/nio/ByteBuffer;
.end method

.method public abstract release()V
.end method

###### Class x5.c.a (x5.c$a)
.class public final Lx5/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lx5/e;

.field public final b:Landroid/media/MediaFormat;

.field public final c:Landroid/view/Surface;

.field public final d:Landroid/media/MediaCrypto;


# direct methods
.method public constructor <init>(Lx5/e;Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx5/c$a;->a:Lx5/e;

    iput-object p2, p0, Lx5/c$a;->b:Landroid/media/MediaFormat;

    iput-object p3, p0, Lx5/c$a;->c:Landroid/view/Surface;

    iput-object p4, p0, Lx5/c$a;->d:Landroid/media/MediaCrypto;

    return-void
.end method

###### Class x5.c.b (x5.c$b)
.class public interface abstract Lx5/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# static fields
.field public static final a:Lx5/k$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lx5/k$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lx5/c$b;->a:Lx5/k$a;

    return-void
.end method
