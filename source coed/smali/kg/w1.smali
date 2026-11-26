###### Class kg.w1 (kg.w1)
.class public final synthetic Lkg/w1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lkg/w1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    iget v0, p0, Lkg/w1;->a:I

    const/16 v1, 0x10

    const-string v2, " ("

    const/16 v3, 0x31

    const/4 v4, 0x2

    const/16 v5, 0x3e

    const-string v6, ")"

    const/4 v7, 0x0

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    const/4 v9, 0x1

    const/4 v10, 0x0

    packed-switch v0, :pswitch_data_4aa

    check-cast p1, Log/a0$a;

    const-wide v0, 0x5c6600000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/e1;

    const-wide v0, 0x5c6900000000L    # 5.02000544268654E-310

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, v5}, Lvg/e1;-><init>(Ljava/lang/String;I)V

    return-object p1

    :pswitch_2e
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5b4000000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/e1;

    const-wide v0, 0x5b4300000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, v5}, Lvg/e1;-><init>(Ljava/lang/String;I)V

    return-object p1

    :pswitch_47
    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x608100000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_65

    const-wide v0, 0x608600000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_66

    :cond_65
    move-object v0, v7

    :goto_66
    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_7a

    const-wide v1, 0x608a00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_7b

    :cond_7a
    const/4 v1, 0x0

    :goto_7b
    if-eqz v0, :cond_152

    if-lez v1, :cond_152

    if-eqz p1, :cond_95

    const-wide v2, 0x609000000000L

    invoke-static {v2, v3, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-lez p1, :cond_95

    goto :goto_96

    :cond_95
    move-object v2, v7

    :goto_96
    const-wide/16 v5, 0x3e8

    if-nez v2, :cond_fd

    const p1, 0x1509be0

    if-gt p1, v1, :cond_fd

    const p1, 0x5e69ec1

    if-ge v1, p1, :cond_fd

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    new-instance v3, Luc/f;

    invoke-direct {v3, v10, v9, v9}, Luc/d;-><init>(III)V

    invoke-static {p1, v3}, Lxc/n;->b0(Ljava/lang/String;Luc/f;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    add-int/lit16 v3, v3, 0x7d0

    invoke-virtual {v2, v9, v3}, Ljava/util/Calendar;->set(II)V

    new-instance v3, Luc/f;

    const/4 v8, 0x3

    invoke-direct {v3, v4, v8, v9}, Luc/d;-><init>(III)V

    invoke-static {p1, v3}, Lxc/n;->b0(Ljava/lang/String;Luc/f;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v3, v9

    invoke-virtual {v2, v4, v3}, Ljava/util/Calendar;->set(II)V

    new-instance v3, Luc/f;

    const/4 v4, 0x4

    const/4 v8, 0x5

    invoke-direct {v3, v4, v8, v9}, Luc/d;-><init>(III)V

    invoke-static {p1, v3}, Lxc/n;->b0(Ljava/lang/String;Luc/f;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, v8, p1}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xb

    const/16 v3, 0x14

    invoke-virtual {v2, p1, v3}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xc

    invoke-virtual {v2, p1, v10}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xd

    invoke-virtual {v2, p1, v10}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    div-long/2addr v2, v5

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_fd
    sget-object p1, Log/h;->d:Lah/n1;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v2, :cond_117

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    long-to-double v5, v5

    mul-double v3, v3, v5

    double-to-long v3, v3

    new-instance v7, Lag/a0;

    invoke-direct {v7, v3, v4}, Lag/a0;-><init>(J)V

    :cond_117
    sget-object p1, Lag/g0;->c:Lcc/n;

    const/16 p1, 0x16d

    const-wide v3, 0x19d4099f116L

    invoke-static {p1, v3, v4}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v5, v11

    cmp-long p1, v3, v5

    if-gez p1, :cond_130

    goto :goto_147

    :cond_130
    if-eqz v7, :cond_146

    iget-wide v3, v7, Lag/a0;->a:J

    const/16 p1, 0xb6

    invoke-static {p1, v3, v4}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long p1, v3, v5

    if-gez p1, :cond_146

    goto :goto_147

    :cond_146
    const/4 v9, 0x0

    :goto_147
    new-instance v7, Log/h$e;

    if-eqz v2, :cond_14f

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v10

    :cond_14f
    invoke-direct {v7, v0, v1, v10, v9}, Log/h$e;-><init>(Ljava/lang/String;IIZ)V

    :cond_152
    return-object v7

    :pswitch_153
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130478

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_188

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v2

    if-eqz v2, :cond_180

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v1, v2}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_184

    :cond_180
    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    :goto_184
    invoke-static {v0, v1, p1, v9}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    :cond_188
    return-object p1

    :pswitch_189
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130495

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_199
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130491

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1a9
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x5f

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1b3
    check-cast p1, Lkg/k;

    iget-object v0, p1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    if-eqz v1, :cond_1be

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    goto :goto_1bf

    :cond_1be
    move-object v0, v7

    :goto_1bf
    if-eqz v0, :cond_1c4

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->i()V

    :cond_1c4
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f1301df

    invoke-static {v0, p1, v7}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1d3
    check-cast p1, Lkg/k;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    if-eqz p1, :cond_1dc

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1dc
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1df
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v3}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1e7
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130424

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1f7
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v3}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1ff
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13049f

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_20f
    check-cast p1, Lkg/k;

    const-wide v3, 0xb98b00000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0xb98e00000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v3, 0x7f13004d

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0xb99000000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_277

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v5

    if-eqz v5, :cond_25d

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    const-wide v11, 0xb99f00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v4, v5}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    goto :goto_261

    :cond_25d
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    :goto_261
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-wide v4, 0xb9af00000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_277
    sget-object v3, Lyg/c;->d:Lyg/c$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lyg/c$a;->a()Lyg/c;

    move-result-object v3

    iget-object v3, v3, Lyg/c;->a:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2c2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v7

    if-eqz v7, :cond_2a8

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    const-wide v11, 0xb9be00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v5, v7}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2ac

    :cond_2a8
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    :goto_2ac
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-wide v11, 0xb9ce00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_2c2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    sget-object v0, Lyg/c;->j:Ljc/a;

    new-instance v2, Lkg/v2$a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v1, :cond_2f3

    goto :goto_2f4

    :cond_2f3
    move v1, v2

    :goto_2f4
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2fd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_351

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lyg/c;

    iget-object v1, v1, Lyg/c;->a:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_34c

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v5

    if-eqz v5, :cond_331

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    const-wide v6, 0xb9dd00000000L

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v4, v5}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    goto :goto_335

    :cond_331
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    :goto_335
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0xb9ed00000000L    # 1.01000633662574E-309

    invoke-static {v5, v6, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_34d

    :cond_34c
    move-object v3, v1

    :goto_34d
    invoke-interface {v2, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2fd

    :cond_351
    invoke-static {p1, v2}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object p1

    return-object p1

    :pswitch_356
    check-cast p1, Lkg/k;

    sget-object p1, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->b()Z

    move-result p1

    if-eqz p1, :cond_369

    sget-object p1, Lkg/g3;->j3:Lkg/g3;

    invoke-virtual {p1, v9}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_369

    goto :goto_36a

    :cond_369
    const/4 v9, 0x0

    :goto_36a
    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_36f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130120

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_37f
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1300f2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_38f
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_396
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13032a

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u2192 Right ("

    invoke-static {v0, p1, v6}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3ac
    check-cast p1, Lkg/k;

    const-string p1, "F7"

    return-object p1

    :pswitch_3b1
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x2f

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_3bb
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1302f2

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3cb
    check-cast p1, Lkg/k;

    invoke-static {p1}, Lkg/v0;->c(Lkg/k;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_3d2
    check-cast p1, Lkg/k;

    const-wide v0, 0x864600000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f13006a

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x864a00000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const v0, 0x7f1302d5

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x865a00000000L

    invoke-static {v3, v4, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1, v2, v0, v6}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_409
    check-cast p1, Lkg/k;

    sget-boolean p1, Lah/b3;->c:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_412
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    invoke-direct {p1, v1}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_41a
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f1304c0

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_42a
    check-cast p1, Lkg/k;

    iget-object p1, p1, Lkg/k;->a:Landroid/app/Activity;

    instance-of v0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v0, :cond_466

    check-cast p1, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p1, :cond_439

    move-object v7, p1

    :cond_439
    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getCurrent_time_overlay()Landroid/widget/TextView;

    move-result-object p1

    sget-object v0, Lkg/g3;->q3:Lkg/g3;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->p:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-virtual {v0, v9}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    if-eqz v0, :cond_463

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v10

    :cond_463
    invoke-static {p1, v10}, Lrh/m;->b(Landroid/widget/TextView;I)V

    :cond_466
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_469
    check-cast p1, Lkg/k;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->g3:Lkg/g3;

    new-instance v2, Lcc/j;

    const-string v3, "Fit"

    invoke-direct {v2, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lkg/g3;->h3:Lkg/g3;

    const/16 v3, 0x6e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v5, Lcc/j;

    invoke-direct {v5, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v4, [Lcc/j;

    aput-object v2, v1, v10

    aput-object v5, v1, v9

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    invoke-static {v0, v1}, Lkg/g3$a;->b(Lkg/g3$a;Ljava/util/Map;)V

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    if-eqz p1, :cond_497

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_497
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_49a
    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v0, 0x7f130325

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_4aa
    .packed-switch 0x0
        :pswitch_49a
        :pswitch_469
        :pswitch_42a
        :pswitch_41a
        :pswitch_412
        :pswitch_409
        :pswitch_3d2
        :pswitch_3cb
        :pswitch_3bb
        :pswitch_3b1
        :pswitch_3ac
        :pswitch_396
        :pswitch_38f
        :pswitch_37f
        :pswitch_36f
        :pswitch_356
        :pswitch_20f
        :pswitch_1ff
        :pswitch_1f7
        :pswitch_1e7
        :pswitch_1df
        :pswitch_1d3
        :pswitch_1b3
        :pswitch_1a9
        :pswitch_199
        :pswitch_189
        :pswitch_153
        :pswitch_47
        :pswitch_2e
    .end packed-switch
.end method
