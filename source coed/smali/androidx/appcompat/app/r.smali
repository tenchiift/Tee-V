###### Class androidx.appcompat.app.r (androidx.appcompat.app.r)
.class public final synthetic Landroidx/appcompat/app/r;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/transition/g$g;
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    iput v0, p0, Landroidx/appcompat/app/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;)V
    .registers 2

    const/4 p1, 0x4

    iput p1, p0, Landroidx/appcompat/app/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ld5/b$a;Lg6/n;)V
    .registers 3

    const/4 p1, 0x5

    iput p1, p0, Landroidx/appcompat/app/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(IIII)I
    .registers 4

    mul-int p0, p0, p1

    div-int/2addr p0, p2

    add-int/2addr p0, p3

    return p0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object v0
.end method

.method public static bridge synthetic d()Ljava/nio/file/StandardOpenOption;
    .registers 1

    sget-object v0, Ljava/nio/file/StandardOpenOption;->READ:Ljava/nio/file/StandardOpenOption;

    return-object v0
.end method

.method public static bridge synthetic e(Landroid/content/res/Configuration;I)V
    .registers 2

    iput p1, p0, Landroid/content/res/Configuration;->colorMode:I

    return-void
.end method


# virtual methods
.method public c(Landroidx/transition/g$f;Landroidx/transition/g;Z)V
    .registers 4

    invoke-interface {p1, p2}, Landroidx/transition/g$f;->b(Landroidx/transition/g;)V

    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Landroidx/appcompat/app/r;->a:I

    check-cast p1, Ld5/b;

    packed-switch v0, :pswitch_data_10

    invoke-interface {p1}, Ld5/b;->u()V

    return-void

    :pswitch_b
    invoke-interface {p1}, Ld5/b;->f()V

    return-void

    nop

    :pswitch_data_10
    .packed-switch 0x4
        :pswitch_b
    .end packed-switch
.end method
