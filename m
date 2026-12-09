Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817701;
	b=qO/SU/LhFn8rLPIWlqC5DNL0EKQWsAVbHcmLhberHy21GATwmy9o6XJQ/WjcozBWVZ1s
	 sgP0c5hL4lVQq/gkXE2zRQJ6y4WsK0MtVdMreLa0EhgcxhTdxPN6SwtDZuHePdfA/AoGN
	 x7d97rWVYF3c2wEh53g/+2p8PS+uZChCcvd0ZGkE+V4a0vwSuSKkWkJCLjBMrqHooifS4
	 3kEZ7G4QjBhrN0wx6yChSUz9vp0nwiVq1hhKzcEox4smWaPNZpoNAMK7XCNU8IEcFgECv
	 wHDfRBT/SdGkuH4yVPH/ZlGCSB43bTrXbFbmCmvLka8dRf8vscljB45FkTKviVR+YeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817701;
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
	bh=xx3zozWGJHzHYWAYCjuhx2mZe9yU8QF/4EmyMUXP+AA=;
	b=MfCtguV+4gwyegu2149s7WSaWI1gsDhkbtVisGz6yDGQly46tTlfGkJW4j9W3dCA5NOZ
	 TTCfwHrxXbdNeo4F3gZAoVLigPis654GyzVcjQLrIEAGwbJVtMgrVyDwM74VvZtAP5VrV
	 0I97ScBXxKmb0QfUqEoKDPZfL6DCoH3mAZs74DmlgHkIbietgFaemxKXlaJf4XdefxOKq
	 8LmEDRERbugj8H4qwAWQABlDCGzr4L9epgGYWFjP4OkoR9QUJPqkHOb+oZPyYFYzxi4ff
	 YR+R9ybaxBh92ZIxSq1ObbB2k7t29LVAxLlnNJXEKQ0wmoflCMu1eODJWxD+Clxo5ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=hIPhtaRY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.11
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011011.outbound.protection.outlook.com [52.101.125.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C190A606A32D;
	Wed,  9 Dec 2026 12:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C190A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=hIPhtaRY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hP3+tdbS1EhV8LKspIpyGAYxxWA7r+BCaqLJx6ogBTVo0qGUwAXamG13tprPGhEcZxRy0TssfBtZnzJhzJ88YpS8k/8dOnHgX/ekaReN5pw/dPEw9uPmNhERRqVKaDHNtY/UzXXj8BTN/hZkMQTvQdlJDeRe6JQH1dr6JSzBXr5FMxu/gym6cxH+ietRhHJcpZiSDXs6m05F02TnMHPf6q2CNF/szhsfCH4/hwOJe1u/xO3oSHj0sKoJI9q+vMN3Z1jXvLqObALkRU6UxpaF024FidSYXyy61XnzejUrh6pwTCLQYqvwfQiDVbm2uQP7x+MVT2x55xcdjEus/tampA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xx3zozWGJHzHYWAYCjuhx2mZe9yU8QF/4EmyMUXP+AA=;
 b=gYufA1eb6BbJJkCxE2hZ9Pg+8dWOencYTqPmAsa6WS9II0TemoCtaCj3mQEL5rtq6Hh5mgbs159fV/4D2AH8lWDEDompAhovNfOiji0BxCYHd4yHIu5sdKd3E9huGe3a8T58qbduBcAzop2SlZUxkcfu3V7TfKxophFvqbNvVodQUdvopLkZgIGe5S4VX5O/R9x+ZSH8d/2ZXvX/IAJDIydJtlCW3ubye1g3C2C19F0uv/gTdhr0cZ3JU/0M7mbBTbWUt3vl57KxHzKz/xPA9fga1EkpXe4/mFgDwtQq6nW2qe6xH5MPdktShBbyFBF2Z12QEdaS8NXPTpG1d346pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xx3zozWGJHzHYWAYCjuhx2mZe9yU8QF/4EmyMUXP+AA=;
 b=hIPhtaRYxEyxrOc/NEpzC0Ram4hWdE7ilEFx/y5NcFApph4/hqcvz3iEBcVxlE6q1pN8sF4UUj+pYntHIsyj3T5BuVumGVt5Vjf89ERsx+V30cIGosBWzFylalf7JdxrW3PisrjBK/PXnzgN2sE4w1VJjjWooH5UwGZ7AnICkHs=
Received: from TY4P286CA0043.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:36e::10)
 by TYCPR01MB9291.jpnprd01.prod.outlook.com (2603:1096:400:193::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:01:34 +0000
Received: from TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e:cafe::6c) by TY4P286CA0043.outlook.office365.com
 (2603:1096:405:36e::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 12:01:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005622.mail.protection.outlook.com (10.167.240.53) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:34 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 171903000247;
	Wed,  9 Dec 2026 21:01:31 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 15/16] counter: rz-mtu3-cnt: drop conditional locks
