Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162687;
	b=GFmUYpNPgj6myge+icIqRIcgc+xAe237DjxYLJGAvDG52B1B6OQST2GtV5Lqkd7rPqL1
	 Qfo9NhKZWVHB4x2kou3pdZKGu+ORZwXDVCLrFfq5+twlB8fzngjLfgldyzKRm5dB+YW30
	 1hGOXFPI47Le8F4xtDqV71hLDjnYYb6dsDRJUaO5K4kf/05H/Dfk30Pg6rWfSasvpY57q
	 2LDtBKxI2UuzzE15Q2kRlzVnW86mILF6eApx/GxEopydqhtEY//xkFBTBuzvahOx9Hwdc
	 wbneRIAdNcQ+TFWe4czyv3PjBftW6rU0xDVFCqhMIrwfS/e+i5qBDi5yzX1S7YBHQAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162687;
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
	bh=6t27jBXgDzneGzal2Jca+DjdeaKUqPYzxdefXDVosFY=;
	b=DusRqG5IHwR0EeKTaacIFlcL9YU9rijISNqCTF+vX0N0YBwFxVZM1OZTJVcqniYPUfZw
	 D7pHZnvP7OLzpTxD/uSLPL8Ej7bV0gMKb2Pj9By3qaqkhDwtj+pBXPksRZKJjRGRZfjHV
	 Kyee5VsOaj6JqFzd1rgabS0ygWB6DBKS+7aUQiML96pvG4ok5If2W5T1svWmLoDV+9NzQ
	 dEEGMobLpEaXOKG3jxQtIwpbdS4Q+YaUjd6n3cW7KYsM4Rz8FLkelV8LY882MHj6kThs3
	 TOgq5S7nYAGyk9MpVAYxREUQuvxZyWMnhYOtVaKl43dMlJTO6T8N8AYdJFdS/6rp4lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=p20cD70G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.22
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010022.outbound.protection.outlook.com [52.101.229.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455EA606A331;
	Tue,  1 Dec 2026 22:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455EA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=p20cD70G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xe7/x9DIP5f+X/eK9Wqa7tEEfzCXWNJcRF24waJ+qkd0EoceYjvOSvzrLnv3TYRci74nh8sxClykmrU3KBJYUGlwALnaww5X3Bov2Sobi/IP7mPRaBB6DzNHnvdZ2EpX2XjOa04SWgIBr1OhWLWkuUHURVFt4Kj0dpqbLFUtO97kxOFHRLmbNpjtGBrs2mYrHviH5qkZuK9rOVKvX21E7nXrNfmeU/flQBJjhrT6cnr3RSCAaYklGCt20JfzOQ8625KR/Rab+fpc2txk4hC04r+G4ivpe95ycP7MIcOY7MsVhBtKYul6ZgTtBYDIe/e6CtkBfivSn3E2SVXlDd651g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6t27jBXgDzneGzal2Jca+DjdeaKUqPYzxdefXDVosFY=;
 b=pBqY7e73Jcw2HM9Mmr08q5U/bK4uVabhaxZd1vHMZ5S0ypDnDQhvSnHJRHM5y5lmPkEvnQlEIey+spIXEt+3IwftUVniESPltR+HIwDL2mTwm0FF0NFWqbpyi/r2UhO4aSqHua8IU4RVrj0g7Flxo4ShTd1ajB3febMkfuNMQLll0Bjb3dP8ZP/J/iK+E5FIchiA6TFmCBIDNXP3i60moZ0hTOjpCs6IzpYn3AWarfZnPlXnl2GEo18eIvle3iEyG9iZQlDMXlyrcaptNOpyfde4vcpYD2DaATjS99bcyUCAR2p/3z+S6sR5Zum95EdGP1sKLHO1RRyiXmY/I8yntQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6t27jBXgDzneGzal2Jca+DjdeaKUqPYzxdefXDVosFY=;
 b=p20cD70G3PPin9VUEk48tpi1i5fEc2XJbQ2zX528ldegWw1ggwl83/MkE+SkaCrLR1elvhG7qvAtjUttPKbYcQYAgoQsXhwH/cZOz5NkW0tPpiJhiUgJKltjjbkUMgrk2U/ixh5QORwErEck6eQeFlqKCXBm/Fx7zcJkvQDi3sI=
Received: from TYCPR01CA0190.jpnprd01.prod.outlook.com (2603:1096:400:2b0::7)
 by TY3PR01MB11789.jpnprd01.prod.outlook.com (2603:1096:400:406::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:41 +0000
Received: from TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b0:cafe::55) by TYCPR01CA0190.outlook.office365.com
 (2603:1096:400:2b0::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005621.mail.protection.outlook.com (10.167.240.52) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:41 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 7BB263000274;
	Wed,  2 Dec 2026 07:04:39 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 12/15] counter: rz-mtu3-cnt: keep LWA in sync with usage
Date: Wed,  2 Dec 2026 00:02:54 +0200
Message-ID: <20261201220257.647022-13-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005621:EE_|TY3PR01MB11789:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 1e8d35e5-815c-4f48-58a8-08df4ff719bb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|6133799003|261009223027099003|22082099003|260925021311599003|260925022911599003|260925021911599003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	bPiTXaRivLHaNy8d39/ugRxHIqhiOOdeASmQBJxoDlgILmPJ+y8MKgYc4KzpIJir8zdIWQauTOXfsuWA0JrXOEkBgUQjq9oOngC4b08XhGCFBWpH5eeob7IMVdGlSxD2bOwbhUDBrF0Q/D21/wEEZWgBRmAsCxIchsK3Zk8+rtxNLckpm8rWSqJ+z67c4NNII/U3byEo4jyIGSlhV8CUPpIPLlVM9MGKGbUDVLDSQa+WvyRZ9az+KmKCFQ+gMm0k8IL2pTY1QFVZyWPLrQ+d50A8zuVqPhwIlQcTigz2aSBSStouWtBD3I9y9uecug4SyEOvdY4qI1ALvcBtplVboOKvOiWYDjpZcVmb14HnTRSxAZ4F/g7JNqmDg4X3/mLhomZymF/XWQ/+tksoHnoPk07sBHHYd38n7MGYLElC7O4FWARbX7s2sJsXevCgMUjUm9Hdz+PV+NE//2w2KAMUdPJbBcsUXzO2vRXP6ptmliyJ8fnQjHl3IW57HVMfMI2drYFdpUhemfuhDD88yI/7LvtEG4gaKgXRd3L2+bsnv0U3nhr1VsPQoK2C07k3h3uOOQN5ryFqUaSzEqGE3sjkqrZDfJbnppiek6NqwNmoq1XX9gFYQfHNBAXiRvH8xNXPho40CQn/4FAtkugHNX58+eN566oAlOnj89Mh3TUeR8uE0Gquw+mnNWtZgXBmlPaPSQTHuL8ZXfeep8qBZNa9Ug==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(6133799003)(261009223027099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	F9mU5JPd+q3yGz7Ru8V+cFn4jd18Zbijk5yQHYeb0QDGotMu3ypbFOmudJfAQxym5o4jNotbksdm83l+0wjtGIciua9rdNq2bEyQak7PXB75OZDXn3T7vgnRJJ0bhPQbnTqTz+c6luTW3um1bY8gRU+E1W/e/ozwXRlFEeHLuNLYBKpDECrphk/kHsjFDRs3oOqvKWZ0m2D1fySb9m3Q0/edKTkVtLtGPxBqXO0VM2tnnC40bR+EDjBLw4vlGwL14uKFlSjuiErDYrTYkDkFp7gJrGocBujt4uXbOFfSmIht6xGpB3U0ejg5YKtH3mh63HnMRr3zjIH+15IXNTx91PpJBVWxqyDJK2Z+f67lDffsPSmF0nBHpidWUl8e5owURYZ3m4pbiEIe9Z43qayE52enUoRdDqWL7UR9BibgMT7uP6MFkHei4cMzbrJ+O5tC
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:41.6612
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e8d35e5-815c-4f48-58a8-08df4ff719bb
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB11789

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
index 0213042525c7..426dcf9c211a 100644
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
@@ -195,17 +159,19 @@ static bool rz_mtu3_get_direction(struct rz_mtu3_channel *const ch)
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
@@ -220,15 +186,11 @@ static int rz_mtu3_count_write(struct counter_device *counter,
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
@@ -347,14 +309,9 @@ static int rz_mtu3_count_ceiling_read(struct counter_device *counter,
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
@@ -366,11 +323,8 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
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
@@ -407,6 +361,7 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+	rz_mtu3_set_lwa(ch1, true);
 
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
 			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
@@ -429,6 +384,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 
 	if (id == RZ_MTU3_16_BIT_MTU2_CH)
 		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+	rz_mtu3_set_lwa(ch, false);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
 	rz_mtu3_set_count(ch, id, priv->count[id]);
@@ -485,6 +441,7 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	if (id == RZ_MTU3_32_BIT_CH) {
 		rz_mtu3_disable(ch2);
 		rz_mtu3_disable(ch1);
+		rz_mtu3_set_lwa(ch1, false);
 		rz_mtu3_release_channel(ch2);
 		rz_mtu3_release_channel(ch1);
 	} else {
@@ -552,17 +509,9 @@ static int rz_mtu3_cascade_counts_enable_get(struct counter_device *counter,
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
@@ -572,16 +521,9 @@ static int rz_mtu3_cascade_counts_enable_set(struct counter_device *counter,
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
