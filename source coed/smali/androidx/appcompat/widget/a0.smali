###### Class androidx.appcompat.widget.a0 (androidx.appcompat.widget.a0)
.class public final synthetic Landroidx/appcompat/widget/a0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lorg/videolan/libvlc/interfaces/IVLCVout$OnNewVideoLayoutListener;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>()V
    .registers 2

    const/4 v0, 0x5

    iput v0, p0, Landroidx/appcompat/widget/a0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;ILc5/g1$e;Lc5/g1$e;)V
    .registers 5

    const/4 p1, 0x3

    iput p1, p0, Landroidx/appcompat/widget/a0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Z)V
    .registers 3

    const/4 p1, 0x4

    iput p1, p0, Landroidx/appcompat/widget/a0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bridge synthetic a(Landroid/graphics/Insets;)I
    .registers 1

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    return p0
.end method

.method public static bridge synthetic b()Ljava/nio/file/StandardCopyOption;
    .registers 1

    sget-object v0, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    return-object v0
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Landroidx/appcompat/widget/a0;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_12

    invoke-interface {p1}, Ld5/b;->U()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->e()V

    invoke-interface {p1}, Ld5/b;->o0()V

    return-void

    :pswitch_data_12
    .packed-switch 0x3
        :pswitch_b
    .end packed-switch
.end method

.method public onNewVideoLayout(Lorg/videolan/libvlc/interfaces/IVLCVout;IIIIII)V
    .registers 8

    return-void
.end method
