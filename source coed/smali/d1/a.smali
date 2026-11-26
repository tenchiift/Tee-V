###### Class d1.a (d1.a)
.class public final Ld1/a;
.super Ljava/lang/Object;


# static fields
.field public static final i:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ld1/a;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Lv/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/g<",
            "Ld1/a$b;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ld1/a$b;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ld1/a$a;

.field public final d:Landroidx/mediarouter/media/b0;

.field public final e:Ld1/a$d;

.field public f:Z

.field public g:F

.field public h:Ld1/a$c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Ld1/a;->i:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>(Ld1/a$d;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv/g;

    invoke-direct {v0}, Lv/g;-><init>()V

    iput-object v0, p0, Ld1/a;->a:Lv/g;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ld1/a;->b:Ljava/util/ArrayList;

    new-instance v0, Ld1/a$a;

    invoke-direct {v0, p0}, Ld1/a$a;-><init>(Ld1/a;)V

    iput-object v0, p0, Ld1/a;->c:Ld1/a$a;

    new-instance v0, Landroidx/mediarouter/media/b0;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Landroidx/mediarouter/media/b0;-><init>(Ljava/lang/Object;I)V

    iput-object v0, p0, Ld1/a;->d:Landroidx/mediarouter/media/b0;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ld1/a;->f:Z

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ld1/a;->g:F

    iput-object p1, p0, Ld1/a;->e:Ld1/a$d;

    return-void
.end method


# virtual methods
.method public final a(Ld1/e;)V
    .registers 6

    iget-object v0, p0, Ld1/a;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_3d

    iget-object v1, p0, Ld1/a;->e:Ld1/a$d;

    iget-object v1, v1, Ld1/a$d;->a:Landroid/view/Choreographer;

    new-instance v2, Ld1/c;

    iget-object v3, p0, Ld1/a;->d:Landroidx/mediarouter/media/b0;

    invoke-direct {v2, v3}, Ld1/c;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_3d

    invoke-static {}, Landroid/animation/ValueAnimator;->getDurationScale()F

    move-result v1

    iput v1, p0, Ld1/a;->g:F

    iget-object v1, p0, Ld1/a;->h:Ld1/a$c;

    if-nez v1, :cond_2d

    new-instance v1, Ld1/a$c;

    invoke-direct {v1, p0}, Ld1/a$c;-><init>(Ld1/a;)V

    iput-object v1, p0, Ld1/a;->h:Ld1/a$c;

    :cond_2d
    iget-object v1, p0, Ld1/a;->h:Ld1/a$c;

    iget-object v2, v1, Ld1/a$c;->a:Ld1/b;

    if-nez v2, :cond_3d

    new-instance v2, Ld1/b;

    invoke-direct {v2, v1}, Ld1/b;-><init>(Ld1/a$c;)V

    iput-object v2, v1, Ld1/a$c;->a:Ld1/b;

    invoke-static {v2}, Landroid/animation/ValueAnimator;->registerDurationScaleChangeListener(Landroid/animation/ValueAnimator$DurationScaleChangeListener;)Z

    :cond_3d
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_46

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_46
    return-void
.end method

###### Class d1.a.C0207a (d1.a$a)
.class public final Ld1/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Ld1/a;


# direct methods
.method public constructor <init>(Ld1/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld1/a$a;->a:Ld1/a;

    return-void
.end method

###### Class d1.a.b (d1.a$b)
.class public interface abstract Ld1/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(J)Z
.end method

###### Class d1.a.c (d1.a$c)
.class public final Ld1/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public a:Ld1/b;

.field public final synthetic b:Ld1/a;


# direct methods
.method public constructor <init>(Ld1/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld1/a$c;->b:Ld1/a;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    iget-object v0, p0, Ld1/a$c;->a:Ld1/b;

    invoke-static {v0}, Landroid/animation/ValueAnimator;->unregisterDurationScaleChangeListener(Landroid/animation/ValueAnimator$DurationScaleChangeListener;)Z

    move-result v0

    const/4 v1, 0x0

    iput-object v1, p0, Ld1/a$c;->a:Ld1/b;

    return v0
.end method

###### Class d1.a.d (d1.a$d)
.class public final Ld1/a$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Landroid/view/Choreographer;

.field public final b:Landroid/os/Looper;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    iput-object v0, p0, Ld1/a$d;->a:Landroid/view/Choreographer;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Ld1/a$d;->b:Landroid/os/Looper;

    return-void
.end method

###### Class d1.b (d1.b)
.class public final synthetic Ld1/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$DurationScaleChangeListener;


# instance fields
.field public final synthetic a:Ld1/a$c;


# direct methods
.method public synthetic constructor <init>(Ld1/a$c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld1/b;->a:Ld1/a$c;

    return-void
.end method


# virtual methods
.method public final onChanged(F)V
    .registers 3

    iget-object v0, p0, Ld1/b;->a:Ld1/a$c;

    iget-object v0, v0, Ld1/a$c;->b:Ld1/a;

    iput p1, v0, Ld1/a;->g:F

    return-void
.end method
