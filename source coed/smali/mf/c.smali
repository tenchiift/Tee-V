###### Class mf.c (mf.c)
.class public final Lmf/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:J

.field public final b:I

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>(JILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lmf/c;->a:J

    iput p3, p0, Lmf/c;->b:I

    iput-object p4, p0, Lmf/c;->c:Ljava/lang/String;

    iput-object p5, p0, Lmf/c;->d:Ljava/lang/String;

    iput-object p6, p0, Lmf/c;->e:Ljava/lang/String;

    iput-object p7, p0, Lmf/c;->f:Ljava/lang/String;

    iput-object p8, p0, Lmf/c;->g:Ljava/lang/String;

    iput-object p9, p0, Lmf/c;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 7

    if-ne p0, p1, :cond_3

    goto :goto_5d

    :cond_3
    instance-of v0, p1, Lmf/c;

    if-nez v0, :cond_8

    goto :goto_5b

    :cond_8
    check-cast p1, Lmf/c;

    iget-wide v0, p0, Lmf/c;->a:J

    iget-wide v2, p1, Lmf/c;->a:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_13

    goto :goto_5b

    :cond_13
    iget v0, p0, Lmf/c;->b:I

    iget v1, p1, Lmf/c;->b:I

    if-eq v0, v1, :cond_1a

    goto :goto_5b

    :cond_1a
    iget-object v0, p0, Lmf/c;->c:Ljava/lang/String;

    iget-object v1, p1, Lmf/c;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_5b

    :cond_25
    iget-object v0, p0, Lmf/c;->d:Ljava/lang/String;

    iget-object v1, p1, Lmf/c;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    goto :goto_5b

    :cond_30
    iget-object v0, p0, Lmf/c;->e:Ljava/lang/String;

    iget-object v1, p1, Lmf/c;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    goto :goto_5b

    :cond_3b
    iget-object v0, p0, Lmf/c;->f:Ljava/lang/String;

    iget-object v1, p1, Lmf/c;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_46

    goto :goto_5b

    :cond_46
    iget-object v0, p0, Lmf/c;->g:Ljava/lang/String;

    iget-object v1, p1, Lmf/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_51

    goto :goto_5b

    :cond_51
    iget-object v0, p0, Lmf/c;->h:Ljava/lang/String;

    iget-object p1, p1, Lmf/c;->h:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5d

    :goto_5b
    const/4 p1, 0x0

    return p1

    :cond_5d
    :goto_5d
    const/4 p1, 0x1

    return p1
.end method

.method public final hashCode()I
    .registers 6

    const/16 v0, 0x20

    iget-wide v1, p0, Lmf/c;->a:J

    ushr-long v3, v1, v0

    xor-long/2addr v1, v3

    long-to-int v0, v1

    const/16 v1, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Lmf/c;->b:I

    invoke-static {v2}, Lt1/d;->a(I)I

    move-result v2

    add-int/2addr v2, v0

    mul-int/lit8 v2, v2, 0x1f

    iget-object v0, p0, Lmf/c;->c:Ljava/lang/String;

    invoke-static {v2, v1, v0}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lmf/c;->d:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lmf/c;->e:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lmf/c;->f:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lmf/c;->g:Ljava/lang/String;

    invoke-static {v0, v1, v2}, La0/a;->a(IILjava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lmf/c;->h:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CrashDescription(timestamp="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lmf/c;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lmf/c;->b:I

    packed-switch v1, :pswitch_data_7a

    const-string v1, "null"

    goto :goto_36

    :pswitch_19
    const-string v1, "ANR"

    goto :goto_36

    :pswitch_1c
    const-string v1, "MINIDUMP"

    goto :goto_36

    :pswitch_1f
    const-string v1, "DEBUG"

    goto :goto_36

    :pswitch_22
    const-string v1, "INFO"

    goto :goto_36

    :pswitch_25
    const-string v1, "NOTICE"

    goto :goto_36

    :pswitch_28
    const-string v1, "WARNING"

    goto :goto_36

    :pswitch_2b
    const-string v1, "ERROR"

    goto :goto_36

    :pswitch_2e
    const-string v1, "FATAL"

    goto :goto_36

    :pswitch_31
    const-string v1, "NON_FATAL"

    goto :goto_36

    :pswitch_34
    const-string v1, "CRASH"

    :goto_36
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", crashFilesDir="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmf/c;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", systemStatePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmf/c;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", tagsPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmf/c;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", stacktracePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmf/c;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", allStacktracesPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmf/c;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", logsPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lmf/c;->h:Ljava/lang/String;

    const/16 v2, 0x29

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/x;->e(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_7a
    .packed-switch 0x1
        :pswitch_34
        :pswitch_31
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
    .end packed-switch
.end method
