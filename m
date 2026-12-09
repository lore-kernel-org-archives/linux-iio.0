Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817697;
	b=P0FEPsqrettkgzSIvZxl1iX9sdPPrdDTOEOLMoAbutgihrNofXpbnVvQUUpOFUVytWea
	 y8LiItSewHUbGhsEBRrSiRGyJJdEQuGq3LI58dKFSMz9ff1vWecebLIElWTCXxq2+sgPC
	 LQx2A/Gz2B9T9QQaDznNLIFBC0G7WzOQGMX37gLt2N7DWyNSHt+7+GwpdgQpimUfuFxdD
	 jG/2VAajwG0LvK4oAGvLN+FCxyg5zv+5oQZeyTZaQuo9HO60/dJSKrjdBvhR6dh2NCIkf
	 2Wqn9gcNasadLfmz67pBp/4OOGJUdBfxHZTsJIf24cwFYD9mnEEWZcSqeX3DTPV23Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817697;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mg2jnVeG9iOve/kxNoBrrHTagE+pLx3L9OUJeZcbqsE=;
	b=wtI2qp3/ONc8PeRgSRcm4SrEGyYpW5PI//2RM+LTE63UMA852HadyBT2bCubiUhAKyXk
	 YrVrrKVA3eajOOaGSYPTfD0l0uOGdKmSXKSv3EBSz/s3BWyx9WIVyL7OUHQfPSrAnLMXT
	 O9AVWu8o/7hEY0ODlx4mZOOrfk5v2DKzZp7Hb5T9ZPLSCU7Dc4/c7Loit5/fgymiZsHcG
	 8CIBMJoTycL3U7oyja6CVNu2yRKT7JaFm3QBZw6gtQLeDJSKo3LMFtbX/qDLydkARDsWQ
	 AjXnlqJD6kuVBx3hjNKuqCSR6H2qnD0v7qs/dxE3aAlD5N2EtE2rLKMB40XdoXIT+4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nWpZ3aFl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.36
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011036.outbound.protection.outlook.com [52.101.125.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D82606A33E;
	Wed,  9 Dec 2026 12:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D82606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=nWpZ3aFl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HDecQGijn0sQndIAbRIkfLgqJCPBZLhUd/PuL7ftbsgE4Dsmc2sr5ziDyGPBZIIa3tBgq/FdielU32K/M1Bqm0MbAK7ejkhzxpM4vrRizOMk4gtoRipeqGi8lQUOJdTLrGZD2hnmtNVqhgfF5grYf3hz2vJCrAAVhrvpiyoMEM5uw7YprHAH9PDJGuqbES6Gy3Ny/UkrYZ3anTu7//0HEAlvaWTGW8/VE98/cYKzWTDHOGsXMeu8SpPBG7S1FJNREDo80bzXR1HC8ZVU1nFejkUE2NTxxKONlyhXO7q6yJfzSO2mTed8QyxKCqvMKiJL1dvJ7EoAvHD5O/cFEUKAdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mg2jnVeG9iOve/kxNoBrrHTagE+pLx3L9OUJeZcbqsE=;
 b=R5fCWthZem6eXOAiFclYeHta+8vmZPkg5kbLVMIMbI9l/dy2i2E3SupKexSyqoA6K5MvON2gAJPJfSnOSKrfnJLTqQJc5Kgd35eBCnbKDD1sV7Z9Uvb/Uleg+FbAsMT5E986vRH0yKV6oHTBivtdrun2MshiwMSUkvzmniPMjvRzPYd/0gehYWz2zeRjlAqiHvsDaPZQi007Ivc4CJQJ/y1xRbEjgslQGPSMHgbLPtYV4iIJ37gZ4IM+ymY4CyDRT+F3HDujMIxP3hGRESBngs8kroy+sF2/6xHX+zzPWaKBz7rNAOmj6AHO0OAqbIuO9oCwuCrU8ZDF7oqPI/afvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mg2jnVeG9iOve/kxNoBrrHTagE+pLx3L9OUJeZcbqsE=;
 b=nWpZ3aFlu4SM9qbnQ7+YZfigkZ6LZQtxZBKSZEJLxNiGe8bRxz4X72Bk1X0azg/X/8aM1aFc5MUwa4evX7UU2Z/tCHD2nDRW+2NCbB7aW5FMBA8jeGVbxWEqeOI9N2I3ZkpMfbfltdxIfRqG/+j6+aIfo9mI4jPBIxpWwaJJncw=
Received: from TY4P286CA0050.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:36e::19)
 by OSCPR01MB16453.jpnprd01.prod.outlook.com (2603:1096:604:345::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 12:01:29 +0000
Received: from TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e:cafe::93) by TY4P286CA0050.outlook.office365.com
 (2603:1096:405:36e::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed, 9
 Dec 2026 12:01:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005622.mail.protection.outlook.com (10.167.240.53) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:28 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 02AE83000247;
	Wed,  9 Dec 2026 21:01:25 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 13/16] counter: rz-mtu3-cnt: keep LWA in sync with usage
