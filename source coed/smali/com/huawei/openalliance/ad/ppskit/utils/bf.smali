###### Class com.huawei.openalliance.ad.ppskit.utils.bf (com.huawei.openalliance.ad.ppskit.utils.bf)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bf;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "IPPSAppointJs"

.field private static final b:I = 0xb

.field private static final c:I = 0xc

.field private static final d:Ljava/lang/String; = "content://com.android.calendar/calendars"

.field private static final e:Ljava/lang/String; = "content://com.android.calendar/events"

.field private static final f:Ljava/lang/String; = "content://com.android.calendar/reminders"

.field private static final g:Ljava/lang/String; = "pps"

.field private static final h:Ljava/lang/String; = "pps"

.field private static final i:Ljava/lang/String; = "com.android.huawei"

.field private static final j:Ljava/lang/String; = "PPS\u8d26\u6237"

.field private static final k:J = 0x5265c00L

.field private static l:[Ljava/lang/String;


# instance fields
.field private m:Landroid/content/Context;

.field private n:Ljava/lang/String;

.field private o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private p:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

.field private q:Lcom/huawei/openalliance/ad/ppskit/aw;

.field private r:Ljava/lang/String;

.field private s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

.field private t:Ljava/lang/String;

.field private u:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "android.permission.READ_CALENDAR"

    const-string v1, "android.permission.WRITE_CALENDAR"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->l:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "IPPSAppointJs"

    const-string v1, "IPPSAppointJs init"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->p:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-void
.end method

.method private a(Ljava/util/Date;)J
    .registers 4

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const-string p1, "UTC"

    invoke-static {p1}, Lj$/util/DesugarTimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->setTimeZone(Ljava/util/TimeZone;)V

    const/16 p1, 0xb

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xc

    invoke-virtual {v0, p1, v1}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xd

    invoke-virtual {v0, p1, v1}, Ljava/util/Calendar;->set(II)V

    const/16 p1, 0xe

    invoke-virtual {v0, p1, v1}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->c()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    return-void
.end method

.method private a(Ljava/lang/String;II)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;II)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;)Z
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->c()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_21

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->d()J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-lez v4, :cond_21

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->c()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->d()J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-lez p1, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 p1, 0x0

    return p1

    :cond_21
    :goto_21
    const/4 p1, 0x1

    return p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    const-string v1, "2"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "1"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    goto :goto_1e

    :cond_1d
    return v0

    :cond_1e
    :goto_1e
    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    const-string v0, "^[0-9a-zA-Z_]+$"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->u:Ljava/lang/String;

    return-object p0
.end method

