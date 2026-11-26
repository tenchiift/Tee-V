###### Class c5.d (c5.d)
.class public final Lc5/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/media/AudioManager;

.field public final b:Lc5/d$a;

.field public c:Lc5/n1$b;

.field public d:I

.field public e:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lc5/n1$b;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lc5/d;->e:F

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lc5/d;->a:Landroid/media/AudioManager;

    iput-object p3, p0, Lc5/d;->c:Lc5/n1$b;

    new-instance p1, Lc5/d$a;

    invoke-direct {p1, p0, p2}, Lc5/d$a;-><init>(Lc5/d;Landroid/os/Handler;)V

    iput-object p1, p0, Lc5/d;->b:Lc5/d$a;

    const/4 p1, 0x0

    iput p1, p0, Lc5/d;->d:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget v0, p0, Lc5/d;->d:I

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_c

    goto :goto_13

    :cond_c
    iget-object v0, p0, Lc5/d;->b:Lc5/d$a;

    iget-object v1, p0, Lc5/d;->a:Landroid/media/AudioManager;

    invoke-virtual {v1, v0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    :goto_13
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc5/d;->c(I)V

    return-void
.end method

.method public final b(I)V
    .registers 5

    iget-object v0, p0, Lc5/d;->c:Lc5/n1$b;

    if-eqz v0, :cond_13

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    invoke-virtual {v0}, Lc5/n1;->B()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    if-eq p1, v2, :cond_10

    const/4 v2, 0x2

    :cond_10
    invoke-virtual {v0, p1, v2, v1}, Lc5/n1;->h0(IIZ)V

    :cond_13
    return-void
.end method

.method public final c(I)V
    .registers 5

    iget v0, p0, Lc5/d;->d:I

    if-ne v0, p1, :cond_5

    goto :goto_30

    :cond_5
    iput p1, p0, Lc5/d;->d:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_e

    const p1, 0x3e4ccccd    # 0.2f

    goto :goto_10

    :cond_e
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_10
    iget v0, p0, Lc5/d;->e:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_17

    goto :goto_30

    :cond_17
    iput p1, p0, Lc5/d;->e:F

    iget-object p1, p0, Lc5/d;->c:Lc5/n1$b;

    if-eqz p1, :cond_30

    iget-object p1, p1, Lc5/n1$b;->a:Lc5/n1;

    iget v0, p1, Lc5/n1;->D:F

    iget-object v1, p1, Lc5/n1;->n:Lc5/d;

    iget v1, v1, Lc5/d;->e:F

    mul-float v0, v0, v1

    const/4 v1, 0x2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {p1, v2, v1, v0}, Lc5/n1;->Z(IILjava/lang/Object;)V

    :cond_30
    :goto_30
    return-void
.end method

.method public final d(IZ)I
    .registers 3

    invoke-virtual {p0}, Lc5/d;->a()V

    if-eqz p2, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, -0x1

    return p1
.end method

###### Class c5.d.a (c5.d$a)
.class public final Lc5/d$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/os/Handler;

.field public final synthetic b:Lc5/d;


# direct methods
.method public constructor <init>(Lc5/d;Landroid/os/Handler;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/d$a;->b:Lc5/d;

    iput-object p2, p0, Lc5/d$a;->a:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final onAudioFocusChange(I)V
    .registers 3

    new-instance v0, Lc5/c;

    invoke-direct {v0, p0, p1}, Lc5/c;-><init>(Lc5/d$a;I)V

    iget-object p1, p0, Lc5/d$a;->a:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class c5.c (c5.c)
.class public final synthetic Lc5/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lc5/d$a;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lc5/d$a;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/c;->a:Lc5/d$a;

    iput p2, p0, Lc5/c;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lc5/c;->a:Lc5/d$a;

    iget-object v0, v0, Lc5/d$a;->b:Lc5/d;

    const/4 v1, -0x3

    iget v2, p0, Lc5/c;->b:I

    const/4 v3, -0x2

    if-eq v2, v1, :cond_28

    if-eq v2, v3, :cond_28

    const/4 v1, -0x1

    if-eq v2, v1, :cond_21

    const/4 v1, 0x1

    if-eq v2, v1, :cond_1a

    const-string v0, "AudioFocusManager"

    const-string v1, "Unknown focus change type: "

    invoke-static {v2, v1, v0}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1a
    invoke-virtual {v0, v1}, Lc5/d;->c(I)V

    invoke-virtual {v0, v1}, Lc5/d;->b(I)V

    return-void

    :cond_21
    invoke-virtual {v0, v1}, Lc5/d;->b(I)V

    invoke-virtual {v0}, Lc5/d;->a()V

    return-void

    :cond_28
    if-eq v2, v3, :cond_2f

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lc5/d;->c(I)V

    return-void

    :cond_2f
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/d;->b(I)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lc5/d;->c(I)V

    return-void
.end method
