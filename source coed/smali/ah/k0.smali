###### Class ah.k0 (ah.k0)
.class public final Lah/k0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/k0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 10

    iget v0, p0, Lah/k0;->a:I

    packed-switch v0, :pswitch_data_de

    check-cast p1, Lcc/o;

    iget-object p1, p1, Lcc/o;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    check-cast p2, Lcc/o;

    iget-object p2, p2, Lcc/o;->a:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_20
    check-cast p1, Lmf/k;

    iget-wide v0, p1, Lmf/k;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    check-cast p2, Lmf/k;

    iget-wide v0, p2, Lmf/k;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_35
    check-cast p2, Ljh/j;

    iget-object v0, p2, Ljh/j;->c:Lfg/c;

    iget-wide v0, v0, Lfg/c;->q:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    cmpl-double v6, v1, v4

    if-lez v6, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v0, v3

    :goto_4c
    if-eqz v0, :cond_53

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    goto :goto_71

    :cond_53
    iget-object p2, p2, Ljh/j;->d:Lag/y;

    invoke-static {p2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljh/j;

    if-eqz p2, :cond_68

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    if-eqz p2, :cond_68

    iget-wide v0, p2, Lfg/c;->q:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    goto :goto_69

    :cond_68
    move-object p2, v3

    :goto_69
    if-eqz p2, :cond_70

    invoke-virtual {p2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    goto :goto_71

    :cond_70
    move-wide v0, v4

    :goto_71
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    check-cast p1, Ljh/j;

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-wide v0, v0, Lfg/c;->q:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    cmpl-double v6, v1, v4

    if-lez v6, :cond_88

    goto :goto_89

    :cond_88
    move-object v0, v3

    :goto_89
    if-eqz v0, :cond_90

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    goto :goto_aa

    :cond_90
    iget-object p1, p1, Ljh/j;->d:Lag/y;

    invoke-static {p1}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljh/j;

    if-eqz p1, :cond_a4

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p1, :cond_a4

    iget-wide v0, p1, Lfg/c;->q:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    :cond_a4
    if-eqz v3, :cond_aa

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    :cond_aa
    :goto_aa
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_b3
    check-cast p1, Lng/e;

    iget-object p1, p1, Lng/e;->c:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_be

    goto :goto_c6

    :cond_be
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_c6
    check-cast p2, Lng/e;

    iget-object p2, p2, Lng/e;->c:Ljava/lang/String;

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_d1

    goto :goto_d9

    :cond_d1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :goto_d9
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_data_de
    .packed-switch 0x0
        :pswitch_b3
        :pswitch_35
        :pswitch_20
    .end packed-switch
.end method
