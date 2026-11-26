###### Class i5.l (i5.l)
.class public final Li5/l;
.super Ljava/lang/Object;


# direct methods
.method public static a(I)Ljava/lang/String;
    .registers 5

    if-eqz p0, :cond_174

    const/16 v0, 0x834

    if-eq p0, v0, :cond_171

    const/16 v1, 0x837

    if-eq p0, v1, :cond_16e

    const/4 v1, 0x7

    if-eq p0, v1, :cond_16b

    const/16 v2, 0x8

    if-eq p0, v2, :cond_168

    const/16 v2, 0x898

    if-eq p0, v2, :cond_165

    const/16 v3, 0x899

    if-eq p0, v3, :cond_162

    packed-switch p0, :pswitch_data_178

    packed-switch p0, :pswitch_data_182

    const/16 v3, -0x3e7

    if-lt p0, v3, :cond_44

    const/16 v3, 0x3e7

    if-gt p0, v3, :cond_44

    if-eqz p0, :cond_41

    if-eq p0, v1, :cond_3e

    const/16 v0, 0xe

    if-eq p0, v0, :cond_3b

    const/16 v0, 0xf

    if-eq p0, v0, :cond_38

    invoke-static {p0}, Lcd/f;->n(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_38
    const-string p0, "TIMEOUT"

    return-object p0

    :cond_3b
    const-string p0, "INTERRUPTED"

    return-object p0

    :cond_3e
    const-string p0, "NETWORK_ERROR"

    return-object p0

    :cond_41
    const-string p0, "SUCCESS"

    return-object p0

    :cond_44
    const/16 v1, 0x7d0

    if-lt p0, v1, :cond_77

    const/16 v1, 0x833

    if-gt p0, v1, :cond_77

    const/16 v0, 0x7df

    if-eq p0, v0, :cond_74

    packed-switch p0, :pswitch_data_196

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Common cast status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5c
    const-string p0, "MESSAGE_SEND_BUFFER_TOO_FULL"

    return-object p0

    :pswitch_5f
    const-string p0, "MESSAGE_TOO_LARGE"

    return-object p0

    :pswitch_62
    const-string p0, "APPLICATION_NOT_RUNNING"

    return-object p0

    :pswitch_65
    const-string p0, "APPLICATION_NOT_FOUND"

    return-object p0

    :pswitch_68
    const-string p0, "NOT_ALLOWED"

    return-object p0

    :pswitch_6b
    const-string p0, "CANCELED"

    return-object p0

    :pswitch_6e
    const-string p0, "INVALID_REQUEST"

    return-object p0

    :pswitch_71
    const-string p0, "AUTHENTICATION_FAILED"

    return-object p0

    :cond_74
    const-string p0, "TCP_PROBER_FAIL_TO_VERIFY_DEVICE"

    return-object p0

    :cond_77
    if-lt p0, v0, :cond_87

    const/16 v0, 0x83d

    if-le p0, v0, :cond_7e

    goto :goto_87

    :cond_7e
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Media control channel status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_87
    :goto_87
    const/16 v0, 0x839

    if-lt p0, v0, :cond_99

    const/16 v0, 0x879

    if-le p0, v0, :cond_90

    goto :goto_99

    :cond_90
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast session status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_99
    :goto_99
    if-lt p0, v2, :cond_a9

    const/16 v0, 0x8ab

    if-le p0, v0, :cond_a0

    goto :goto_a9

    :cond_a0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast remote display status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a9
    :goto_a9
    const/16 v0, 0x8ca

    if-lt p0, v0, :cond_bb

    const/16 v0, 0x8f1

    if-le p0, v0, :cond_b2

    goto :goto_bb

    :cond_b2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast socket status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_bb
    :goto_bb
    const/16 v0, 0x8fc

    if-lt p0, v0, :cond_cd

    const/16 v0, 0x905

    if-le p0, v0, :cond_c4

    goto :goto_cd

    :cond_c4
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast service status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_cd
    :goto_cd
    const/16 v0, 0x906

    if-lt p0, v0, :cond_df

    const/16 v0, 0x90f

    if-le p0, v0, :cond_d6

    goto :goto_df

    :cond_d6
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Endpoint switch status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_df
    :goto_df
    const/16 v0, 0x92e

    if-lt p0, v0, :cond_f1

    const/16 v0, 0x937

    if-le p0, v0, :cond_e8

    goto :goto_f1

    :cond_e8
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast multizone device status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f1
    :goto_f1
    const/16 v0, 0x960

    if-lt p0, v0, :cond_103

    const/16 v0, 0x973

    if-le p0, v0, :cond_fa

    goto :goto_103

    :cond_fa
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast relay casting status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_103
    :goto_103
    const/16 v0, 0x992

    if-lt p0, v0, :cond_115

    const/16 v0, 0x9a5

    if-le p0, v0, :cond_10c

    goto :goto_115

    :cond_10c
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast nearby casting status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_115
    :goto_115
    const/16 v0, 0x9a6

    if-lt p0, v0, :cond_127

    const/16 v0, 0x9af

    if-le p0, v0, :cond_11e

    goto :goto_127

    :cond_11e
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast application status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_127
    :goto_127
    const/16 v0, 0x9ba

    if-lt p0, v0, :cond_138

    const/16 v0, 0x9c3

    if-gt p0, v0, :cond_138

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Cast media loading status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_138
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v0, "Unknown cast status code "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_141
    const-string p0, "A message could not be sent because there is not enough room in the send buffer at this time."

    return-object p0

    :pswitch_144
    const-string p0, "A message could not be sent because it is too large."

    return-object p0

    :pswitch_147
    const-string p0, "A requested application is not currently running."

    return-object p0

    :pswitch_14a
    const-string p0, "A requested application could not be found."

    return-object p0

    :pswitch_14d
    const-string p0, "The request was disallowed and could not be completed."

    return-object p0

    :pswitch_150
    const-string p0, "An in-progress request has been canceled, most likely because another action has preempted it."

    return-object p0

    :pswitch_153
    const-string p0, "An invalid request was made."

    return-object p0

    :pswitch_156
    const-string p0, "Authentication failure."

    return-object p0

    :pswitch_159
    const-string p0, "An operation has timed out."

    return-object p0

    :pswitch_15c
    const-string p0, "A blocking call was interrupted while waiting and did not run to completion."

    return-object p0

    :pswitch_15f
    const-string p0, "An unknown, unexpected error has occurred."

    return-object p0

    :cond_162
    const-string p0, "The Cast Remote Display service was disconnected."

    return-object p0

    :cond_165
    const-string p0, "The Cast Remote Display service could not be created."

    return-object p0

    :cond_168
    const-string p0, "An internal error has occurred."

    return-object p0

    :cond_16b
    const-string p0, "Network I/O error."

    return-object p0

    :cond_16e
    const-string p0, "The request\'s progress is no longer being tracked because another request of the same type has been made before the first request completed."

    return-object p0

    :cond_171
    const-string p0, "The in-progress request failed."

    return-object p0

    :cond_174
    const-string p0, "Success."

    return-object p0

    nop

    :pswitch_data_178
    .packed-switch 0xd
        :pswitch_15f
        :pswitch_15c
        :pswitch_159
    .end packed-switch

    :pswitch_data_182
    .packed-switch 0x7d0
        :pswitch_156
        :pswitch_153
        :pswitch_150
        :pswitch_14d
        :pswitch_14a
        :pswitch_147
        :pswitch_144
        :pswitch_141
    .end packed-switch

    :pswitch_data_196
    .packed-switch 0x7d0
        :pswitch_71
        :pswitch_6e
        :pswitch_6b
        :pswitch_68
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
    .end packed-switch
.end method