Date: Wed,  9 Dec 2026 13:59:38 +0200
Message-ID: <20261209115939.3587933-16-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005622:EE_|TYCPR01MB9291:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 761176f6-381b-4348-aa1d-08df55ec2b91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|261021135927099003|56012099006|261022113327099003|261022105027099003|261022075727099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lqoYRfToGnz+l/FBU9qDEX5IsDUMujSjcXQvpeu6V6J6wwji1YS8z9QnSk7f3FxB2ipw61OlaKhjJBO2mxD5CnuXmul06/2Q4zL0pIt6MP8f59onHB35LhXOunzY0eTP5F/QpPjY+fWYvwfKZjCpoyzypeYepbve506+3ZePH9pzlQ6T6MufTghUSouGdK54Q/jADv89dvmh0VGtW59f+cN1M4ljw9npY5spwcL/IiP66Kq4xT7bD1CL3Ho40RABeRDAtOy2iQ2I72T42s7+LpcWkfjXRbqMoHKa2CqLeII72pAGmvjYN/1xh1ZAgkZikcBbphT+pl2PgfSr/uRsWbvWyjMtbzlqM7rXo+3NXsSox4IcVIM5MkZ6/7Q+HBeW3se1MuRJL4LSxM3tpUwP4mz72JcJ2qNk/HqcPRnS1p2t1ytgfGDeXdvi3NfaSTxsgiKC08MJ3GAw4Qobfx4b1P97MZ/lmXJ4YLQdFdGSjSVMaLgEaIEoqnSGEcwkK9kC0NwJMidpdd2a8rVVITPzYKwJzs8B/BTOK4Yq3R+rUj9rst4TkrJhmSEaHUSTEVBI8K1cg/wKc6JgckGqHXn1G8kb846lWMAhNBlnzgmVe6IsmyRHPRQn7N5+gBrCMpkf2kMOF/FEBd87DVWzn2cgwv7Bbven6fx/vzLQ9a9PZDHR+8CLd15Q4jmgqITKUSlU5TZYJd/VTtEMFaaQRFdaUQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(261021135927099003)(56012099006)(261022113327099003)(261022105027099003)(261022075727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fzW4s43ZurvQSvkEsypQxLeD7IWQ69Bp1nv9/wxYNyVm7zXQaZlvmt3OJ8f6EjLrKFTGrxVeFbIbHc6hjRlfWp2QMGNIoW2uh4cF/iwfd/B/J7ukRVBBrcKzm8s+912ftYKusRSuMgQ0lte+uPVzGfZJiHrDf1618nI3ngibgfTsCw7lee/BtXEPGs1zgszYI+6rh8JZWrZUiqi0hF+cQFNpIbDhPpKv3pcZZxb3dXTXHT7E+4TyHqHtH0kSlKmkYYESLo1KxoldtGirt59AZTVN02KT7fY33jIyH01D76ch2ZtXmODVZDFAvqw+obX6fARv9A3SBLp5v/a+bMZprZ721EM8xSF6z7N4DxScO3kY+ffmhcTwBVEmKpHXBhZmkVrCyNwr6pchgMSgPRULO3bGG5ZFZfnFxYMFE7MXzco6rfcfLbSj4p/Sc4cKtiIi
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:34.0987
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 761176f6-381b-4348-aa1d-08df55ec2b91
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9291

All read and write operations now only access the hardware if the
respective count is enabled.

As a count cannot be enabled without the underlying MTU channel(s) being
claimed as busy by the count driver, drop conditional locks and replace
them with simple locks.

Use guard() where possible.

Include the mutex.h and cleanup.h headers explicitly.

Remove the conditional locking functions as there are no users left.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V5:
 * use scoped_guard() in rz_mtu3_action_read()
 * include cleanup.h and mutex.h explicitly
 * convert rz_mtu3_cnt_disable() to guard()

V4:
 * collect Reviewed-by from Biju Das

V3:
 * adapt to "put runtime PM ref if counter init fails" changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 146 +++++++++-------------------------
 1 file changed, 36 insertions(+), 110 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 8d17f596eb8f..08bc463c2d7d 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -5,9 +5,11 @@
  * Copyright (C) 2022 Renesas Electronics Corporation
  */
 
+#include <linux/cleanup.h>
 #include <linux/counter.h>
 #include <linux/mfd/rz-mtu3.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/types.h>
@@ -104,20 +106,6 @@ static inline struct rz_mtu3_channel *rz_mtu3_get_ch(struct counter_device *coun
 	return &priv->ch[ch_id];
 }
 
-static int rz_mtu3_lock_if_count_is_enabled(struct rz_mtu3_channel *const ch,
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
-	return 0;
-}
-
 static void rz_mtu3_set_ceiling(struct rz_mtu3_channel *const ch, int id,
 				u64 ceiling)
 {
@@ -178,11 +166,11 @@ static int rz_mtu3_count_read(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
+
 	if (priv->count_is_enabled[count->id])
 		priv->count[count->id] = rz_mtu3_get_count(ch, count->id);
 	*val = priv->count[count->id];
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -197,11 +185,11 @@ static int rz_mtu3_count_write(struct counter_device *counter,
 	if (count->id != RZ_MTU3_32_BIT_CH)
 		count_val &= U16_MAX;
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
+
 	if (priv->count_is_enabled[count->id])
 		rz_mtu3_set_count(ch, count->id, count_val);
 	priv->count[count->id] = count_val;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -234,18 +222,11 @@ static int rz_mtu3_count_function_read(struct counter_device *counter,
 				       struct counter_count *count,
 				       enum counter_function *function)
 {
-	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
 
-	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
-	if (ret)
-		return ret;
+	guard(mutex)(&priv->lock);
 
-	ret = rz_mtu3_count_function_read_helper(priv, count->id, function);
-	mutex_unlock(&priv->lock);
-
-	return ret;
+	return rz_mtu3_count_function_read_helper(priv, count->id, function);
 }
 
 static int rz_mtu3_count_function_write(struct counter_device *counter,
@@ -255,11 +236,6 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	u8 timer_mode;
-	int ret;
-
-	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
-	if (ret)
-		return ret;
 
 	switch (function) {
 	case COUNTER_FUNCTION_QUADRATURE_X4:
@@ -277,14 +253,14 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 		 *  - need to add RZ_MTU3_TMDR1_PH_CNT_MODE_3
 		 *  - need to add RZ_MTU3_TMDR1_PH_CNT_MODE_5
 		 */
-		mutex_unlock(&priv->lock);
 		return -EINVAL;
 	}
 
+	guard(mutex)(&priv->lock);
+
 	if (priv->count_is_enabled[count->id])
 		rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
 	priv->timer_mode[count->id] = timer_mode;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -295,11 +271,8 @@ static int rz_mtu3_count_direction_read(struct counter_device *counter,
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
 
-	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
-	if (ret)
-		return ret;
+	guard(mutex)(&priv->lock);
 
 	if (priv->count_is_enabled[count->id])
 		priv->direction[count->id] = rz_mtu3_get_direction(ch);
@@ -307,8 +280,6 @@ static int rz_mtu3_count_direction_read(struct counter_device *counter,
 	*direction = priv->direction[count->id] ?
 		COUNTER_COUNT_DIRECTION_FORWARD : COUNTER_COUNT_DIRECTION_BACKWARD;
 
-	mutex_unlock(&priv->lock);
-
 	return 0;
 }
 
@@ -318,9 +289,9 @@ static int rz_mtu3_count_ceiling_read(struct counter_device *counter,
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 	*ceiling = priv->ceiling[count->id];
-	mutex_unlock(&priv->lock);
+
 	return 0;
 }
 
@@ -331,32 +302,26 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
-
 	switch (count->id) {
 	case RZ_MTU3_16_BIT_MTU1_CH:
 	case RZ_MTU3_16_BIT_MTU2_CH:
-		if (ceiling > U16_MAX) {
-			mutex_unlock(&priv->lock);
+		if (ceiling > U16_MAX)
 			return -ERANGE;
-		}
 		break;
 	case RZ_MTU3_32_BIT_CH:
-		if (ceiling > U32_MAX) {
-			mutex_unlock(&priv->lock);
+		if (ceiling > U32_MAX)
 			return -ERANGE;
-		}
 		break;
 	default:
 		/* should never reach this path */
-		mutex_unlock(&priv->lock);
 		return -EINVAL;
 	}
 
+	guard(mutex)(&priv->lock);
+
 	if (priv->count_is_enabled[count->id])
 		rz_mtu3_set_ceiling(ch, count->id, ceiling);
 	priv->ceiling[count->id] = ceiling;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -462,9 +427,8 @@ static int rz_mtu3_count_enable_read(struct counter_device *counter,
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 	*enable = priv->count_is_enabled[count->id];
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -475,17 +439,17 @@ static int rz_mtu3_count_enable_write(struct counter_device *counter,
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	int ret = 0;
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 
 	if (priv->count_is_enabled[count->id] == enable)
-		goto exit;
+		return 0;
 
 	if (enable) {
 		pm_runtime_get_sync(counter->parent);
 		ret = rz_mtu3_initialize_counter(counter, count->id);
 		if (ret < 0) {
 			pm_runtime_put(counter->parent);
-			goto exit;
+			return ret;
 		}
 	} else {
 		rz_mtu3_terminate_counter(counter, count->id);
@@ -494,32 +458,16 @@ static int rz_mtu3_count_enable_write(struct counter_device *counter,
 
 	priv->count_is_enabled[count->id] = enable;
 
-exit:
-	mutex_unlock(&priv->lock);
-
 	return ret;
 }
 
-static int rz_mtu3_lock_if_ch0_is_enabled(struct rz_mtu3_cnt *const priv)
-{
-	mutex_lock(&priv->lock);
-	if (priv->ch->is_busy && !(priv->count_is_enabled[RZ_MTU3_16_BIT_MTU1_CH] ||
-				   priv->count_is_enabled[RZ_MTU3_32_BIT_CH])) {
-		mutex_unlock(&priv->lock);
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
 static int rz_mtu3_cascade_counts_enable_get(struct counter_device *counter,
 					     u8 *cascade_enable)
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 	*cascade_enable = priv->cascade_enable;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -529,9 +477,8 @@ static int rz_mtu3_cascade_counts_enable_set(struct counter_device *counter,
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 	priv->cascade_enable = cascade_enable;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -540,14 +487,9 @@ static int rz_mtu3_ext_input_phase_clock_select_get(struct counter_device *count
 						    u32 *ext_input_phase_clock_select)
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
-
-	ret = rz_mtu3_lock_if_ch0_is_enabled(priv);
-	if (ret)
-		return ret;
 
+	guard(mutex)(&priv->lock);
 	*ext_input_phase_clock_select = priv->mtclkc_mtclkd;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -556,17 +498,13 @@ static int rz_mtu3_ext_input_phase_clock_select_set(struct counter_device *count
 						    u32 ext_input_phase_clock_select)
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
 
-	ret = rz_mtu3_lock_if_ch0_is_enabled(priv);
-	if (ret)
-		return ret;
+	guard(mutex)(&priv->lock);
 
 	if (priv->count_is_enabled[RZ_MTU3_16_BIT_MTU2_CH] ||
 	    priv->count_is_enabled[RZ_MTU3_32_BIT_CH])
 		rz_mtu3_set_phcksel(priv->ch, ext_input_phase_clock_select);
 	priv->mtclkc_mtclkd = ext_input_phase_clock_select;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -592,29 +530,22 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 {
 	const bool is_signal_ab = (synapse->signal->id == SIGNAL_A_ID) ||
 				  (synapse->signal->id == SIGNAL_B_ID);
-	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	enum counter_function function;
 	int ret;
 
-	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
-	if (ret)
-		return ret;
+	scoped_guard(mutex, &priv->lock) {
+		ret = rz_mtu3_count_function_read_helper(priv, count->id, &function);
+		if (ret)
+			return ret;
 
-	ret = rz_mtu3_count_function_read_helper(priv, count->id, &function);
-	if (ret) {
-		mutex_unlock(&priv->lock);
-		return ret;
-	}
+		/* Default action mode */
+		*action = COUNTER_SYNAPSE_ACTION_NONE;
 
-	/* Default action mode */
-	*action = COUNTER_SYNAPSE_ACTION_NONE;
-
-	if (count->id != RZ_MTU3_16_BIT_MTU1_CH) {
-		if ((priv->mtclkc_mtclkd && is_signal_ab) ||
-		    (!priv->mtclkc_mtclkd && !is_signal_ab)) {
-			mutex_unlock(&priv->lock);
-			return 0;
+		if (count->id != RZ_MTU3_16_BIT_MTU1_CH) {
+			if ((priv->mtclkc_mtclkd && is_signal_ab) ||
+			    (!priv->mtclkc_mtclkd && !is_signal_ab))
+				return 0;
 		}
 	}
 
@@ -644,12 +575,9 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 		break;
 	default:
 		/* should never reach this path */
-		mutex_unlock(&priv->lock);
 		return -EINVAL;
 	}
 
-	mutex_unlock(&priv->lock);
-
 	return 0;
 }
 
@@ -766,7 +694,7 @@ static void rz_mtu3_cnt_disable(void *data)
 	struct rz_mtu3_cnt *priv = counter_priv(counter);
 	unsigned int i;
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 
 	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++) {
 		if (!priv->count_is_enabled[i])
@@ -776,8 +704,6 @@ static void rz_mtu3_cnt_disable(void *data)
 		priv->count_is_enabled[i] = false;
 		pm_runtime_put_sync(counter->parent);
 	}
-
-	mutex_unlock(&priv->lock);
 }
 
 static int rz_mtu3_cnt_probe(struct platform_device *pdev)
-- 
2.56.1