Date: Wed,  9 Dec 2026 13:59:36 +0200
Message-ID: <20261209115939.3587933-14-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY2PEPF00005622:EE_|OSCPR01MB16453:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: c2b3dd79-499b-49ec-1198-08df55ec27f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	tXT6BQ8SVHBemFeTVufid5r6TOIMYYogP/wW+Bcs7lGt2nu0ScaJKX7ROQA3zvA/xwqsuho5nAYoDqVsph2pieF66XpiSh8y/y2wPijbgcYQINm+HJOGTcV5Ve/7yteewYc+pCUrReeQyX9/TWE0DiCQmysMnesXIppXw3lRl76DHdh2dTw5+1zJVjeRweFtVwWb5y2W8HeOVWMcFV0VVuf1LExmypUZDd49SXsSm6kMIVBtYDcd/ADmIw5n/Bauk5A9xapt0oV6JAV5lVfKQSSsWbl2NzoqBzDoK5tRHB6kJprKmLrA6lSfE084XJ9hYSMPHj2xa+JGUegsSH9g09+NiVf+UJBuNQ7VKkbGOAeaUxDWyo/syh0msZ6GCu+GX+06Putf/CNwvEdZRGdA+OFoE2vHjV9Ow2DEEWaw7o+BNhe9rwTMinOalahAeKO+QbZpDTeZ7z89IpAiGXy/M0WxL11ft0wPzypwFJ8PlpUIFy2XqgDsqIewUvg7LAt5qn7dFE0v7Zh0Mz3koc2J+6L7anyJgr9UBL3vW0W9TVNxTW387Pz07qxr3X66CoPqNRhtQ/j5W9Z57iYstMXhADuLId3qTYJdhT0WuaTnG8GDfK330OS5cr72QiTyUxahTb6qw26YrKFicLSyfj3+B8RidPz9SizkchIEoryW6yTmSdw62431eDb9hP2s5HRXN8s+S9gOvQuWyFeTkIP9Vg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AlxImtuLYG+cNQ5yBnY3w6+DjQAo+xTA/Ht9iglWsrGUJs8vpn8V6zScw/or+jzJrdARcGa/2kz/BmL8uDIgX1z4CCx9PDpmV5h7US6oD8pz8DnVA0ibSNrts4UrCyUA5mS7NjGfRlFiuWIes0iF7HiYWu1lmsHASOsXgFK4Q+sCUU+0e2o66hVx/BCz0MonyAtqRPgKKbavsO1YCQ+FArotx3BBuCvtwkGt9yLaiODy1WYg7xLMEUAF9TAjfNfqP0cNS3p2GC9TV5lxoK0+IscVO6Wpn9XOKZ9YUMXlOGlV6Mq4vJCKYtCvGKzu7ZXDuy96VEp1MjbELhebrtgkS6mOAOcd07X5oz68uZoIRTHV+tp1fzv2vRKOd37hz45NqpMc4lobvOci5QThovFa/lORF6B1qLCA76Pbd46bMBBgg/TNTXNPqTaUgpfUQZmt
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:28.0347
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c2b3dd79-499b-49ec-1198-08df55ec27f4
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB16453

LWA is enabled/disabled by writing 1/0 to the cascade_counts_enable
sysfs entry.

