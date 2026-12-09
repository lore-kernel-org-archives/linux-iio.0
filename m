Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817687;
	b=QDzjtc31ZT2CO3YrNmh7/ZP69I5IMPIaaiv/ftGoXBP8d3gfPHojxmHQenrg8Zeh+cSc
	 oGa53/ohlXqfwI5LM8EjeH70SKPrvpOVXkoro+F892mxncDVBJ0xDwK1Gcdvl0Ak7TqHv
	 w89Eo/IsGfU4Te7NK4F72ySS5pBPpIT79kSq0s2zboNPn+OXU/hvB8596mTQN/BYY3/rB
	 zzkL7Si599BVDp/Jw/4B0yt9NvN27T7Xd6qypYNTCvVuWfv2doh9szHDvAMyBzRjmB6OZ
	 oGDfkffzx42TRk+xWaao74iw5TaUXUMYV3NC1VGa96TZsbC3T0lYfywkSYbGivwx0iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817687;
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
	bh=6w1YqufQ5sjxU+LYeEIosjj/uLgebRfj42ZhrLPwXSE=;
	b=wH96RD9Y04EE6+Y31FjGzZEEFjfFp+lFmrdxL8FttHdD2TR5wThSMz9QWREZWE8p6x9v
	 auSjHkkYIGuOy+S3Svy1etxqp85Uf8Mn20a7VPAVGTkoQn7BSarofQxroCm6ULnAvS8Un
	 WwkLgkwJwTsXDTUz4S4TV307oozPAiydTjIYf9gIlhWU48EX7VmuN/SRYi5nQSEjJYzIB
	 TeT6KqLdBhyMMlPtZ1PnnbYeiIAtddlPnIkhFog9khRyUVbn0dGxt5imjsp3tih8ydBOU
	 2SIkJmoRScJTprL85PSQlzfTdzkcHjV0IQfWbfgZ5ivat4pQ/t8xDzhzJtwhYeT6+HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="SD/1cPvI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.59
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010059.outbound.protection.outlook.com [52.101.228.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E2B606A32F;
	Wed,  9 Dec 2026 12:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E2B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=SD/1cPvI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s1nEZzR01CBQFdqxdYv/N1R/zR5qNVJ2KBtbMMhb36iRizPO5RDoQWrc9LuRE/QfN33LgDugeoX71Wg8LUAQpQE81PMi6v8yqBKa7y0ABTZSlJsq+DNlS/XMQ0oy9vArsFmJ3G9psPqbY3tpAezZntAJxxQ9ixeBEbK8x5qB6hTBZqKPzX8NPVNT8aJJIXZV+4C+WGefODl4PcvoxWcw6IKzKneYwnkqfxomM0Hr7q4RhZqKz3jzUgLZ/0kxIHGnugji0HwkaIkkKdUkHnGjq6ZqIxTmXg2UGgp8wczNhHV3Ln/N5jThP1GD2vFfj6r/tQ0yG/OolZW/Pql3Xqhetw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6w1YqufQ5sjxU+LYeEIosjj/uLgebRfj42ZhrLPwXSE=;
 b=JSm56TmkZ3VbyfxR3j+GBOSMuvirxUGuqQ0P7rgxo0WqJm+QXj67Bfy3y5LKHhAlhmyufuc1A0AQ+NMEU6ZP9RVawDjayQaC5A6h2pM/4Qm/uSNjqFJzoapWShQDyxH8UIrHr/xpCmp0vgglg3nB1LxV3FRR0mWbx0y0Jhbq5nGd9gcVMiTemp2Ygh2qdF8B8k6k5nGONuR10c0WX259aI5htW4E9s2cCC1DP//fFfGc15TSyFC7IvQZEuGDzgon1CQDn45+MWuO/TiTRs0aZd1v0mPQ7yqTtqRedSVud2xIJjlcLHGDdK4+ciDueG2WqyrOwHxiIzzzVntP+FyLOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6w1YqufQ5sjxU+LYeEIosjj/uLgebRfj42ZhrLPwXSE=;
 b=SD/1cPvI2eULhBSmyiiVC0McEmEuyCDZsYor+r1tDReLTtQ4jU1gahtiD8iOa7nEclkBM/PgPIv/7EXWZ1p8U3XZz6tvzm21NBItL3j86oQa1Mlx04lDAArpD6R64Frvm1SonBALwdxXi6GTcrYp1mzK2ltqEVdyq6BQ0mSiN/0=
Received: from OS7PR01CA0275.jpnprd01.prod.outlook.com (2603:1096:604:259::12)
 by TYXPR01MB15741.jpnprd01.prod.outlook.com (2603:1096:405:29d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:01:22 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:259:cafe::31) by OS7PR01CA0275.outlook.office365.com
 (2603:1096:604:259::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:01:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:22 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id E6F7F3000247;
	Wed,  9 Dec 2026 21:01:19 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 11/16] counter: rz-mtu3-cnt: cache external input phase clock value
Date: Wed,  9 Dec 2026 13:59:34 +0200
Message-ID: <20261209115939.3587933-12-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|TYXPR01MB15741:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ef67aee2-bcea-4b9c-a650-08df55ec245f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026121527099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZZYDbdYX6EallRpnaQRFu5d1aLXm0nO3g2LMzjW2bffD6NKpZOekjubtcm1iJYzeuwOF6AvuFkRKg1BBIfrPVl/jNj0RYjtW8URVP39RYkzCYjbDugtm8/lDjTDTuWVAMbE2EL+gNTfG/xQ9nshz047F107Y4JmFhp0JDMs6yW/gAL65/SxUjhxD8cnUgehT9F9cl6GvjxLkiI77AGUBXqQMrQnMlkblvBtEEBADLgkJjHHL21rc/4usmSSiCAZ/STTCAlcsdPOK0GZanh8xFPYg072fbPdKfnPp028KAabhdV3x05m8miE8UxRDoCkQ8ZcV5xYuS0MlaLUOLvF+4kaekOuVKBPhFGsGjKgeWJMbbSZTZAehticg73IqqadcPqI2cxZ5wlYuqyjFbbin8g6z9XtPuPkVNRroxvB/9JBcTz1ZZhVV21wYLdGnfNajDazyR3fnjM+FRy4CxEBscw0Yg58XoqIgXFq/NRxcmADcM2e4OIqyW/XAD7U5i8k0pc7ftX4o5ltvZ2bonvTRfLylSbO0em9rGGYMC6lAdBXZ3PXnJyxCq45ocTO9wg8zpoubUryTwU+u11B97rs4V9281v61fJOy7VslxAr99Fxr1HEYtIyRFYnbvwyLjFo+jdwyyqLZ3dFzrTupi7SQJT+yifsl9+n1HXCr/ETlo2eFNOcPMu3gLDxpY8Mq2yHhTfewi6KpwSBXWkAX/Z9xIA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	llIm1qOazMFdE9oo/Fd1ezbDu+0sHzHnDhtmNWLiIvV4F4ylK1k/ouQXWIEoLiR2wbtY0ewZQuw3gEIQTe4QmiRNDgUJA0gxJYcl20E6XlvZeosqrXSdV0PHOp+G8bnWw0MkdjsNB2FWYjjFjuNj4/tPS7rDGQpDNaAYtSNBolTDgwvTB3SbgD/jKF8rz/GPdzN4dAFrrYADZLvVGc0uDO73cz4S17Y1arK8XXFvQleMCLEJy+9lpZKqPQZ+Wn3xq07CIS2UN3CDrHXvIYOzRyhyBCtXJbG+nzQ0rYs8p387nNqyjJkHMeLxUEIZJoub88TCoCgoIGbDVG5J9amHw7wqJL1UuyOWRqtVwSiEv5IKmEkqErI/5aXLkjrdjkjEOdkXq1i/Tk9zPfoFZn/PhHiqBzrlXwzK8w9ONSU0Knh0MvFbrTVxkHpUPJWVNHO3
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:22.0149
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef67aee2-bcea-4b9c-a650-08df55ec245f
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYXPR01MB15741

PHCKSEL selects between MTCLKA-MTCLKB and MTCLKC-MTCLKD pins for the
external input phase clock.

PHCKSEL only affects the 16-bit count backed by MTU2 and the 32-bit
count.

Cache the value written to external_input_phase_clock_select and restore
it on enable to bring the external_input_phase_clock_select sysfs entry
in line with the other entries.

Initialize the cached value from hardware during probe.

Always use the cached PHCKSEL value to remove the need to access
registers while counts might not be enabled.

Only restore it for the count backed by MTU2 as changing PHCKSEL for
MTU1 does not affect the pins used for the external input phase clock.

Check if any of these counts are enabled before writing the new PHCKSEL
value.

This prevents writing registers without actually owning the channel,
as the busy check inside ch->is_busy can race with PWM operations.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * initialize the cached PHCKSEL value from hardware during probe
 * resume the counter device before reading PHCKSEL
 * add rz_mtu3_get_phcksel()

V4:
 * no changes

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::mtclkc_mtclkd documentation

 drivers/counter/rz-mtu3-cnt.c | 51 ++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 16 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index f5e5bef27445..4aea8eaf7fc1 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -69,6 +69,7 @@
  * @ceiling: Cache for ceiling values
  * @count: Cache for count values
  * @timer_mode: Cache for timer mode values
+ * @mtclkc_mtclkd: Cache for external input phase clock select value
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
@@ -77,6 +78,7 @@ struct rz_mtu3_cnt {
 	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	bool mtclkc_mtclkd;
 };
 
 static const enum counter_function rz_mtu3_count_functions[] = {
@@ -178,6 +180,19 @@ static void rz_mtu3_set_count(struct rz_mtu3_channel *const ch, int id,
 		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TCNT, count);
 }
 
+static bool rz_mtu3_get_phcksel(struct rz_mtu3_channel *const ch)
+{
+	u16 tmdr3 = rz_mtu3_shared_reg_read(ch, RZ_MTU3_TMDR3);
+
+	return !!(tmdr3 & BIT(RZ_MTU3_TMDR3_PHCKSEL));
+}
+
+static void rz_mtu3_set_phcksel(struct rz_mtu3_channel *const ch, bool enable)
+{
+	rz_mtu3_shared_reg_update_bit(ch, RZ_MTU3_TMDR3, RZ_MTU3_TMDR3_PHCKSEL,
+				      enable);
+}
+
 static int rz_mtu3_count_read(struct counter_device *counter,
 			      struct counter_count *count, u64 *val)
 {
@@ -390,6 +405,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
+	rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
 			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
 
@@ -409,6 +426,8 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
+	if (id == RZ_MTU3_16_BIT_MTU2_CH)
+		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
 	rz_mtu3_set_count(ch, id, priv->count[id]);
@@ -570,17 +589,13 @@ static int rz_mtu3_ext_input_phase_clock_select_get(struct counter_device *count
 						    u32 *ext_input_phase_clock_select)
 {
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	unsigned long tmdr;
 	int ret;
 
 	ret = rz_mtu3_lock_if_ch0_is_enabled(priv);
 	if (ret)
 		return ret;
 
-	pm_runtime_get_sync(counter->parent);
-	tmdr = rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
-	pm_runtime_put(counter->parent);
-	*ext_input_phase_clock_select = test_bit(RZ_MTU3_TMDR3_PHCKSEL, &tmdr);
+	*ext_input_phase_clock_select = priv->mtclkc_mtclkd;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -596,11 +611,10 @@ static int rz_mtu3_ext_input_phase_clock_select_set(struct counter_device *count
 	if (ret)
 		return ret;
 
-	pm_runtime_get_sync(counter->parent);
-	rz_mtu3_shared_reg_update_bit(priv->ch, RZ_MTU3_TMDR3,
-				      RZ_MTU3_TMDR3_PHCKSEL,
-				      ext_input_phase_clock_select);
-	pm_runtime_put(counter->parent);
+	if (priv->count_is_enabled[RZ_MTU3_16_BIT_MTU2_CH] ||
+	    priv->count_is_enabled[RZ_MTU3_32_BIT_CH])
+		rz_mtu3_set_phcksel(priv->ch, ext_input_phase_clock_select);
+	priv->mtclkc_mtclkd = ext_input_phase_clock_select;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -630,8 +644,6 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	enum counter_function function;
-	bool mtclkc_mtclkd;
-	unsigned long tmdr;
 	int ret;
 
 	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
@@ -648,10 +660,8 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	*action = COUNTER_SYNAPSE_ACTION_NONE;
 
 	if (count->id != RZ_MTU3_16_BIT_MTU1_CH) {
-		tmdr = rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
-		mtclkc_mtclkd = test_bit(RZ_MTU3_TMDR3_PHCKSEL, &tmdr);
-		if ((mtclkc_mtclkd && is_signal_ab) ||
-		    (!mtclkc_mtclkd && !is_signal_ab)) {
+		if ((priv->mtclkc_mtclkd && is_signal_ab) ||
+		    (!priv->mtclkc_mtclkd && !is_signal_ab)) {
 			mutex_unlock(&priv->lock);
 			return 0;
 		}
@@ -841,9 +851,18 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] = U16_MAX;
 	priv->ceiling[RZ_MTU3_32_BIT_CH] = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret)
+		return ret;
+
+	priv->mtclkc_mtclkd = rz_mtu3_get_phcksel(priv->ch);
+
 	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
 		priv->timer_mode[i] = RZ_MTU3_TMDR1_PH_CNT_MODE_1;
 
+	pm_runtime_put_sync(dev);
+
 	mutex_init(&priv->lock);
 
 	counter->name = dev_name(dev);
-- 
2.56.1
