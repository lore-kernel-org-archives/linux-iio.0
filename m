Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344340;
	b=YaVdHp+Nq9TjwARHGXXMnDRdPxkD4UDys+toU/uicoMsjCOEAkh7miLCyAxhlrGQOGwa
	 BhWZOOvYX4wtovBz8Dg/2TNszSoFw6x74m/SHJaIEMbBk3vtDRhCrs1tdFw76tflRDEVg
	 G9oRaW1dL9kBRqfAEIzF4IoEOu62fxOgUXBNDA2kN7D+D1y8XCc9mpo9WpZOfHI+lDNGD
	 OZLf5qLdTkYVxesDkkG9Yhctw3s27X5BGmQUx/42oQQ9lbSsnlfznZ7X/eSqSvuj5bH6R
	 gOHdLNSBtCqZYerDa4Jqjf03WCKfzmcw8aSwpeyMS0RKVooDqZU80jhE/RcbLIzpMBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344340;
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
	bh=YulAu7wBDdeoPGaTOekPKZx5/5dN8ST0R1Wj3KR8efA=;
	b=TEBYB703qFYQg85F4T/Ue+XTW4mZ8brR0jKE9xrsgVxG3ZJN6vHjzzUK6BOA0C/Yh6n6
	 kvf0w1MtPOyxyWQx8d97ZiO/QEOGEsgCc8czYTs7ybqZ1UnTtkoJ9igCJ768jO+m5Uiuo
	 KpZGYWjAMdP41OHCSvaXg1vsYSoF2qUTBSJZOWXMSGYYz9Dy2BUFtePwWWW7lppE7jf3F
	 4YGPpXusiDQd5MkWBaI1FQiZ7CZymlVJ+8LL5WTMhORK2K9CqUFZ1VJsfIwEcuHqyCrPE
	 8iRr4KyleRF1kBKgkyX3k8apUqnhZa6zSHz6bQ2U2fJ1mD5iNujDlTiEApH3W4Q/NLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=iF1udMeX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.35
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010035.outbound.protection.outlook.com [52.101.228.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC3F606A6BB;
	Tue, 15 Dec 2026 14:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC3F606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=iF1udMeX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UWV1BtVfQBMwpZwsaoF1UWSjEmyiDV2SUCBh7a6SEu7HER32WBapFs3CO/GZqA2O+1f0vzYKkEluU6NhxPVGwU3cOEAC9u9DBWck3tK2G9gzo0FUWysIZI7mtzkKWTlgmkz5filWo/qDNCIBpKgo3ztAxc6djmsoDCogmwhKVUv0ZdDsoP5Ox/yPgomUeeqP4GLe/dnPWnJ319UVnmelUXTwlfB3f2z1HK+yAzj3Z+zjjPgwJIjSVCxusXjb+j1zVmjA+7x1F3gsSpqfXGiKDTgeK9xXkzWbVKEYvD6Kd0C4ubIO+WZGbLEEiVIhJEw9+fNhTakTR9/pADybF+cswA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YulAu7wBDdeoPGaTOekPKZx5/5dN8ST0R1Wj3KR8efA=;
 b=CHVuiITMkQWezzBQvU1OqaqfSQed2/caHbZ0oRmPbryD0garREYuphDskwDVsxW0XDV5DkVvGm4cCwfTKxmXQj4S9APxU4rcHAI8apxiwwzMr+11uP68mE09O/kRopthY2771kAI0+YZtfroRekImaByR/+UZZYgz9vvE5huErF4oV/1lL+fvYtK9VP48vo2qZlmfV60RhQ5+XLkSq1Fv89gk742lq4dqSq7CPtO4ahiNA7FSdC0IRs45kbVFJuZCjOS3ox2DvP+t5IVtDSrZjZM93tJi3l0z4VN7ZJnIs1JYX7QB3Y/5zd5qTEOypH+sR+tVIMMwK+C5Zs4VzZkjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YulAu7wBDdeoPGaTOekPKZx5/5dN8ST0R1Wj3KR8efA=;
 b=iF1udMeXb9U7KS9NDoUDjpf6Ket1WTwNI9jTQUCRjo3ktRrF9QcfbX78pI4N783TGSpLFIJCFs74KCkNrkfB//5yedLSf5XKz8udfJm84wxQbKVStOgo2YZr7aYuHUdQN287/PYzXRSbTq7flUbJC1TuH03iN1qIDjsshDe4foc=
Received: from TYCP286CA0309.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:38b::10)
 by TYKPR01MB363408.jpnprd01.prod.outlook.com (2603:1096:403:900::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:18:55 +0000
Received: from TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b:cafe::5b) by TYCP286CA0309.outlook.office365.com
 (2603:1096:400:38b::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005621.mail.protection.outlook.com (10.167.240.52) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:55 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 79DA43000283;
	Tue, 15 Dec 2026 23:18:53 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 14/19] counter: rz-mtu3-cnt: cache external input phase clock value