The 32-bit channel cannot function without LWA being enabled, and the
16-bit channels cannot function with LWA enabled. Count and ceiling
accesses fail with -EBUSY if LWA does not match the count in use, so
users have to write the matching value to cascade_counts_enable first.

PWM mode cannot function with LWA enabled.

It is possible to accidentally leave LWA enabled while trying to use PWM
mode, leading to unintended access to the TGRA or TGRB registers of
MTU1 and MTU2, which should not be accessed while LWA is enabled.

It is also possible to toggle LWA while PWM is enabled on MTU2, as the
checks inside rz_mtu3_lock_if_ch0_is_enabled() do not check if MTU2 is
busy, even if this setting affects MTU2.

Set LWA when enabling the 32-bit count so users can use it without first
writing cascade_counts_enable. Clear LWA when disabling the 32-bit count
to allow subsequent use of the 16-bit counts and PWM.

Remove rz_mtu3_is_counter_invalid() checks as it is now guaranteed
that LWA has the proper value if a count is enabled.

This also drops the busy check that rz_mtu3_lock_if_counter_is_valid()
carried. A count cannot be enabled without the underlying MTU channel
being claimed as busy by the count driver itself, so the check is
redundant.

Keep the cascade_counts_enable sysfs entry for ABI compatibility.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * no changes

V4:
 * refer to LWA in the subject
 * explain the -EBUSY errors on LWA mismatch
 * explain use of the counts without writing cascade_counts_enable
 * clear LWA when initializing 16-bit counts

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::cascade_counts_enable documentation
 * move rz_mtu3_set_lwa() call after rz_mtu3_disable()
 * mention the removed busy check in the message

 drivers/counter/rz-mtu3-cnt.c | 96 +++++++----------------------------
 1 file changed, 19 insertions(+), 77 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 98f64c2cd6eb..8d17f596eb8f 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -71,6 +71,7 @@
  * @timer_mode: Cache for timer mode values
  * @mtclkc_mtclkd: Cache for external input phase clock select value
  * @direction: Cache for direction values
