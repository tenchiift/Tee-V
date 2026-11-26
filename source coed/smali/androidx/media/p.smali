###### Class androidx.media.p (androidx.media.p)
.class public abstract Landroidx/media/p;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Ljava/lang/String;

.field public d:I

.field public e:Landroid/media/VolumeProvider;


# direct methods
.method public constructor <init>(ILjava/lang/String;II)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/media/p;->a:I

    iput p3, p0, Landroidx/media/p;->b:I

    iput p4, p0, Landroidx/media/p;->d:I

    iput-object p2, p0, Landroidx/media/p;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Landroid/media/VolumeProvider;
    .registers 9

    iget-object v0, p0, Landroidx/media/p;->e:Landroid/media/VolumeProvider;

    if-nez v0, :cond_2a

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1b

    new-instance v2, Landroidx/media/n;

    iget v6, p0, Landroidx/media/p;->d:I

    iget-object v7, p0, Landroidx/media/p;->c:Ljava/lang/String;

    iget v4, p0, Landroidx/media/p;->a:I

    iget v5, p0, Landroidx/media/p;->b:I

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Landroidx/media/n;-><init>(Landroidx/media/p;IIILjava/lang/String;)V

    iput-object v2, v3, Landroidx/media/p;->e:Landroid/media/VolumeProvider;

    goto :goto_2b

    :cond_1b
    move-object v3, p0

    new-instance v0, Landroidx/media/o;

    iget v1, v3, Landroidx/media/p;->b:I

    iget v2, v3, Landroidx/media/p;->d:I

    iget v4, v3, Landroidx/media/p;->a:I

    invoke-direct {v0, p0, v4, v1, v2}, Landroidx/media/o;-><init>(Landroidx/media/p;III)V

    iput-object v0, v3, Landroidx/media/p;->e:Landroid/media/VolumeProvider;

    goto :goto_2b

    :cond_2a
    move-object v3, p0

    :goto_2b
    iget-object v0, v3, Landroidx/media/p;->e:Landroid/media/VolumeProvider;

    return-object v0
.end method
