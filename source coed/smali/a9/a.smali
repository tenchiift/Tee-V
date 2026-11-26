###### Class a9.a (a9.a)
.class public final synthetic La9/a;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Ld7/o$b;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, La9/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Ljava/lang/Object;I)V
    .registers 4

    iput p3, p0, La9/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bridge synthetic c(Ljava/lang/Object;)Landroid/media/AudioFocusRequest;
    .registers 1

    check-cast p0, Landroid/media/AudioFocusRequest;

    return-object p0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic f()Ljava/nio/file/LinkOption;
    .registers 1

    sget-object v0, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    return-object v0
.end method

.method public static bridge synthetic g(Landroid/view/WindowManager$LayoutParams;I)V
    .registers 2

    iput p1, p0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ld7/i;)V
    .registers 3

    check-cast p1, Ld5/b;

    return-void
.end method

.method public b(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lg6/z$b;

    iget-object p1, p1, Lg6/z$b;->b:Lcom/google/android/exoplayer2/drm/e$b;

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/e$b;->release()V

    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, La9/a;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_10

    invoke-interface {p1}, Ld5/b;->I()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->n0()V

    return-void

    nop

    :pswitch_data_10
    .packed-switch 0x4
        :pswitch_b
    .end packed-switch
.end method
