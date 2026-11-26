###### Class fh.i0 (fh.i0)
.class public final enum Lfh/i0;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lfh/i0;",
        ">;"
    }
.end annotation


# static fields
.field public static final e:Lfh/i0$a;

.field public static final f:Lcc/n;

.field public static final enum g:Lfh/i0;

.field public static final enum h:Lfh/i0;

.field public static final enum i:Lfh/i0;

.field public static final enum j:Lfh/i0;

.field public static final enum k:Lfh/i0;

.field public static final synthetic l:[Lfh/i0;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "-",
            "Lfh/i0$b;",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 43

    new-instance v0, Lfh/i0;

    const-string v1, "{KEY}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lfh/t;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lfh/t;-><init>(I)V

    const-string v4, "Token"

    invoke-direct {v0, v4, v3, v1, v2}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;)V

    new-instance v1, Lfh/i0;

    const-string v2, "${token}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v4, Lfh/v;

    invoke-direct {v4, v3}, Lfh/v;-><init>(I)V

    const-string v5, "TokenDollar"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v4}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;)V

    new-instance v7, Lfh/i0;

    const-string v2, "${START}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    new-instance v11, Lcg/o;

    invoke-direct {v11, v6}, Lcg/o;-><init>(I)V

    const-string v12, "${START:"

    const-string v13, "}"

    const-string v8, "Start"

    const/4 v9, 0x2

    invoke-direct/range {v7 .. v13}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lfh/i0;->g:Lfh/i0;

    new-instance v8, Lfh/i0;

    const-string v2, "{utc}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    new-instance v12, Lcg/p;

    invoke-direct {v12, v6}, Lcg/p;-><init>(I)V

    const-string v13, "{utc:"

    const-string v14, "}"

    const-string v9, "StartUtc"

    const/4 v10, 0x3

    invoke-direct/range {v8 .. v14}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v9, Lfh/i0;

    const-string v2, "{start_iso}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    new-instance v13, Lcg/q;

    invoke-direct {v13, v6}, Lcg/q;-><init>(I)V

    const-string v14, "{start_iso:"

    const-string v15, "}"

    const-string v10, "StartISO"

    const/4 v11, 0x4

    invoke-direct/range {v9 .. v15}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v10, Lfh/i0;

    const-string v2, "${END}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    new-instance v14, Lfh/e0;

    invoke-direct {v14, v3}, Lfh/e0;-><init>(I)V

    const-string v15, "${END:"

    const-string v16, "}"

    const-string v11, "End"

    const/4 v12, 0x5

    invoke-direct/range {v10 .. v16}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v10, Lfh/i0;->h:Lfh/i0;

    new-instance v11, Lfh/i0;

    const-string v2, "{utcend}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    new-instance v15, Lfh/f0;

    invoke-direct {v15, v3}, Lfh/f0;-><init>(I)V

    const-string v16, "{utcend:"

    const-string v17, "}"

    const-string v12, "EndUtcend"

    const/4 v13, 0x6

    invoke-direct/range {v11 .. v17}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Lfh/i0;

    const-string v2, "{end_iso}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    new-instance v2, Lfh/g0;

    invoke-direct {v2, v3}, Lfh/g0;-><init>(I)V

    const-string v17, "{end_iso:"

    const-string v18, "}"

    const-string v13, "EndISO"

    const/4 v14, 0x7

    move-object/from16 v16, v2

    invoke-direct/range {v12 .. v18}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v13, Lfh/i0;

    const-string v2, "${TIMESTAMP}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    new-instance v2, Lfh/h0;

    invoke-direct {v2, v3}, Lfh/h0;-><init>(I)V

    const-string v18, "${TIMESTAMP:"

    const-string v19, "}"

    const-string v14, "Now"

    const/16 v15, 0x8

    move-object/from16 v17, v2

    invoke-direct/range {v13 .. v19}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v13, Lfh/i0;->i:Lfh/i0;

    new-instance v14, Lfh/i0;

    const-string v2, "{current_utc}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v17

    new-instance v2, Lah/g0;

    invoke-direct {v2, v6}, Lah/g0;-><init>(I)V

    const-string v19, "{current_utc:"

    const-string v20, "}"

    const-string v15, "CurrentUtc"

    const/16 v16, 0x9

    move-object/from16 v18, v2

    invoke-direct/range {v14 .. v20}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v15, Lfh/i0;

    const-string v2, "{now_iso}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v18

    new-instance v2, Lcg/m;

    invoke-direct {v2, v6}, Lcg/m;-><init>(I)V

    const-string v20, "{now_iso:"

    const-string v21, "}"

    const-string v16, "NowISO"

    const/16 v17, 0xa

    move-object/from16 v19, v2

    invoke-direct/range {v15 .. v21}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v16, Lfh/i0;

    const-string v2, "${OFFSET}"

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v19

    new-instance v2, Lfh/t;

    invoke-direct {v2, v6}, Lfh/t;-><init>(I)V

    const-string v21, "${OFFSET:"

    const-string v22, "}"

    const-string v17, "Offset"

    const/16 v18, 0xb

    move-object/from16 v20, v2

    invoke-direct/range {v16 .. v22}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lfh/i0;

    const-string v4, "${login}"

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    new-instance v5, Lfh/u;

    invoke-direct {v5, v6}, Lfh/u;-><init>(I)V

    const-string v3, "Login"

    const/16 v6, 0xc

    invoke-direct {v2, v3, v6, v4, v5}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;)V

    new-instance v3, Lfh/i0;

    const-string v4, "${password}"

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    new-instance v5, Lfh/v;

    const/4 v6, 0x1

    const/16 v19, 0xc

    invoke-direct {v5, v6}, Lfh/v;-><init>(I)V

    const-string v6, "Pass"

    move-object/from16 v20, v0

    const/16 v0, 0xd

    invoke-direct {v3, v6, v0, v4, v5}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;)V

    new-instance v4, Lfh/i0;

    const-string v5, "${DURATION}"

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    new-instance v6, Lfh/w;

    const/4 v0, 0x1

    const/16 v21, 0xd

    invoke-direct {v6, v0}, Lfh/w;-><init>(I)V

    const-string v0, "Duration"

    move-object/from16 v22, v1

    const/16 v1, 0xe

    invoke-direct {v4, v0, v1, v5, v6}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;)V

    sput-object v4, Lfh/i0;->j:Lfh/i0;

    new-instance v0, Lfh/i0;

    const-string v5, "${DURMIN}"

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    new-instance v6, Lfh/x;

    const/4 v1, 0x1

    const/16 v23, 0xe

    invoke-direct {v6, v1}, Lfh/x;-><init>(I)V

    const-string v1, "DurationMin"

    move-object/from16 v24, v2

    const/16 v2, 0xf

    invoke-direct {v0, v1, v2, v5, v6}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;)V

    sput-object v0, Lfh/i0;->k:Lfh/i0;

    new-instance v25, Lfh/i0;

    const-string v1, "${start-year}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v28

    new-instance v1, Lfh/y;

    const/4 v6, 0x1

    invoke-direct {v1, v6}, Lfh/y;-><init>(I)V

    const-string v30, "${start-year:"

    const-string v31, "}"

    const-string v26, "StartYear"

    const/16 v27, 0x10

    move-object/from16 v29, v1

    invoke-direct/range {v25 .. v31}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v26, Lfh/i0;

    const-string v1, "${end-year}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v29

    new-instance v1, Lfh/z;

    invoke-direct {v1, v6}, Lfh/z;-><init>(I)V

    const-string v31, "${end-year:"

    const-string v32, "}"

    const-string v27, "EndYear"

    const/16 v28, 0x11

    move-object/from16 v30, v1

    invoke-direct/range {v26 .. v32}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v27, Lfh/i0;

    const-string v1, "${start-mon}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v30

    new-instance v1, Lfh/a0;

    invoke-direct {v1, v6}, Lfh/a0;-><init>(I)V

    const-string v32, "${start-mon:"

    const-string v33, "}"

    const-string v28, "StartMon"

    const/16 v29, 0x12

    move-object/from16 v31, v1

    invoke-direct/range {v27 .. v33}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v28, Lfh/i0;

    const-string v1, "${end-mon}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v31

    new-instance v1, Lfh/u;

    const/4 v5, 0x0

    invoke-direct {v1, v5}, Lfh/u;-><init>(I)V

    const-string v33, "${end-mon:"

    const-string v34, "}"

    const-string v29, "EndMon"

    const/16 v30, 0x13

    move-object/from16 v32, v1

    invoke-direct/range {v28 .. v34}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v29, Lfh/i0;

    const-string v1, "${start-day}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v32

    new-instance v1, Lfh/w;

    invoke-direct {v1, v5}, Lfh/w;-><init>(I)V

    const-string v34, "${start-day:"

    const-string v35, "}"

    const-string v30, "StartDay"

    const/16 v31, 0x14

    move-object/from16 v33, v1

    invoke-direct/range {v29 .. v35}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v30, Lfh/i0;

    const-string v1, "${end-day}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v33

    new-instance v1, Lfh/x;

    invoke-direct {v1, v5}, Lfh/x;-><init>(I)V

    const-string v35, "${end-day:"

    const-string v36, "}"

    const-string v31, "EndDay"

    const/16 v32, 0x15

    move-object/from16 v34, v1

    invoke-direct/range {v30 .. v36}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v31, Lfh/i0;

    const-string v1, "${start-hour}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v34

    new-instance v1, Lfh/y;

    invoke-direct {v1, v5}, Lfh/y;-><init>(I)V

    const-string v36, "${start-hour:"

    const-string v37, "}"

    const-string v32, "StartHour"

    const/16 v33, 0x16

    move-object/from16 v35, v1

    invoke-direct/range {v31 .. v37}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v32, Lfh/i0;

    const-string v1, "${end-hour}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v35

    new-instance v1, Lfh/z;

    invoke-direct {v1, v5}, Lfh/z;-><init>(I)V

    const-string v37, "${end-hour:"

    const-string v38, "}"

    const-string v33, "EndHour"

    const/16 v34, 0x17

    move-object/from16 v36, v1

    invoke-direct/range {v32 .. v38}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v33, Lfh/i0;

    const-string v1, "${start-min}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v36

    new-instance v1, Lfh/a0;

    invoke-direct {v1, v5}, Lfh/a0;-><init>(I)V

    const-string v38, "${start-min:"

    const-string v39, "}"

    const-string v34, "StartMin"

    const/16 v35, 0x18

    move-object/from16 v37, v1

    invoke-direct/range {v33 .. v39}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v34, Lfh/i0;

    const-string v1, "${end-min}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v37

    new-instance v1, Lfh/b0;

    invoke-direct {v1, v5}, Lfh/b0;-><init>(I)V

    const-string v39, "${end-min:"

    const-string v40, "}"

    const-string v35, "EndMin"

    const/16 v36, 0x19

    move-object/from16 v38, v1

    invoke-direct/range {v34 .. v40}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v35, Lfh/i0;

    const-string v1, "${start-sec}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v38

    new-instance v1, Lfh/c0;

    invoke-direct {v1, v5}, Lfh/c0;-><init>(I)V

    const-string v40, "${start-sec:"

    const-string v41, "}"

    const-string v36, "StartSec"

    const/16 v37, 0x1a

    move-object/from16 v39, v1

    invoke-direct/range {v35 .. v41}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v36, Lfh/i0;

    const-string v1, "${end-sec}"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v39

    new-instance v40, Lfh/d0;

    invoke-direct/range {v40 .. v40}, Ljava/lang/Object;-><init>()V

    const-string v41, "${end-sec:"

    const-string v42, "}"

    const-string v37, "EndSec"

    const/16 v38, 0x1b

    invoke-direct/range {v36 .. v42}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x1c

    new-array v1, v1, [Lfh/i0;

    const/16 v17, 0x0

    aput-object v20, v1, v17

    const/16 v18, 0x1

    aput-object v22, v1, v18

    const/4 v5, 0x2

    aput-object v7, v1, v5

    const/4 v6, 0x3

    aput-object v8, v1, v6

    const/4 v6, 0x4

    aput-object v9, v1, v6

    const/4 v6, 0x5

    aput-object v10, v1, v6

    const/4 v6, 0x6

    aput-object v11, v1, v6

    const/4 v6, 0x7

    aput-object v12, v1, v6

    const/16 v6, 0x8

    aput-object v13, v1, v6

    const/16 v6, 0x9

    aput-object v14, v1, v6

    const/16 v6, 0xa

    aput-object v15, v1, v6

    const/16 v6, 0xb

    aput-object v16, v1, v6

    aput-object v24, v1, v19

    aput-object v3, v1, v21

    aput-object v4, v1, v23

    aput-object v0, v1, v2

    const/16 v0, 0x10

    aput-object v25, v1, v0

    const/16 v0, 0x11

    aput-object v26, v1, v0

    const/16 v0, 0x12

    aput-object v27, v1, v0

    const/16 v0, 0x13

    aput-object v28, v1, v0

    const/16 v0, 0x14

    aput-object v29, v1, v0

    const/16 v0, 0x15

    aput-object v30, v1, v0

    const/16 v0, 0x16

    aput-object v31, v1, v0

    const/16 v0, 0x17

    aput-object v32, v1, v0

    const/16 v0, 0x18

    aput-object v33, v1, v0

    const/16 v0, 0x19

    aput-object v34, v1, v0

    const/16 v0, 0x1a

    aput-object v35, v1, v0

    const/16 v0, 0x1b

    aput-object v36, v1, v0

    sput-object v1, Lfh/i0;->l:[Lfh/i0;

    new-instance v0, Lfh/i0$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lfh/i0;->e:Lfh/i0$a;

    new-instance v0, Lag/e0;

    invoke-direct {v0, v5}, Lag/e0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lfh/i0;->f:Lcc/n;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILjava/util/List;Lpc/p;)V
    .registers 12

    const/4 v6, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lfh/i0;-><init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/util/List;Lpc/p;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lpc/p<",
            "-",
            "Lfh/i0$b;",
            "-",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lfh/i0;->a:Ljava/util/List;

    iput-object p4, p0, Lfh/i0;->b:Lpc/p;

    iput-object p5, p0, Lfh/i0;->c:Ljava/lang/String;

    iput-object p6, p0, Lfh/i0;->d:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lfh/i0;
    .registers 2

    const-class v0, Lfh/i0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lfh/i0;

    return-object p0
.end method

.method public static values()[Lfh/i0;
    .registers 1

    sget-object v0, Lfh/i0;->l:[Lfh/i0;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lfh/i0;

    return-object v0
.end method


# virtual methods
.method public final k()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lfh/i0;->a:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

###### Class fh.i0.a (fh.i0$a)
.class public final Lfh/i0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)I
    .registers 5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    invoke-static {p0}, Lxc/o;->p0(Ljava/lang/CharSequence;)C

    move-result v0

    const/16 v2, 0x64

    const/4 v3, 0x1

    if-eq v0, v2, :cond_43

    const/16 v2, 0x68

    if-eq v0, v2, :cond_33

    const/16 v2, 0x6d

    if-eq v0, v2, :cond_23

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lcc/j;

    invoke-direct {v2, p0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_53

    :cond_23
    invoke-static {v3, p0}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lcc/j;

    invoke-direct {v2, p0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_53

    :cond_33
    invoke-static {v3, p0}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xe10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lcc/j;

    invoke-direct {v2, p0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_53

    :cond_43
    invoke-static {v3, p0}, Lxc/o;->o0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const v0, 0x15180

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, Lcc/j;

    invoke-direct {v2, p0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_53
    iget-object p0, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    iget-object v0, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/16 v2, 0xa

    invoke-static {v2, p0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_6b

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_6b
    mul-int v1, v1, v0

    return v1
.end method

.method public static b(Ljava/lang/String;Lfh/i0$b;)Ljava/lang/String;
    .registers 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "}}"

    const-string v3, "{{shift:"

    :try_start_8
    const-string v5, "%24"

    const-string v6, "%7B"

    const/16 v7, 0x25

    invoke-static {v1, v7}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v7

    const/4 v8, 0x1

    if-nez v7, :cond_16

    goto :goto_22

    :cond_16
    invoke-static {v1, v6, v8}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_24

    invoke-static {v1, v5, v8}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-nez v7, :cond_24

    :goto_22
    move-object v5, v1

    goto :goto_38

    :cond_24
    const-string v7, "{"

    invoke-static {v1, v6, v7, v8}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    const-string v7, "%7D"

    const-string v9, "}"

    invoke-static {v6, v7, v9, v8}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    const-string v7, "$"

    invoke-static {v6, v5, v7, v8}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    :goto_38
    const/4 v6, 0x0

    invoke-static {v5, v3, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_3d} :catch_9b

    const-string v9, ""

    const/4 v10, 0x2

    if-eqz v7, :cond_b5

    :try_start_42
    invoke-static {v5, v3}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_b5

    invoke-static {v5, v3}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v7, "{{"

    invoke-static {v3, v7}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v2}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v7, ":"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x6

    invoke-static {v2, v7, v6, v11}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v11, "start"

    invoke-static {v7, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_9f

    iget v7, v0, Lfh/i0$b;->b:I

    invoke-static {v2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v7, v2

    iput v7, v0, Lfh/i0$b;->b:I

    invoke-static {v5, v3, v9, v6}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    :goto_99
    const/4 v2, 0x1

    goto :goto_b6

    :catch_9b
    move-exception v0

    const/4 v12, 0x0

    goto/16 :goto_149

    :cond_9f
    const-string v11, "end"

    invoke-static {v7, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b5

    iget v7, v0, Lfh/i0$b;->c:I

    invoke-static {v2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v7, v2

    iput v7, v0, Lfh/i0$b;->c:I

    invoke-static {v5, v3, v9, v6}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    goto :goto_99

    :cond_b5
    const/4 v2, 0x0

    :goto_b6
    sget-object v3, Lfh/i0;->f:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lfh/i0;

    array-length v7, v3

    const/4 v11, 0x0

    :goto_c0
    if-ge v11, v7, :cond_10b

    aget-object v12, v3, v11

    iget-object v13, v12, Lfh/i0;->c:Ljava/lang/String;

    iget-object v14, v12, Lfh/i0;->d:Ljava/lang/String;

    if-eqz v13, :cond_107

    if-eqz v14, :cond_107

    :goto_cc
    invoke-static {v5, v13, v8}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v15

    if-eqz v15, :cond_107

    invoke-static {v5, v13, v6, v8, v10}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v15

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v16

    add-int v10, v15, v16

    invoke-static {v5, v14, v10, v6}, Lxc/n;->E(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result v10

    const/4 v4, -0x1

    if-eq v10, v4, :cond_107

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v15

    invoke-virtual {v5, v2, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v10, v4

    invoke-virtual {v5, v15, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    iget-object v10, v12, Lfh/i0;->b:Lpc/p;

    invoke-interface {v10, v0, v2}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_100

    move-object v2, v9

    :cond_100
    invoke-static {v5, v4, v2, v6}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x1

    const/4 v10, 0x2

    goto :goto_cc

    :cond_107
    add-int/lit8 v11, v11, 0x1

    const/4 v10, 0x2

    goto :goto_c0

    :cond_10b
    sget-object v3, Lfh/i0;->f:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lfh/i0;

    array-length v4, v3

    :goto_114
    if-ge v6, v4, :cond_145

    aget-object v7, v3, v6

    iget-object v10, v7, Lfh/i0;->a:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_11e
    :goto_11e
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_142

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v5, v11, v8}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-eqz v12, :cond_11e

    iget-object v2, v7, Lfh/i0;->b:Lpc/p;

    const/4 v12, 0x0

    invoke-interface {v2, v0, v12}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_13c

    move-object v2, v9

    :cond_13c
    invoke-static {v5, v11, v2, v8}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5
    :try_end_140
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_140} :catch_9b

    const/4 v2, 0x1

    goto :goto_11e

    :cond_142
    add-int/lit8 v6, v6, 0x1

    goto :goto_114

    :cond_145
    if-eqz v2, :cond_148

    return-object v5

    :cond_148
    return-object v1

    :goto_149
    invoke-static {v0, v12}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v1
.end method

###### Class fh.i0.b (fh.i0$b)
.class public final Lfh/i0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Log/a0$a;

.field public b:I

.field public c:I


# direct methods
.method public constructor <init>(Log/a0$a;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfh/i0$b;->a:Log/a0$a;

    iput p2, p0, Lfh/i0$b;->b:I

    iput p3, p0, Lfh/i0$b;->c:I

    return-void
.end method
