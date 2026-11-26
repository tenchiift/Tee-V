###### Class androidx.media.AudioAttributesImplBase (androidx.media.AudioAttributesImplBase)
.class public Landroidx/media/AudioAttributesImplBase;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/media/AudioAttributesImpl;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Landroidx/media/AudioAttributesImplBase;->a:I

    iput v0, p0, Landroidx/media/AudioAttributesImplBase;->b:I

    iput v0, p0, Landroidx/media/AudioAttributesImplBase;->c:I

    const/4 v0, -0x1

    iput v0, p0, Landroidx/media/AudioAttributesImplBase;->d:I

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 12

    instance-of v0, p1, Landroidx/media/AudioAttributesImplBase;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Landroidx/media/AudioAttributesImplBase;

    iget v0, p0, Landroidx/media/AudioAttributesImplBase;->b:I

    iget v2, p1, Landroidx/media/AudioAttributesImplBase;->b:I

    if-ne v0, v2, :cond_57

    iget v0, p0, Landroidx/media/AudioAttributesImplBase;->c:I

    iget v2, p1, Landroidx/media/AudioAttributesImplBase;->c:I

    iget v3, p1, Landroidx/media/AudioAttributesImplBase;->d:I

    const/4 v4, -0x1

    const/4 v5, 0x1

    const/4 v6, 0x6

    const/4 v7, 0x7

    if-eq v3, v4, :cond_1c

    move v9, v3

    goto :goto_3f

    :cond_1c
    iget v4, p1, Landroidx/media/AudioAttributesImplBase;->a:I

    sget v8, Landroidx/media/AudioAttributesCompat;->b:I

    and-int/lit8 v8, v2, 0x1

    if-ne v8, v5, :cond_26

    const/4 v9, 0x7

    goto :goto_3f

    :cond_26
    and-int/lit8 v8, v2, 0x4

    const/4 v9, 0x4

    if-ne v8, v9, :cond_2d

    const/4 v9, 0x6

    goto :goto_3f

    :cond_2d
    packed-switch v4, :pswitch_data_58

    :pswitch_30
    const/4 v9, 0x3

    goto :goto_3f

    :pswitch_32
    const/4 v9, 0x1

    goto :goto_3f

    :pswitch_34
    const/16 v9, 0xa

    goto :goto_3f

    :pswitch_37
    const/4 v9, 0x2

    goto :goto_3f

    :pswitch_39
    const/4 v9, 0x5

    goto :goto_3f

    :pswitch_3b
    const/16 v9, 0x8

    goto :goto_3f

    :pswitch_3e
    const/4 v9, 0x0

    :goto_3f
    :pswitch_3f
    if-ne v9, v6, :cond_44

    or-int/lit8 v2, v2, 0x4

    goto :goto_48

    :cond_44
    if-ne v9, v7, :cond_48

    or-int/lit8 v2, v2, 0x1

    :cond_48
    :goto_48
    and-int/lit16 v2, v2, 0x111

    if-ne v0, v2, :cond_57

    iget v0, p0, Landroidx/media/AudioAttributesImplBase;->a:I

    iget p1, p1, Landroidx/media/AudioAttributesImplBase;->a:I

    if-ne v0, p1, :cond_57

    iget p1, p0, Landroidx/media/AudioAttributesImplBase;->d:I

    if-ne p1, v3, :cond_57

    return v5

    :cond_57
    return v1

    :pswitch_data_58
    .packed-switch 0x2
        :pswitch_3e
        :pswitch_3b
        :pswitch_3f
        :pswitch_39
        :pswitch_37
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_39
        :pswitch_34
        :pswitch_30
        :pswitch_32
    .end packed-switch
.end method

.method public final hashCode()I
    .registers 7

    iget v0, p0, Landroidx/media/AudioAttributesImplBase;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroidx/media/AudioAttributesImplBase;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroidx/media/AudioAttributesImplBase;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroidx/media/AudioAttributesImplBase;->d:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    invoke-static {v4}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioAttributesCompat:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroidx/media/AudioAttributesImplBase;->d:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1b

    const-string v1, " stream="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/media/AudioAttributesImplBase;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " derived"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1b
    const-string v1, " usage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/media/AudioAttributesImplBase;->a:I

    sget v2, Landroidx/media/AudioAttributesCompat;->b:I

    packed-switch v1, :pswitch_data_82

    :pswitch_27
    const-string v2, "unknown usage "

    invoke-static {v1, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5d

    :pswitch_2e
    const-string v1, "USAGE_ASSISTANT"

    goto :goto_5d

    :pswitch_31
    const-string v1, "USAGE_GAME"

    goto :goto_5d

    :pswitch_34
    const-string v1, "USAGE_ASSISTANCE_SONIFICATION"

    goto :goto_5d

    :pswitch_37
    const-string v1, "USAGE_ASSISTANCE_NAVIGATION_GUIDANCE"

    goto :goto_5d

    :pswitch_3a
    const-string v1, "USAGE_ASSISTANCE_ACCESSIBILITY"

    goto :goto_5d

    :pswitch_3d
    const-string v1, "USAGE_NOTIFICATION_EVENT"

    goto :goto_5d

    :pswitch_40
    const-string v1, "USAGE_NOTIFICATION_COMMUNICATION_DELAYED"

    goto :goto_5d

    :pswitch_43
    const-string v1, "USAGE_NOTIFICATION_COMMUNICATION_INSTANT"

    goto :goto_5d

    :pswitch_46
    const-string v1, "USAGE_NOTIFICATION_COMMUNICATION_REQUEST"

    goto :goto_5d

    :pswitch_49
    const-string v1, "USAGE_NOTIFICATION_RINGTONE"

    goto :goto_5d

    :pswitch_4c
    const-string v1, "USAGE_NOTIFICATION"

    goto :goto_5d

    :pswitch_4f
    const-string v1, "USAGE_ALARM"

    goto :goto_5d

    :pswitch_52
    const-string v1, "USAGE_VOICE_COMMUNICATION_SIGNALLING"

    goto :goto_5d

    :pswitch_55
    const-string v1, "USAGE_VOICE_COMMUNICATION"

    goto :goto_5d

    :pswitch_58
    const-string v1, "USAGE_MEDIA"

    goto :goto_5d

    :pswitch_5b
    const-string v1, "USAGE_UNKNOWN"

    :goto_5d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " content="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/media/AudioAttributesImplBase;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " flags=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroidx/media/AudioAttributesImplBase;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_82
    .packed-switch 0x0
        :pswitch_5b
        :pswitch_58
        :pswitch_55
        :pswitch_52
        :pswitch_4f
        :pswitch_4c
        :pswitch_49
        :pswitch_46
        :pswitch_43
        :pswitch_40
        :pswitch_3d
        :pswitch_3a
        :pswitch_37
        :pswitch_34
        :pswitch_31
        :pswitch_27
        :pswitch_2e
    .end packed-switch
.end method
