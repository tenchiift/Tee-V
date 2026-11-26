###### Class com.huawei.openalliance.ad.views.j (com.huawei.openalliance.ad.views.j)
.class public Lcom/huawei/openalliance/ad/views/j;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fg;
.implements Lcom/huawei/hms/ads/fh;
.implements Lcom/huawei/hms/ads/fk;
.implements Lcom/huawei/openalliance/ad/views/BaseVideoView$g;
.implements Lcom/huawei/openalliance/ad/views/e;


# static fields
.field private static final Z:Ljava/lang/String; = "j"


# instance fields
.field private B:Lcom/huawei/openalliance/ad/views/VideoView;

.field private C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

.field private D:Landroid/view/View;

.field private F:Landroid/widget/ImageView;

.field private L:Landroid/widget/ImageView;

.field private S:Landroid/widget/ImageView;

.field private a:Landroid/view/View;

.field private b:Landroid/view/View;

.field private c:Landroid/view/View;

.field private final d:Ljava/lang/String;

.field private final e:Ljava/lang/String;

.field private f:Z

.field private g:Z

.field private h:I

.field private i:Z

.field private j:Landroid/view/View$OnClickListener;

.field private k:Lcom/huawei/openalliance/ad/views/j$a;

.field private l:I

.field private m:Z

.field private n:Lcom/huawei/openalliance/ad/inter/data/u;

.field private o:I

.field private p:Ljava/lang/Runnable;

.field private q:Landroid/view/View$OnClickListener;

.field private r:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/VideoView;Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hPlT"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->d:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "aPT"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->e:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->g:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->m:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/j;->o:I

    new-instance v0, Lcom/huawei/openalliance/ad/views/j$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/j$1;-><init>(Lcom/huawei/openalliance/ad/views/j;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->p:Ljava/lang/Runnable;

    new-instance v0, Lcom/huawei/openalliance/ad/views/j$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/j$6;-><init>(Lcom/huawei/openalliance/ad/views/j;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->q:Landroid/view/View$OnClickListener;

    new-instance v0, Lcom/huawei/openalliance/ad/views/j$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/j$8;-><init>(Lcom/huawei/openalliance/ad/views/j;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->r:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/views/VideoView;)V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->o()V

    return-void
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->p()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/j;)Lcom/huawei/openalliance/ad/views/VideoView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    return-object p0
.end method

.method private Code(IZZ)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/j;->C()V

    const/4 v0, 0x0

    if-eqz p3, :cond_7

    const/4 p1, 0x0

    :cond_7
    iput p1, p0, Lcom/huawei/openalliance/ad/views/j;->h:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->d:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    if-eqz p1, :cond_2c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    if-eqz p1, :cond_2c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->V()I

    move-result p1

    if-eqz p1, :cond_2c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->V()I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/widget/ImageView;)V

    :cond_2c
    if-nez p2, :cond_34

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->f()V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->a(Z)V

    :cond_34
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->b:Landroid/view/View;

    if-eqz p1, :cond_3e

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_42

    :cond_3e
    const/4 p1, 0x1

    invoke-direct {p0, p1, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(ZZ)V

    :cond_42
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    if-eqz p1, :cond_49

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_49
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/j;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/j;->L(Z)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/j;ZZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/j;->Code(ZZ)V

    return-void
.end method

.method private Code(ZZ)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->a:Landroid/view/View;

    if-eqz p2, :cond_f

    if-eqz p1, :cond_8

    const/4 v1, 0x0

    goto :goto_a

    :cond_8
    const/16 v1, 0x8

    :goto_a
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;I)Z

    move-result v0

    goto :goto_13

    :cond_f
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;Z)Z

    move-result v0

    :goto_13
    if-eqz v0, :cond_1e

    if-eqz p1, :cond_1b

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/j;->c(Z)V

    return-void

    :cond_1b
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/j;->d(Z)V

    :cond_1e
    return-void
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->m()V

    return-void
.end method

