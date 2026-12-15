Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344352;
	b=aR6hDg99PZ2wuLz/Q1dcBQ3uMKTvip0CGeDvXmBHAe1gmOQPsVdm7ulbh2hbYdx2lQ+J
	 ho0Td/cUDxSofD4UOCGza15f9kNiKxoHp/5f2cpYl5UU5mfwXlmt0EBFf0tOKr4ephBSX
	 5J/75m24oWsxehnEpwd7OG5o2grKZYv0gh1xwrLm9pcj4yYIUGvjhARdLhydZnE39enI4
	 RxG7W0qkRvUD2LeOeJtGiu5VCp7t24KiJUbP8B7t3t8U1SGOHfXQmqJCbnVu6c3rn/P8O
	 55uDYFCBXcR6Dnaqk8oRoM5AZpR8oMLs39S+sBht9OXGLxNG8SpExNAY7hwADCeB+gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344352;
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
	bh=tIBeR4fW/0iiBud7RCD8E2dsJPbWno9Wrv/YXnuF70o=;
	b=xj92ZFo5Y5phNedBU3CBJ/Q/BE4e1aRh2TeZ+ZrmnLjxWW/0YeLjWRLukpdWJS3SKqku
	 Pj++JUGWkxOiuLCkdTNz6zouM2gv8gL4WkKNBH6MKx97lNtPz7/wplNBpfMyyrNj7RaOp
	 JT+sJfDaHNVl48aa5rQ72sNVIq3G/CDqcN+ZTasipvFe7C0CBtgL68a47WerCvxJS3g4h
	 bWarIf4nixjAyFHQoCDD6GonN6TZOJ/CmPJxJ/liIO1YRNgfVXucLJ0RqnfG6YI0ipkhb
	 Mh1Jz6jcneo01qhbyfuhFbhQc/s0L7EbNKaJuvdLGLjJv1TzhAA2sMpa49Yv4TcnXFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Dr8V6X3l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.33
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010033.outbound.protection.outlook.com [52.101.228.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C889F606A683;
	Tue, 15 Dec 2026 14:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C889F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Dr8V6X3l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KfUh/YtEur4ZIffy2ihTtJtwI0ic9eXJoplcto0orByZhj5YkioTnKfFvzu5lMD1OueOM0ESXOKfIldPMO6GH2CSpXNz/SZ68Nh9YeghOANzQJyE3jxcjU7uR0PJ0w1gRbak3xV5aX+nP7UuzoPmdJ64bEwN9azbF9tdSqSCQVhCEjnwCMFhwkI7ysNwIwuMcnjQVwbulFV1S/A3Ooq3apeFYjsPsODdNpZT10YNVgRVgO9gIUBNrFcfMb9S9AvKbvgsE5+GTwNBTHNEpqd+F8/+nqBcKvNXVi2KSFKj98QovUUxRX6jjmPI2YN5m+/1FZK34UREZYMmIicypNYnIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tIBeR4fW/0iiBud7RCD8E2dsJPbWno9Wrv/YXnuF70o=;
 b=J1j7l5/FVMj9qQnqf4BcNc5vMotR6i/8dzZDmvk+MZ7P6Y+JKlFCCI7rWc3v2tezgOvMLSLk0vPpu8Akq/Xbi4c8wGjFoFfp06kKjhwKKH82QjSAXC+UsRaRov0xGImToKJrU5BB7F1pb8jY93Gq9GwdaT8KOnKjINjTiVRRwasFJXPRiCArVAF/4bSYCf/MpW+fegeu46xayunjID1fusrsuqcNfXg9oAMLSTEFuG8VzlvyTYBHMLrQN9+ph2xO9+9NqohDazITKyAMfQFQ8vTHx6wMHj/FG4ZMtxcSrLycfHs/8oGpB2pRDrT8ODk/oepjnykgCc8YaYWKehXE1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tIBeR4fW/0iiBud7RCD8E2dsJPbWno9Wrv/YXnuF70o=;
 b=Dr8V6X3l/wOGIX8kwqRpfHbVlBPEBWITfYSIVMAqAO1r8BR1xOtMIHLN5t0mE1rZyPxbhK5NfC8IfZfC40QR9X+1TCyMfX/PhwGQEp2kuAeK8v5gZUb75hP+CV5HGDjD/++ZvB5Us/QNrSUvL/DIUMoaDg/3GBMj7noW+bnTFgg=
Received: from TYCPR01CA0191.jpnprd01.prod.outlook.com (2603:1096:400:2b0::16)
 by TY7PR01MB14569.jpnprd01.prod.outlook.com (2603:1096:405:247::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 14:19:07 +0000
Received: from TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b0:cafe::18) by TYCPR01CA0191.outlook.office365.com
 (2603:1096:400:2b0::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:19:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4D.mail.protection.outlook.com (10.167.253.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:19:07 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 63EE63000283;
	Tue, 15 Dec 2026 23:19:05 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 18/19] counter: rz-mtu3-cnt: drop conditional locks
Date: Tue, 15 Dec 2026 16:16:54 +0200
Message-ID: <20261215141655.768327-19-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4D:EE_|TY7PR01MB14569:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 62871a58-bdd0-43db-9c21-08df5ab66161
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|11063799006|6133799003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Y+OdnYhw+Mcc2o48OiE3NEH2Hv53neqXcJ/9aL6gdE8ObzethGd54U318jAKqKG1iymiDsjIKe3K8s4tMdHFRctaH9PhBmVehYiTJsr8DPMrAWMljpT9IctmPzB7cSSkH1iMxwj36p6aIz12R3NgMQdEQ0q6BkJKvvm14IOy/hGCXBia8PX1XgIKhBRntl/7B9NKOFE8i6ZWWHmHMTYntqY056xvNkCUG53VyF32k6YgrrLdWWw4xHkfDTnz0n95xfnNfN0ZkcJBMYT92rnq3yq2FIhbNRGTrQReNU0zL4ccuEW7K3K/VDiM4mBhbReNfDubNXqjqIhXEyzgQcAm4cTUfWBuJgKe9daoNK/UHtYJtN1Un9uIC7JKGcflqjPJIpBgGtnJk0agiyMDY7NFL+Cpwd1WIDxj/bT4OD9m2i/aoyBawVCm6fLMFhkZUX6l+XvMqeZ28MqOKY+CrBStvEJDPRYz7oXNle1RHG4CWMpxJq8+MyhlqjC3DADmYBhpePIlpleX7uC6RDQUBpGrc26f7O4dx7C4FK5BlOkdnWysB6AyfzQB7UMf1aWsW62G59pbu2AYupa3II02vlbHgBJq19AMCsNz4rMBWhmZIAJfbJaWrDsmlKbVlIt2IKSwjA+VCWB/PcyxJzuCWATwfpF7mr+YBpUWxu5bv7/KuBeFSQWnXbF5w+99BnpObwwHrdZrJ+s+lpDh/1F5wXgEcA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(11063799006)(6133799003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	i5XLyr18eyUmbMG/jmNlY7PLayY857+xREv5AYznregsePF27Ul+ODEVCUmHJHUh6nG82gK6r3EhPONYuCW0BA/iYIxsL99GmVZ1h+8RxSkmAfYg+mUmB7ukGUxGozPwK/DrmQxvCzA1nbGAdilz4G3B9bZjHZsF23fCQBizjwD6QA0YudjMge+9GAnalS7ceJqQJIneDlLEI2vRJ/S47Yub+XKsXjHr26RJWBIVcfwgL6SkIVS8irYaxrlg1rFw1L4GKsedcbKppPxKWlmXKR1mqa2rUdcR8oBBiqwV1loPk+jOIRDXbI4vPtbBV8ylbnHLHSe0VXoacedf9eCubYHp320zj2+GI1qpZCK+ltEUxxfxE/DenIJXsUMnDNZ4mB1XBFXI537cngzAnBhBHmT3IW1lQDdB3EKUQ+E7Wojf/ZhJ4dDZNCxF/zVkQxUJ
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:19:07.3720
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 62871a58-bdd0-43db-9c21-08df5ab66161
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB14569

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

V6:
 * no changes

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
index 421f9ea1e5de..80d73ca357ea 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -6,9 +6,11 @@
  */
 
 #include <linux/bitfield.h>
+#include <linux/cleanup.h>
 #include <linux/counter.h>
 #include <linux/mfd/rz-mtu3.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/types.h>
@@ -116,20 +118,6 @@ static inline struct rz_mtu3_channel *rz_mtu3_get_ch(struct counter_device *coun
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
@@ -188,11 +176,11 @@ static int rz_mtu3_count_read(struct counter_device *counter,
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
@@ -207,11 +195,11 @@ static int rz_mtu3_count_write(struct counter_device *counter,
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
@@ -281,18 +269,11 @@ static int rz_mtu3_count_function_read(struct counter_device *counter,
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
@@ -303,11 +284,6 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	u8 pcb = RZ_MTU3_TCR2_PCB_FALLING;
 	u8 timer_mode;
-	int ret;
-
-	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
-	if (ret)
-		return ret;
 
 	switch (function) {
 	case COUNTER_FUNCTION_QUADRATURE_X4:
@@ -326,10 +302,11 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 		 *  - need to add RZ_MTU3_TMDR1_PH_CNT_MODE_3
 		 *  - need to add RZ_MTU3_TMDR1_PH_CNT_MODE_5
 		 */
-		mutex_unlock(&priv->lock);
 		return -EINVAL;
 	}
 
+	guard(mutex)(&priv->lock);
+
 	if (priv->count_is_enabled[count->id]) {
 		rz_mtu3_count_stop(counter, count->id);
 		rz_mtu3_set_pcb(ch, pcb);
@@ -338,7 +315,6 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 	}
 	priv->pcb[count->id] = pcb;
 	priv->timer_mode[count->id] = timer_mode;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -349,11 +325,8 @@ static int rz_mtu3_count_direction_read(struct counter_device *counter,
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
@@ -361,8 +334,6 @@ static int rz_mtu3_count_direction_read(struct counter_device *counter,
 	*direction = priv->direction[count->id] ?
 		COUNTER_COUNT_DIRECTION_FORWARD : COUNTER_COUNT_DIRECTION_BACKWARD;
 
-	mutex_unlock(&priv->lock);
-
 	return 0;
 }
 
@@ -372,9 +343,9 @@ static int rz_mtu3_count_ceiling_read(struct counter_device *counter,
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 	*ceiling = priv->ceiling[count->id];
-	mutex_unlock(&priv->lock);
+
 	return 0;
 }
 
@@ -385,32 +356,26 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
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
@@ -517,9 +482,8 @@ static int rz_mtu3_count_enable_read(struct counter_device *counter,
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 	*enable = priv->count_is_enabled[count->id];
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -530,17 +494,17 @@ static int rz_mtu3_count_enable_write(struct counter_device *counter,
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
@@ -549,32 +513,16 @@ static int rz_mtu3_count_enable_write(struct counter_device *counter,
 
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
@@ -584,9 +532,8 @@ static int rz_mtu3_cascade_counts_enable_set(struct counter_device *counter,
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 	priv->cascade_enable = cascade_enable;
-	mutex_unlock(&priv->lock);
 
 	return 0;
 }
@@ -595,14 +542,9 @@ static int rz_mtu3_ext_input_phase_clock_select_get(struct counter_device *count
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
@@ -611,17 +553,13 @@ static int rz_mtu3_ext_input_phase_clock_select_set(struct counter_device *count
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
@@ -647,29 +585,22 @@ static int rz_mtu3_action_read(struct counter_device *counter,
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
 
@@ -699,12 +630,9 @@ static int rz_mtu3_action_read(struct counter_device *counter,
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
 
@@ -821,7 +749,7 @@ static void rz_mtu3_cnt_disable(void *data)
 	struct rz_mtu3_cnt *priv = counter_priv(counter);
 	unsigned int i;
 
-	mutex_lock(&priv->lock);
+	guard(mutex)(&priv->lock);
 
 	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++) {
 		if (!priv->count_is_enabled[i])
@@ -831,8 +759,6 @@ static void rz_mtu3_cnt_disable(void *data)
 		priv->count_is_enabled[i] = false;
 		pm_runtime_put_sync(counter->parent);
 	}
-
-	mutex_unlock(&priv->lock);
 }
 
 static int rz_mtu3_cnt_probe(struct platform_device *pdev)
-- 
2.56.1