.method private b()V
    .registers 4

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f130227

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f130222

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V

    const v2, 0x7f13024b

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V

    const v2, 0x7f130225

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .registers 10

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->c(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    const v0, 0x7f130224

    const v1, 0x7f130223

    const/4 v2, 0x7

    const-string v3, "IPPSAppointJs"

    if-eqz p1, :cond_9f

    :try_start_f
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-nez v4, :cond_17

    goto/16 :goto_9f

    :cond_17
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    move-result v4

    if-lez v4, :cond_9b

    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_20
    invoke-interface {p1}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v4

    if-nez v4, :cond_87

    const-string v4, "_id"

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const-string v5, "content://com.android.calendar/events"

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    int-to-long v6, v4

    invoke-static {v5, v6, v7}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-static {v5, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v5

    if-nez v5, :cond_5e

    const-string v0, "provider uri invalid."

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->u:Ljava/lang/String;

    const/16 v4, 0x9

    invoke-direct {p0, v0, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v5, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    :try_end_58
    .catchall {:try_start_f .. :try_end_58} :catchall_5c

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-void

    :catchall_5c
    move-exception v0

    goto :goto_ba

    :cond_5e
    :try_start_5e
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6, v6}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_83

    const-string v0, "cancel failed: delete error"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->u:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    :try_end_7f
    .catchall {:try_start_5e .. :try_end_7f} :catchall_5c

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-void

    :cond_83
    :try_start_83
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_20

    :cond_87
    const-string v4, "cancel success"

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->u:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {p0, v4, v5, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v4, v6, v5}, Lcom/huawei/openalliance/ad/ppskit/aw;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    :try_end_9b
    .catchall {:try_start_83 .. :try_end_9b} :catchall_5c

    :cond_9b
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-void

    :cond_9f
    :goto_9f
    :try_start_9f
    const-string v4, "cancel success: not exist"

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->u:Ljava/lang/String;

    const/16 v5, 0x8

    invoke-direct {p0, v4, v5, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v4, v6, v5}, Lcom/huawei/openalliance/ad/ppskit/aw;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    :try_end_b4
    .catchall {:try_start_9f .. :try_end_b4} :catchall_5c

    if-eqz p1, :cond_e9

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-void

    :goto_ba
    :try_start_ba
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cancel failed: delete error= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->u:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    :try_end_e4
    .catchall {:try_start_ba .. :try_end_e4} :catchall_ea

    if-eqz p1, :cond_e9

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_e9
    return-void

    :catchall_ea
    move-exception v0

    if-eqz p1, :cond_f0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_f0
    throw v0
.end method

.method private c(Ljava/lang/String;)Landroid/database/Cursor;
    .registers 11

    const-string v1, "IPPSAppointJs"

    const/4 v2, 0x0

    :try_start_3
    const-string v0, "content://com.android.calendar/events"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string p1, "provider uri invalid."

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :catchall_17
    move-exception v0

    move-object p1, v0

    goto :goto_2d

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v6, "title=?"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_17

    return-object p1

    :goto_2d
    const-string v0, "query failed: error= "

    invoke-static {v0, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v2
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    return-object p0
.end method

.method private c()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->l:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string v0, "IPPSAppointJs"

    const-string v1, "cancel, request permissions"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->l:[Ljava/lang/String;

    const/16 v2, 0xc

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->t:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private d()V
    .registers 4

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f130227

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f13021f

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V

    const v2, 0x7f13024b

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V

    const v2, 0x7f13021d

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/aw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-object p0
.end method

.method private e()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->l:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    const-string v1, "IPPSAppointJs"

    if-nez v0, :cond_1d

    const-string v0, "request permissions"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->l:[Ljava/lang/String;

    const/16 v2, 0xb

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void

    :cond_1d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a()Z

    move-result v0

    if-eqz v0, :cond_3b

    const-string v0, "appoint failed: already appointed"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    const v1, 0x7f13021e

    const/4 v2, 0x3

    invoke-direct {p0, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_3b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;Ljava/lang/String;)V

    return-void
.end method

.method private f()I
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v0, "content://com.android.calendar/calendars"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    const/4 v0, -0x1

    if-nez v1, :cond_1d

    if-eqz v1, :cond_1c

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_1c
    return v0

    :cond_1d
    :try_start_1d
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    if-lez v2, :cond_36

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    const-string v0, "_id"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_30
    .catchall {:try_start_1d .. :try_end_30} :catchall_34

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return v0

    :catchall_34
    move-exception v0

    goto :goto_3a

    :cond_36
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return v0

    :goto_3a
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->e()V

    return-void
.end method

.method private g()J
    .registers 13

    const-string v0, "IPPSAppointJs"

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "account_name"

    const-string v3, "com.android.huawei"

    const-string v4, "account_type"

    const-string v5, "pps"

    const-wide/16 v6, -0x1

    :try_start_11
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v8

    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    const-string v10, "name"

    invoke-virtual {v9, v10, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v2, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v10, "calendar_displayName"

    const-string v11, "PPS\u8d26\u6237"

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v10, "calendar_color"

    const v11, -0xffff01

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "visible"

    invoke-virtual {v9, v10, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "calendar_access_level"

    const/16 v11, 0x2bc

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v10, "ownerAccount"

    invoke-virtual {v9, v10, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v10, "sync_events"

    invoke-virtual {v9, v10, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "calendar_timezone"

    invoke-virtual {v8}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v1, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "canOrganizerRespond"

    const/4 v8, 0x0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v9, v1, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v1, "content://com.android.calendar/calendars"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    const-string v8, "caller_is_syncadapter"

    const-string v10, "true"

    invoke-virtual {v1, v8, v10}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1, v4, v3}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1, v2, v5}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v2

    if-nez v2, :cond_93

    const-string v1, "provider uri invalid."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-wide v6

    :catchall_91
    move-exception v1

    goto :goto_a5

    :cond_93
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v1, v9}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_a0

    return-wide v6

    :cond_a0
    invoke-static {v1}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v0
    :try_end_a4
    .catchall {:try_start_11 .. :try_end_a4} :catchall_91

    return-wide v0

    :goto_a5
    const-string v2, "addCalendarAccount error: "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-wide v6
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    return-object p0
.end method

.method private h()I
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->f()I

    move-result v0

    if-ltz v0, :cond_7

    return v0

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->g()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_16

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->f()I

    move-result v0

    return v0

    :cond_16
    const/4 v0, -0x1

    return v0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->p:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    return-object p0
.end method

.method private i()Landroid/database/Cursor;
    .registers 14

    const-string v1, "IPPSAppointJs"

    const/4 v2, 0x0

    :try_start_3
    const-string v0, "content://com.android.calendar/events"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "provider uri invalid."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :catchall_17
    move-exception v0

    goto/16 :goto_d3

    :cond_1a
    const-string v6, "title=? and dtstart=? and dtend=?"

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->e()I

    move-result v0

    if-nez v0, :cond_69

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->c()J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->d()J

    move-result-wide v9

    invoke-virtual {v0, v9, v10}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v0, v5, v7}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    :cond_69
    new-instance v0, Ljava/util/Date;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->c()J

    move-result-wide v7

    invoke-direct {v0, v7, v8}, Ljava/util/Date;-><init>(J)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/util/Date;)J

    move-result-wide v7

    new-instance v0, Ljava/util/Date;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->d()J

    move-result-wide v9

    invoke-direct {v0, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/util/Date;)J

    move-result-wide v9

    cmp-long v0, v7, v9

    if-eqz v0, :cond_95

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->d()J

    move-result-wide v11

    cmp-long v0, v11, v9

    if-ltz v0, :cond_9e

    :cond_95
    const-string v0, "add one day"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/32 v11, 0x5265c00

    add-long/2addr v9, v11

    :cond_9e
    const-string v0, "startTime = %s   endTime= %s"

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v11, 0x2

    new-array v11, v11, [Ljava/lang/Object;

    const/4 v12, 0x0

    aput-object v3, v11, v12

    const/4 v3, 0x1

    aput-object v5, v11, v3

    invoke-static {v1, v0, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    filled-new-array {v0, v5, v7}, [Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_d2
    .catchall {:try_start_3 .. :try_end_d2} :catchall_17

    return-object v0

    :goto_d3
    const-string v3, "query failed: error= "

    invoke-static {v3, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v2
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;Ljava/lang/String;)V
    .registers 19

    move-object/from16 v1, p0

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->h()I

    move-result v2

    const v3, 0x7f130220

    const-string v4, "IPPSAppointJs"

    if-gez v2, :cond_27

    const-string v0, "appoint failed: get calendar account error"

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    const/4 v2, 0x6

    invoke-direct {v1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v4, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v3, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_27
    const/4 v5, 0x7

    :try_start_28
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    const-string v7, "title"

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->a()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "description"

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->h()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "eventLocation"

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->b()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "calendar_id"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v6, v7, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->e()I

    move-result v2
    :try_end_55
    .catchall {:try_start_28 .. :try_end_55} :catchall_95

    const-string v7, "eventTimezone"

    const-string v8, "dtend"

    const-string v9, "dtstart"

    if-nez v2, :cond_98

    :try_start_5d
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->c()J

    move-result-wide v10

    invoke-virtual {v2, v10, v11}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/Date;->getTime()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v6, v9, v10}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->d()J

    move-result-wide v9

    invoke-virtual {v2, v9, v10}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Date;->getTime()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v6, v8, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->f()Ljava/lang/String;

    move-result-object v2

    :goto_91
    invoke-virtual {v6, v7, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_d8

    :catchall_95
    move-exception v0

    goto/16 :goto_19e

    :cond_98
    new-instance v2, Ljava/util/Date;

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->c()J

    move-result-wide v10

    invoke-direct {v2, v10, v11}, Ljava/util/Date;-><init>(J)V

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/util/Date;)J

    move-result-wide v10

    new-instance v2, Ljava/util/Date;

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->d()J

    move-result-wide v12

    invoke-direct {v2, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/util/Date;)J

    move-result-wide v12

    cmp-long v2, v10, v12

    if-eqz v2, :cond_be

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->d()J

    move-result-wide v14

    cmp-long v2, v14, v12

    if-ltz v2, :cond_c7

    :cond_be
    const-string v2, "add one day"

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-wide/32 v14, 0x5265c00

    add-long/2addr v12, v14

    :cond_c7
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v6, v9, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v6, v8, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v2, "UTC"

    goto :goto_91

    :goto_d8
    const-string v2, "allDay"

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->e()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v2, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "hasAlarm"

    invoke-virtual {v6, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "guestsCanModify"

    invoke-virtual {v6, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "content://com.android.calendar/events"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v7, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-static {v7, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v7
    :try_end_fb
    .catchall {:try_start_5d .. :try_end_fb} :catchall_95

    const-string v8, "provider uri invalid."

    if-nez v7, :cond_113

    :try_start_ff
    invoke-static {v4, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    const/16 v2, 0x9

    invoke-direct {v1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v6, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v7, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v6, v7, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_113
    iget-object v7, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    invoke-virtual {v7, v2, v6}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_133

    const-string v0, "appoint failed: insert error"

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    invoke-direct {v1, v0, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v6, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v2, v6, v5}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_133
    const-string v6, "appoint success"

    invoke-static {v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    const/4 v7, 0x0

    const v9, 0x7f130221

    invoke-direct {v1, v6, v7, v9}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v6, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v7, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v9, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v6, v7, v9}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->g()Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_19d

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->g()Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ltz v6, :cond_19d

    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    const-string v7, "event_id"

    invoke-static {v2}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v6, v7, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v2, "minutes"

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->g()Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v2, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v2, "method"

    invoke-virtual {v6, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "content://com.android.calendar/reminders"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v2

    if-nez v2, :cond_18c

    invoke-static {v4, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_18c
    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->m:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0, v6}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_19d

    const-string v0, "add reminds error"

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_19d
    .catchall {:try_start_ff .. :try_end_19d} :catchall_95

    :cond_19d
    return-void

    :goto_19e
    const-string v2, "addCalendarEvent error: "

    invoke-static {v2, v4, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    invoke-direct {v1, v0, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object v0, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v3, v1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void
.end method

.method public a(ZZ)V
    .registers 5

    const-string v0, "IPPSAppointJs"

    if-eqz p1, :cond_2a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a()Z

    move-result p1

    if-eqz p1, :cond_22

    const-string p1, "appoint failed: already appointed"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    const p2, 0x7f13021e

    const/4 v0, 0x3

    invoke-direct {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;Ljava/lang/String;)V

    return-void

    :cond_2a
    const-string p1, "appoint failed: not allowed permissions"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x5

    if-eqz p2, :cond_3b

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    const v0, 0x7f130220

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    goto :goto_43

    :cond_3b
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/utils/bf$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :goto_43
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p2, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void
.end method

.method public a()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->i()Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_16

    :try_start_6
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_11

    if-lez v1, :cond_16

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    const/4 v0, 0x1

    return v0

    :catchall_11
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    throw v1

    :cond_16
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    :cond_1c
    return v1
.end method

.method public appoint(Ljava/lang/String;Ljava/lang/String;)V
    .registers 13
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "call appoint from js"

    const-string v1, "IPPSAppointJs"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "appoint failed: missing required parameters"

    const v3, 0x7f130220

    const/4 v4, 0x1

    if-eqz v0, :cond_23

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, p2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_23
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v5, 0x0

    if-eqz v0, :cond_33

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p1, v0, v5

    const-string v6, "appoint info= %s"

    invoke-static {v1, v6, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_33
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e

    const-string v0, "appoint, recall funcName is empty."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3e
    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    new-array v6, v5, [Ljava/lang/Class;

    invoke-static {p1, v0, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    if-nez p1, :cond_5a

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, p2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_5a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->h()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;)Z

    move-result v0

    if-nez v0, :cond_c1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->f()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7f

    goto :goto_c1

    :cond_7f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->c()J

    move-result-wide v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    cmp-long v0, v6, v8

    if-gez v0, :cond_9e

    const-string p1, "appoint failed: date start time before now"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x2

    invoke-direct {p0, p2, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p2, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_9e
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->e()I

    move-result v0

    if-eq v0, v4, :cond_ad

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->e()I

    move-result v0

    if-eqz v0, :cond_ad

    invoke-virtual {p1, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;->a(I)V

    :cond_ad
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->s:Lcom/huawei/openalliance/ad/ppskit/beans/AgendaBean;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->r:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-nez p1, :cond_bd

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->d()V

    return-void

    :cond_bd
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->e()V

    return-void

    :cond_c1
    :goto_c1
    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, p2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void
.end method

.method public b(ZZ)V
    .registers 5

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->t:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(Ljava/lang/String;)V

    return-void

    :cond_8
    const-string p1, "IPPSAppointJs"

    const-string v0, "cancel failed, permissions deny."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x5

    if-eqz p2, :cond_1b

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->u:Ljava/lang/String;

    const v0, 0x7f130223

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    goto :goto_23

    :cond_1b
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/utils/bf$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :goto_23
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p2, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void
.end method

.method public cancel(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "IPPSAppointJs"

    if-eqz v0, :cond_1e

    const-string p1, "cancel failed, title is empty."

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const p1, 0x7f130223

    invoke-direct {p0, p2, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->q:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->n:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void

    :cond_1e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_2e

    new-array v0, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "cancel title= %s"

    invoke-static {v2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2e
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_39

    const-string v0, "cancel, recall funcName is empty."

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_39
    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->u:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->t:Ljava/lang/String;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->o:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-nez p1, :cond_49

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b()V

    return-void

    :cond_49
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->c()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bf.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.bf$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bf$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bf.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.bf$2)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bf$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string p1, "IPPSAppointJs"

    const-string p2, "cancel failed: not allowed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;

    move-result-object p2

    const v0, 0x7f130223

    const/4 v1, 0x4

    invoke-static {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->e(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/aw;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->c(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->d(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bf.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.utils.bf$3)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bf$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$3;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$3;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->f(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bf.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.utils.bf$4)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bf$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$4;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string p1, "IPPSAppointJs"

    const-string p2, "appoint failed: not allowed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$4;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->g(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;

    move-result-object p2

    const v0, 0x7f130220

    const/4 v1, 0x4

    invoke-static {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$4;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->e(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/aw;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$4;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->c(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$4;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->d(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bf.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.utils.bf$5)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bf$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$5;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$5;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->g(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$5;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->h(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "javascript:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$5;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->g(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(5)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_32
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bf.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.utils.bf$6)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bf$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$6;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$6;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$6;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->h(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "javascript:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$6;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(5)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_32
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bf.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.utils.bf$7)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:I

.field final synthetic c:I

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/utils/bf;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;II)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->d:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->a:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->b:I

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->d:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->d:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->h(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "javascript:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_36
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->d:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->d(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bf;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-nez v0, :cond_56

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->d:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->i(Lcom/huawei/openalliance/ad/ppskit/utils/bf;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bf$7;->c:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_56
    return-void
.end method
