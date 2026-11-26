###### Class android.support.v4.media.AudioAttributesCompatParcelizer (android.support.v4.media.AudioAttributesCompatParcelizer)
.class public final Landroid/support/v4/media/AudioAttributesCompatParcelizer;
.super Landroidx/media/AudioAttributesCompatParcelizer;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroidx/media/AudioAttributesCompatParcelizer;-><init>()V

    return-void
.end method

.method public static read(Lf2/b;)Landroidx/media/AudioAttributesCompat;
    .registers 1

    invoke-static {p0}, Landroidx/media/AudioAttributesCompatParcelizer;->read(Lf2/b;)Landroidx/media/AudioAttributesCompat;

    move-result-object p0

    return-object p0
.end method

.method public static write(Landroidx/media/AudioAttributesCompat;Lf2/b;)V
    .registers 2

    invoke-static {p0, p1}, Landroidx/media/AudioAttributesCompatParcelizer;->write(Landroidx/media/AudioAttributesCompat;Lf2/b;)V

    return-void
.end method