+ * @cascade_enable: Cache for cascade_counts_enable value
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
@@ -81,6 +82,7 @@ struct rz_mtu3_cnt {
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool direction[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool mtclkc_mtclkd;
+	bool cascade_enable;
 };
 
 static const enum counter_function rz_mtu3_count_functions[] = {
@@ -102,44 +104,6 @@ static inline struct rz_mtu3_channel *rz_mtu3_get_ch(struct counter_device *coun
 	return &priv->ch[ch_id];
 }
 
-static bool rz_mtu3_is_counter_invalid(struct counter_device *counter, int id)
-{
-	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	unsigned long tmdr;
-
-	pm_runtime_get_sync(counter->parent);
-	tmdr = rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
-	pm_runtime_put(counter->parent);
-
-	if (id == RZ_MTU3_32_BIT_CH && test_bit(RZ_MTU3_TMDR3_LWA, &tmdr))
-		return false;
-
-	if (id != RZ_MTU3_32_BIT_CH && !test_bit(RZ_MTU3_TMDR3_LWA, &tmdr))
-		return false;
-
-	return true;
-}
-
-static int rz_mtu3_lock_if_counter_is_valid(struct counter_device *counter,
-					    struct rz_mtu3_channel *const ch,
-					    struct rz_mtu3_cnt *const priv,
-					    int id)
-{
-	mutex_lock(&priv->lock);
-
-	if (ch->is_busy && !priv->count_is_enabled[id]) {
-		mutex_unlock(&priv->lock);
-		return -EINVAL;
-	}
-
-	if (rz_mtu3_is_counter_invalid(counter, id)) {
-		mutex_unlock(&priv->lock);
-		return -EBUSY;
-	}
-
-	return 0;
-}
-
 static int rz_mtu3_lock_if_count_is_enabled(struct rz_mtu3_channel *const ch,
 					    struct rz_mtu3_cnt *const priv,
 					    int id)
@@ -202,17 +166,19 @@ static bool rz_mtu3_get_direction(struct rz_mtu3_channel *const ch)
 	return !!(tsr & RZ_MTU3_TSR_TCFD);
 }
 
+static void rz_mtu3_set_lwa(struct rz_mtu3_channel *const ch, bool enable)
+{
+	rz_mtu3_shared_reg_update_bit(ch, RZ_MTU3_TMDR3, RZ_MTU3_TMDR3_LWA,
+				      enable);
+}
+
 static int rz_mtu3_count_read(struct counter_device *counter,
 			      struct counter_count *count, u64 *val)
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
-
-	ret = rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
-	if (ret)
-		return ret;
 
+	mutex_lock(&priv->lock);
 	if (priv->count_is_enabled[count->id])
 		priv->count[count->id] = rz_mtu3_get_count(ch, count->id);
 	*val = priv->count[count->id];
@@ -227,15 +193,11 @@ static int rz_mtu3_count_write(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	u32 count_val = val;
-	int ret;
 
 	if (count->id != RZ_MTU3_32_BIT_CH)
 		count_val &= U16_MAX;
 
-	ret = rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
-	if (ret)
-		return ret;
-
+	mutex_lock(&priv->lock);
 	if (priv->count_is_enabled[count->id])
 		rz_mtu3_set_count(ch, count->id, count_val);
 	priv->count[count->id] = count_val;
@@ -354,14 +316,9 @@ static int rz_mtu3_count_ceiling_read(struct counter_device *counter,
 				      struct counter_count *count,
 				      u64 *ceiling)
 {
-	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
-
-	ret = rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
-	if (ret)
-		return ret;
 
+	mutex_lock(&priv->lock);
 	*ceiling = priv->ceiling[count->id];
 	mutex_unlock(&priv->lock);
 	return 0;
@@ -373,11 +330,8 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
 
-	ret = rz_mtu3_lock_if_counter_is_valid(counter, ch, priv, count->id);
-	if (ret)
-		return ret;
+	mutex_lock(&priv->lock);
 
 	switch (count->id) {
 	case RZ_MTU3_16_BIT_MTU1_CH:
@@ -414,6 +368,7 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+	rz_mtu3_set_lwa(ch1, true);
 
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
 			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
@@ -436,6 +391,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 
 	if (id == RZ_MTU3_16_BIT_MTU2_CH)
 		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+	rz_mtu3_set_lwa(ch, false);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
 	rz_mtu3_set_count(ch, id, priv->count[id]);
@@ -492,6 +448,7 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	if (id == RZ_MTU3_32_BIT_CH) {
 		rz_mtu3_disable(ch2);
 		rz_mtu3_disable(ch1);
+		rz_mtu3_set_lwa(ch1, false);
 		rz_mtu3_release_channel(ch2);
 		rz_mtu3_release_channel(ch1);
 	} else {
@@ -559,17 +516,9 @@ static int rz_mtu3_cascade_counts_enable_get(struct counter_device *counter,
 					     u8 *cascade_enable)
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	unsigned long tmdr;
-	int ret;
 
-	ret = rz_mtu3_lock_if_ch0_is_enabled(priv);
-	if (ret)
-		return ret;
-
-	pm_runtime_get_sync(counter->parent);
-	tmdr = rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
-	pm_runtime_put(counter->parent);
-	*cascade_enable = test_bit(RZ_MTU3_TMDR3_LWA, &tmdr);
+	mutex_lock(&priv->lock);
+	*cascade_enable = priv->cascade_enable;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -579,16 +528,9 @@ static int rz_mtu3_cascade_counts_enable_set(struct counter_device *counter,
 					     u8 cascade_enable)
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
 
-	ret = rz_mtu3_lock_if_ch0_is_enabled(priv);
-	if (ret)
-		return ret;
-
-	pm_runtime_get_sync(counter->parent);
-	rz_mtu3_shared_reg_update_bit(priv->ch, RZ_MTU3_TMDR3,
-				      RZ_MTU3_TMDR3_LWA, cascade_enable);
-	pm_runtime_put(counter->parent);
+	mutex_lock(&priv->lock);
+	priv->cascade_enable = cascade_enable;
 	mutex_unlock(&priv->lock);
 
 	return 0;
-- 
2.56.1
