###### Class s5.k (s5.k)
.class public final Ls5/k;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/String;

.field public final c:Ll5/w$a;

.field public final d:I

.field public final e:[B


# direct methods
.method public constructor <init>(ZLjava/lang/String;I[BII[B)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p3, :cond_9

    const/4 v2, 0x1

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    if-nez p7, :cond_e

    const/4 v3, 0x1

    goto :goto_f

    :cond_e
    const/4 v3, 0x0

    :goto_f
    xor-int/2addr v2, v3

    invoke-static {v2}, Ld7/a;->b(Z)V

    iput-boolean p1, p0, Ls5/k;->a:Z

    iput-object p2, p0, Ls5/k;->b:Ljava/lang/String;

    iput p3, p0, Ls5/k;->d:I

    iput-object p7, p0, Ls5/k;->e:[B

    new-instance p1, Ll5/w$a;

    if-nez p2, :cond_20

    goto :goto_72

    :cond_20
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p3

    const/4 p7, 0x2

    const/4 v2, -0x1

    sparse-switch p3, :sswitch_data_78

    :goto_29
    const/4 v0, -0x1

    goto :goto_55

    :sswitch_2b
    const-string p3, "cens"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_34

    goto :goto_29

    :cond_34
    const/4 v0, 0x3

    goto :goto_55

    :sswitch_36
    const-string p3, "cenc"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_3f

    goto :goto_29

    :cond_3f
    const/4 v0, 0x2

    goto :goto_55

    :sswitch_41
    const-string p3, "cbcs"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_4a

    goto :goto_29

    :cond_4a
    const/4 v0, 0x1

    goto :goto_55

    :sswitch_4c
    const-string p3, "cbc1"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_55

    goto :goto_29

    :cond_55
    :goto_55
    packed-switch v0, :pswitch_data_8a

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p7, "Unsupported protection scheme type \'"

    invoke-direct {p3, p7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\'. Assuming AES-CTR crypto mode."

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "TrackEncryptionBox"

    invoke-static {p3, p2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_72

    :pswitch_71
    const/4 v1, 0x2

    :goto_72
    :pswitch_72
    invoke-direct {p1, v1, p5, p4, p6}, Ll5/w$a;-><init>(II[BI)V

    iput-object p1, p0, Ls5/k;->c:Ll5/w$a;

    return-void

    :sswitch_data_78
    .sparse-switch
        0x2e7ccd -> :sswitch_4c
        0x2e7d0f -> :sswitch_41
        0x2e8997 -> :sswitch_36
        0x2e89a7 -> :sswitch_2b
    .end sparse-switch

    :pswitch_data_8a
    .packed-switch 0x0
        :pswitch_71
        :pswitch_71
        :pswitch_72
        :pswitch_72
    .end packed-switch
.end method