.method private D(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->k:Lcom/huawei/openalliance/ad/views/j$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/views/j$a;->Code(Z)V

    :cond_7
    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/j;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/j;->o:I

    return p0
.end method

.method private I(Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->B()Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->F:Landroid/widget/ImageView;

    if-eqz p1, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->q:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_d
    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->n()V

    return-void
.end method

.method private L(Z)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "switchSound: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-nez v0, :cond_18

    goto :goto_31

    :cond_18
    if-eqz p1, :cond_1e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c()V

    goto :goto_21

    :cond_1e
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b()V

    :goto_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->d:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a()Z

    move-result p1

    if-eqz p1, :cond_31

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->r()V

    :cond_31
    :goto_31
    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/j;)Lcom/huawei/openalliance/ad/views/j$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/j;->k:Lcom/huawei/openalliance/ad/views/j$a;

    return-object p0
.end method

.method private V(Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->D()Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->c:Landroid/view/View;

    if-eqz p1, :cond_10

    new-instance v0, Lcom/huawei/openalliance/ad/views/j$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/j$3;-><init>(Lcom/huawei/openalliance/ad/views/j;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_10
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/j;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/j;->f:Z

    return p0
.end method

.method private Z(Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->Code()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    if-eqz v0, :cond_24

    new-instance v1, Lcom/huawei/openalliance/ad/views/j$7;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/j$7;-><init>(Lcom/huawei/openalliance/ad/views/j;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->V()I

    move-result v0

    if-lez v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->V()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/widget/ImageView;)V

    :cond_24
    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->e()V

    return-void
.end method

.method private a(Z)V
    .registers 3

    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->g:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    if-eqz v0, :cond_b

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->Code(Z)V

    :cond_b
    return-void
.end method

.method private b(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-nez p1, :cond_15

    iget p1, p0, Lcom/huawei/openalliance/ad/views/j;->l:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_15

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/j;->m:Z

    if-eqz p1, :cond_11

    goto :goto_15

    :cond_11
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->t()V

    return-void

    :cond_15
    :goto_15
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->s()V

    return-void
.end method

.method public static synthetic c()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    return-object v0
.end method

.method private c(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->k:Lcom/huawei/openalliance/ad/views/j$a;

    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/media/c;->V()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/views/j$a;->Code(ZI)V

    :cond_13
    return-void
.end method

.method private d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->C()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->D:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->L()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->a:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->F()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->b:Landroid/view/View;

    if-eqz v0, :cond_21

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->S()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    if-eqz v0, :cond_33

    new-instance v1, Lcom/huawei/openalliance/ad/views/j$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/j$2;-><init>(Lcom/huawei/openalliance/ad/views/j;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_33
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->I(Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->j()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->h()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->a(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/j;->F()V

    return-void
.end method

.method private d(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->k:Lcom/huawei/openalliance/ad/views/j$a;

    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/media/c;->V()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/views/j$a;->V(ZI)V

    :cond_13
    return-void
.end method

.method private e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->h()V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/j;->o:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_11

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->p()V

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v0

    if-nez v0, :cond_22

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->f()V

    :cond_22
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->V(Z)V

    return-void
.end method

.method private f()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    goto :goto_25

    :cond_5
    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    const-string v1, "showPreviewView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_25

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_25
    :goto_25
    return-void
.end method

.method private g()V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    const-string v1, "hidePreviewView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    const/16 v1, 0x8

    const/16 v2, 0x12c

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;III)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_1d

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_1d
    return-void
.end method

.method private h()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->b:Landroid/view/View;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    return-void
.end method

.method private i()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->b:Landroid/view/View;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    return-void
.end method

.method private j()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->k()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->Z(Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->V(Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/j;->o:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_16

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->l()V

    :cond_16
    return-void
.end method

.method private k()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_25

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fk;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fg;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/hms/ads/fh;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Lcom/huawei/openalliance/ad/views/e;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setSurfaceListener(Lcom/huawei/openalliance/ad/views/BaseVideoView$g;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/j$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/j$4;-><init>(Lcom/huawei/openalliance/ad/views/j;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_25
    return-void
.end method

.method private l()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    if-eqz v0, :cond_c

    new-instance v1, Lcom/huawei/openalliance/ad/views/j$5;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/j$5;-><init>(Lcom/huawei/openalliance/ad/views/j;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    return-void
.end method

.method private m()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a()Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->d:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L()V

    return-void

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/al;->Z(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/huawei/hms/ads/nativead/R$string;->hiad_network_no_available:I

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_3a
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->m:Z

    if-nez v0, :cond_62

    iget v0, p0, Lcom/huawei/openalliance/ad/views/j;->l:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_62

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/al;->I(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_62

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    const-string v1, "non wifi, show alert"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->i()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->q()V

    return-void

    :cond_62
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/views/j;->V(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->r()V

    return-void
.end method

.method private n()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->j:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    invoke-interface {v0, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_9
    return-void
.end method

.method private o()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->j:Landroid/view/View$OnClickListener;

    if-eqz v1, :cond_b

    invoke-interface {v1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_b
    return-void
.end method

.method private p()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->j:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-interface {v0, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_d
    return-void
.end method

.method private q()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/huawei/openalliance/ad/views/j;->Code(ZZ)V

    return-void
.end method

.method private r()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->d:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->r:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->d:Ljava/lang/String;

    const-wide/16 v2, 0xbb8

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private s()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-nez v0, :cond_5

    goto :goto_2f

    :cond_5
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->h()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/media/c;->Code()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->f()V

    :cond_17
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->f:Z

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->i:Z

    if-nez v0, :cond_24

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->V(Z)V

    return-void

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/j;->F()V

    :cond_2f
    :goto_2f
    return-void
.end method

.method private t()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->B:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a()Z

    move-result v0

    if-eqz v0, :cond_30

    :cond_18
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->m:Z

    if-nez v0, :cond_30

    iget v0, p0, Lcom/huawei/openalliance/ad/views/j;->l:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_30

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->b:Landroid/view/View;

    if-eqz v0, :cond_30

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->i()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->q()V

    :cond_30
    return-void
.end method

.method private u()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->getCurrentState()Lcom/huawei/openalliance/ad/media/c;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/media/e;->B:Lcom/huawei/openalliance/ad/media/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/media/c;->Code(Lcom/huawei/openalliance/ad/media/e;)Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a()Z

    move-result v0

    if-eqz v0, :cond_1d

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L()V

    :cond_1d
    return-void
.end method


# virtual methods
.method public B()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    const-string v1, "setForImageOnly"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/views/VideoView;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/huawei/openalliance/ad/views/j;->Code(ZZ)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->a(Z)V

    return-void
.end method

.method public B(I)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "linkedVideoMode is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/views/j;->o:I

    return-void
.end method

.method public B(Z)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMuteBtn: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->B()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_20

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    :cond_20
    return-void
.end method

.method public C()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public C(Z)V
    .registers 6

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "setPlayBtn: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    if-eqz v0, :cond_1e

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    :cond_1e
    return-void
.end method

.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->D:Landroid/view/View;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->D:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    if-eqz v0, :cond_18

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_18
    return-void
.end method

.method public Code(I)V
    .registers 2

    return-void
.end method

.method public Code(II)V
    .registers 3

    if-lez p2, :cond_9

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->n:Lcom/huawei/openalliance/ad/inter/data/u;

    if-eqz p1, :cond_9

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(I)V

    :cond_9
    return-void
.end method

.method public Code(J)V
    .registers 8

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "autoPlay - delayMs: %d"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->e:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/j;->f:Z

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v1, :cond_3e

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->a()Z

    move-result v1

    if-eqz v1, :cond_2d

    const-string p1, "autoPlay - video is playing"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/views/j;->V(Z)V

    return-void

    :cond_2d
    const-string v1, "autoPlay - start delay runnable"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->e()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->p:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j;->e:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_3e
    return-void
.end method

.method public Code(Landroid/graphics/Bitmap;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_7
    return-void
.end method

.method public Code(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->L:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_7
    return-void
.end method

.method public Code(Landroid/view/View$OnClickListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->j:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/u;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->n:Lcom/huawei/openalliance/ad/inter/data/u;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->I()I

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->S:Landroid/widget/ImageView;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;->I()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_19
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->g()V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/j;->g:Z

    if-eqz p1, :cond_25

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(ZZ)V

    goto :goto_28

    :cond_25
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->r()V

    :goto_28
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/j;->a(Z)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/media/b;III)V
    .registers 5

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(IZZ)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->d()V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/j$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->k:Lcom/huawei/openalliance/ad/views/j$a;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-nez v0, :cond_9

    goto :goto_c

    :cond_9
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setVideoFileUrl(Ljava/lang/String;)V

    :cond_c
    :goto_c
    return-void
.end method

.method public Code(Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/j;->b(Z)V

    return-void
.end method

.method public D()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->L()V

    :cond_7
    return-void
.end method

.method public F()V
    .registers 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/j;->Code(ZZ)V

    return-void
.end method

.method public F(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/j;->m:Z

    return-void
.end method

.method public I()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->f()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->a(Z)V

    return-void
.end method

.method public I(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setDefaultDuration(I)V

    :cond_7
    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 3

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(IZZ)V

    return-void
.end method

.method public I(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/j;->f:Z

    return-void
.end method

.method public L()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->i:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->pauseView()V

    :cond_a
    return-void
.end method

.method public S()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->D()V

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->h()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->a(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/j;->F()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->f()V

    return-void
.end method

.method public S(Z)V
    .registers 3

    if-eqz p1, :cond_10

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->V(I)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/j;->I(I)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(Landroid/graphics/Bitmap;)V

    :cond_10
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->f()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/j;->F()V

    return-void
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->D:Landroid/view/View;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->D:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_11
    return-void
.end method

.method public V(I)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setPreferStartPlayTime "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/views/j;->h:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_1c

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setPreferStartPlayTime(I)V

    :cond_1c
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/views/j;->Code(IZZ)V

    return-void
.end method

.method public V(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_13

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/j;->D(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/j;->h:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->setPreferStartPlayTime(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->Code(Z)V

    :cond_13
    return-void
.end method

.method public Z()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/j;->u()V

    return-void
.end method

.method public Z(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/j;->l:I

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/media/b;I)V
    .registers 4

    const/4 p1, 0x0

    const/4 v0, 0x1

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/views/j;->Code(IZZ)V

    return-void
.end method

.method public Z(Z)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/views/j;->Z:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "toggleMute: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->C:Lcom/huawei/openalliance/ad/views/NativeVideoControlPanel;

    if-nez v0, :cond_1c

    goto :goto_2c

    :cond_1c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/j;->B(Z)V

    if-eqz p1, :cond_27

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->b()V

    return-void

    :cond_27
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->c()V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public a()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/j;->i:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j;->B:Lcom/huawei/openalliance/ad/views/VideoView;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/BaseVideoView;->resumeView()V

    :cond_a
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.AnonymousClass1 (com.huawei.openalliance.ad.views.j$1)
.class Lcom/huawei/openalliance/ad/views/j$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j$1;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j$1;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/views/j;)Lcom/huawei/openalliance/ad/views/VideoView;

    move-result-object v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j$1;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/j;->V(Lcom/huawei/openalliance/ad/views/j;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_17

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j$1;->Code:Lcom/huawei/openalliance/ad/views/j;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/j;->V(Z)V

    :cond_17
    :goto_17
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.AnonymousClass2 (com.huawei.openalliance.ad.views.j$2)
.class Lcom/huawei/openalliance/ad/views/j$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j$2;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$2;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->I(Lcom/huawei/openalliance/ad/views/j;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.AnonymousClass3 (com.huawei.openalliance.ad.views.j$3)
.class Lcom/huawei/openalliance/ad/views/j$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j$3;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$3;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->Z(Lcom/huawei/openalliance/ad/views/j;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.AnonymousClass4 (com.huawei.openalliance.ad.views.j$4)
.class Lcom/huawei/openalliance/ad/views/j$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j$4;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$4;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->B(Lcom/huawei/openalliance/ad/views/j;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.AnonymousClass5 (com.huawei.openalliance.ad.views.j$5)
.class Lcom/huawei/openalliance/ad/views/j$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j$5;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$5;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->C(Lcom/huawei/openalliance/ad/views/j;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.AnonymousClass6 (com.huawei.openalliance.ad.views.j$6)
.class Lcom/huawei/openalliance/ad/views/j$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j$6;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j$6;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/views/j;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.AnonymousClass7 (com.huawei.openalliance.ad.views.j$7)
.class Lcom/huawei/openalliance/ad/views/j$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j$7;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$7;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->S(Lcom/huawei/openalliance/ad/views/j;)Lcom/huawei/openalliance/ad/views/j$a;

    move-result-object p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$7;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->S(Lcom/huawei/openalliance/ad/views/j;)Lcom/huawei/openalliance/ad/views/j$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/j$a;->Code()V

    :cond_11
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$7;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->F(Lcom/huawei/openalliance/ad/views/j;)I

    move-result p1

    const/16 v0, 0xa

    if-ne p1, v0, :cond_3c

    invoke-static {}, Lcom/huawei/openalliance/ad/views/j;->c()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "linkedVideoMode is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/j$7;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/j;->F(Lcom/huawei/openalliance/ad/views/j;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$7;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->C(Lcom/huawei/openalliance/ad/views/j;)V

    return-void

    :cond_3c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/j$7;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/j;->D(Lcom/huawei/openalliance/ad/views/j;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.AnonymousClass8 (com.huawei.openalliance.ad.views.j$8)
.class Lcom/huawei/openalliance/ad/views/j$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/j;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/j$8;->Code:Lcom/huawei/openalliance/ad/views/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/j$8;->Code:Lcom/huawei/openalliance/ad/views/j;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/j;->Code(Lcom/huawei/openalliance/ad/views/j;ZZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.j.a (com.huawei.openalliance.ad.views.j$a)
.class public interface abstract Lcom/huawei/openalliance/ad/views/j$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code()V
.end method

.method public abstract Code(Z)V
.end method

.method public abstract Code(ZI)V
.end method

.method public abstract V(ZI)V
.end method