Date: Tue, 15 Dec 2026 16:16:50 +0200
Message-ID: <20261215141655.768327-15-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005621:EE_|TYKPR01MB363408:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: bd5c5cc2-d3bf-4bf4-9a9b-08df5ab65a45
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	MdfCjKBioKC4YmGBxLrJkLZv7ALArdf+Rk3rSwXmG0iqUISdr/L37Uvw1N3PU94oozVHC0ecSp4fXN8cfV285B6SrpvEyHmKI/MmdyvyNBK2rmBxpGEUHCTjZB7RF5OCQXTNBRaEHCBnNuTnJVH+gEMjjFSZuPn/pX1cX6HHf00fG8Cp1tkBU5b8kscHfgfDq1OfW8Ph0mUKpOI3IrjpRYBLapjAW1S131Lf7l5/JzmG1i2NuPHiHTZ6rNUd892YqpPopGZ3TiuoN0Zp21MmT3BIFtyPFKu/JYFaIGNrrMXO9OeRxcipwAflMvg8joSyTmbAmgCiIoBiBCHEgrSMQT5H1rhUpZgIWyRPPQU8IQV7hLg2Cjbkzdm0/yVfxei2MMDBgYd56ugmkBqlaHKiGoWzS8iJkY/KgPsdW2bDWRPZF9u+uT5AL8ZZX2Lf7UttmfHtMP+3RjGxJppundpListVKJhdVJvfr7ZANtThuauD9Hhx6tCzXVXK7fduUkL0/c1FvK4k5gjL6gEDJh6vigpHPnP2PdQalSFmy5/+9Ge3UbcZRCm3U3gaKmrN9LaR8gWXKAWk+qkJBMeqnH5XRMEo0WwzOFpkykl/b1EK0wnUux+C1Nz9qxv2RypbqQAUDnttEHejiydplLM2wengi5bNyIvvWDgZ8R0eVaYAgGGIccbxwDZksc8ZfuBER7kNBx3sqbFWeCyfTYn+lxirFQ==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bQJ4+WKgx8vkxGuVyuR6q1MgE23gT4QBx3XJ1UDeTmQTo+4nI8fM8OyWd1wCm2Dhhf2QyMdojU0HG06O+qfI/HwN+IvUnZp12I7L76DWSUsbVjYqaxKn79PVgl45yNFVa/tme+xCDKIzrb+FDHe67vzKIcq4kRywSy2/JBxh5BSGI8IjcEsQDAt+3je5ajaHI4d+n+tNRPTL1yzB8xFnYKVKnS9H3KMG3RjzyWQ/rQ58kajDeOhiD1Ebxv6nFKzDMlh558sjsQaL/uHjTNVosbWwZkRkoF311hASL9E6aPIVvO5K4u2eXAmdTwGkjIpIub2+ZGWb6Sz/oMoNfT/SEWAtR7om6tjMi/oQSa6KFyl8Tt/08O0sCBb5evfaJQKMEjXX5X6S2/2Ii2KW8kEmOONkJb2Wum+UR/udBYxZTwNRGApyl0LCrgYajLWFZr+F
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:55.4451
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd5c5cc2-d3bf-4bf4-9a9b-08df5ab65a45
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005621.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYKPR01MB363408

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
as the ch->is_busy check inside rz_mtu3_lock_if_ch0_is_enabled() can
race with PWM operations.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the runtime PM calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das
 * adapt to the new "resume device before reading TMDR3" patch
 * fix ch->is_busy message wording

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

 drivers/counter/rz-mtu3-cnt.c | 58 +++++++++++++++++++++--------------
 1 file changed, 35 insertions(+), 23 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 612a4dc41042..f339b8675b2b 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -80,6 +80,7 @@
  * @count: Cache for count values
  * @timer_mode: Cache for timer mode values
  * @pcb: Cache for TCR2.PCB values
+ * @mtclkc_mtclkd: Cache for external input phase clock select value
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
@@ -89,6 +90,7 @@ struct rz_mtu3_cnt {
 	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u8 pcb[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	bool mtclkc_mtclkd;
 };
 
 static const enum counter_function rz_mtu3_count_functions[] = {
@@ -188,6 +190,19 @@ static void rz_mtu3_set_count(struct rz_mtu3_channel *const ch, int id,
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
@@ -443,6 +458,8 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
+	rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+
 	rz_mtu3_set_pcb(ch1, priv->pcb[RZ_MTU3_32_BIT_CH]);
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
 			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
@@ -463,6 +480,8 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
+	if (id == RZ_MTU3_16_BIT_MTU2_CH)
+		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
 	rz_mtu3_set_pcb(ch, priv->pcb[id]);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
@@ -625,17 +644,13 @@ static int rz_mtu3_ext_input_phase_clock_select_get(struct counter_device *count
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
@@ -651,11 +666,10 @@ static int rz_mtu3_ext_input_phase_clock_select_set(struct counter_device *count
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
@@ -685,8 +699,6 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	enum counter_function function;
-	bool mtclkc_mtclkd;
-	unsigned long tmdr;
 	int ret;
 
 	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
@@ -703,17 +715,8 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	*action = COUNTER_SYNAPSE_ACTION_NONE;
 
 	if (count->id != RZ_MTU3_16_BIT_MTU1_CH) {
-		ret = pm_runtime_resume_and_get(counter->parent);
-		if (ret) {
-			mutex_unlock(&priv->lock);
-			return ret;
-		}
-
-		tmdr = rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
-		pm_runtime_put(counter->parent);
-		mtclkc_mtclkd = test_bit(RZ_MTU3_TMDR3_PHCKSEL, &tmdr);
-		if ((mtclkc_mtclkd && is_signal_ab) ||
-		    (!mtclkc_mtclkd && !is_signal_ab)) {
+		if ((priv->mtclkc_mtclkd && is_signal_ab) ||
+		    (!priv->mtclkc_mtclkd && !is_signal_ab)) {
 			mutex_unlock(&priv->lock);
 			return 0;
 		}
@@ -903,9 +906,18 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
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
