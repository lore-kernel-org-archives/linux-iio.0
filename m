Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817689;
	b=1ppyJNyDrQJ9CgteTaVH29ZztdnAA6pvI8qaRXJuaVyxUhPvxGar9ba/mhyKXSAcnBym
	 jU6wE50eJNwxfZIBea/5ULavpIai8kl6cUYvaFoyObjOTH9faCITe6BY5k9C4BdXaWfqv
	 zEA9+72HA46WaVOozWtggkcdeRV+dIe3RUmIb+QV+ZXd91D2/cHwJiXj6CXH9j4bnvr8+
	 imQhFwUWi36LHjSn2cA1lQiTjNvKm7w5a71BqWbc8Qn+Y1HlBFgo/ARjWVsKmxi9Xo34o
	 JeLGA9ius++WiptSLsdSS50Yj9ZFFnMOF9z3baXG5e5OL0XngTzN2P5BRgQ5h4EqnLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817689;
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
	bh=UlylGTF5u4pXaV52hnG+SycYGZB5BmBm30/1nl0ZSfk=;
	b=zdjTZoACPFv1mlSVjalRIPV8JGnjCfrPZd07kvLLUmdotrcFMlizCQaVY4NF7jiYDs5r
	 uCtfHr0n0qnd3yR3Axh6cdKMkxeo57JYWMVuV1DYVvBuqkNStrvS/IbULmm6FaDfZHa0z
	 7YqkrOx0vpTIQWIGMdUq4ydo9zeGqqm66c/O+wHrZ7D8Dio0EEV3wOpBSbYAwEq+ltlVc
	 hj1tstWV9VGto+gMCrcPVYTjZQ1xNBFtLTbePkCJixSS3/SVXJWrzuCdWmEzInOSgtK4I
	 +Zr+ci4evSr9Vrg52Y75yqUrKONqh/+/6l4L1by6LHKiW7KVqszBlOYOaWhaRvy2WGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=D3t6rh3d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.6
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011006.outbound.protection.outlook.com [40.107.74.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA275606A692;
	Wed,  9 Dec 2026 12:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA275606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=D3t6rh3d
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OROZuZ2B3D/CmToGCqimmGLLsnDJOOrRfF0UC7OOfBl40nvU7i8vXoKuumxJYug0U/tnMxqzvxioAi+8dWX3svCt4o1Ds3EhrNCaeeaVd54fqo/rgrnJg+5EOMFzw4dLKZ1xAooexBtrJAZxgzo/8FXusxDZtF+IUJNtSPkz3bUJzQi/2MMMUYjdKkur5SWooWOPm/AL03TffK43XM0K5iGuK/EeUAC3pPJDe6O3X1L5rDiz3o71Js/ymfr604MHTCWU8J+OIFcWy4xCm/l75o6VeNg0KjmkwxyWKSCQ8xpTAlo3YJrBICo8Hd0dVK4Kwy7NPM1uTp81lCmMZ6ZLMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UlylGTF5u4pXaV52hnG+SycYGZB5BmBm30/1nl0ZSfk=;
 b=mqD7MiwkAH2HlbqYCTJRn+3xK8Ka9bVgyFYHZzfFMPcm15Wlag1/xhaK2IdzT9cqYxaqkBgANqcg7oszo/U+uiIDguzOqrCUMOsEEfaVzHfX2RnpmXhINLE7KU/mDYTxaIZCHKFwrf9Mfsr4DavhKmyo4l+FnflRK5AlXzq/8K1BMHn0bnPFRe3Tqvvoe+rDuKtg3GOWll17O1DoZyfY9+z2DIHK/F46ZomN/sXfh5NpgF/qcPbTpeN6JE2fggkm5YhOkJmxO8Aoy9k8TRORinmVImYeZGaalOwGeQ2cmEQ5xf4+eqw0n5X1i0NMEb+7B0Aqy4o3uSv9vY+e5YyFxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UlylGTF5u4pXaV52hnG+SycYGZB5BmBm30/1nl0ZSfk=;
 b=D3t6rh3dG2q2Kej0ds01HV581O7z50EJqZzyKCq2qWguX6A5d1+q+XSFw3RjFU3ndNc+7xb4mWj7cxp/PUvYF9vXR8I5iPIRP+Tipc2vnRen07Eitrh0hgzna93RErRNQ33cLUArQVDxgwX/Ap2N+C4a3TepJ08LnYym6TwbiQU=
Received: from OS0P286CA0068.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:9f::19)
 by TYRPR01MB12460.jpnprd01.prod.outlook.com (2603:1096:405:106::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 9 Dec
 2026 12:01:25 +0000
Received: from OS3PEPF0000003B.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:9f:cafe::1a) by OS0P286CA0068.outlook.office365.com
 (2603:1096:604:9f::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:01:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003B.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:24 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id D608F3000247;
	Wed,  9 Dec 2026 21:01:22 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 12/16] counter: rz-mtu3-cnt: cache direction values
Date: Wed,  9 Dec 2026 13:59:35 +0200
Message-ID: <20261209115939.3587933-13-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003B:EE_|TYRPR01MB12460:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: c7c30d4d-c547-47c4-f9ac-08df55ec261b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	Liti3HUrK4EJw0OUIufOehRuQIkYyHcFtEl61yFHwWCZKNCMRc7xrbUX0ZUgHRe9TrE36OYnshwg0JwLfYu2b2wFGIh965CptlWcYQMGhkN28Iv5ajz8213DajhWld04vGazJHXU1CxLIEVNZmcfnKVDtGomYnywIsW3Vab8GRS0qHc7Sp6u0Wz1iNh9v4NDi2oozVyDaud81C79PzU3IWtOY0ttdQ9RE468I4Na4XBT6Uw+r9vGrbGWzgXqGPsXEDbXSVqFSFi8BhkmlbioMbkxrRMmHCx1MA9eYdo/IAjVD06EvjcsKIVU8Pz0Sn8iGiv4TJmpA2voZLAP9NoH4jtgzjQyDo5VuBAH+v4HzcNbUZmI4Oaa1R6tm6cLRx8EWCy3p3eZwWcE0eVRbbnIVOSAJRdTn0IPfeoSPR2HZ2cnIeiOFLYkZD0yzak5kyxj4pLOEP1NSaOoiDiR9FFkVj8Xgh1mm57jF3Ya4//aOQ60DK23TaWgU0/n6n03jFfBuod58su+tTKG6ueEyFnBcZ5VvY3IIH3OLqWBCGC7a7uyy25CDzZbxPVuTJYfJksCLZuuYGD9YX2TxpjPz1e6uygHLt6cXKFJ+tPsLpr9S3vspH/3YR/hcdW4M4jgWzGiSRvnzXaumTDuRn6LZ7utuGhWVjTsG0vn9sPEgDT8d2KTipfs5+N4f28Mc2KerpfzBS5ikjEYZym/JPp5xuIPUg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6ABH0hOH/SPHne+dVtYv/wk9fkV9sNeL+qrGXeQ3PlqwplqzOzhFOKyV4kaKUHFcOKEU6wdO4T3rBZa9xUF1T/25GfO1OVTPFwaG04ye8fIUdtGc+w4FZ58KBN3ZiAwvy+qJcGjJGNpCRu36vnFL1aE3kA3mwSA7kOuURWtIF6lg3NrUm1JUrRouncAXlHghs7H9YI1Eia1zbKAAF/pPmYY0o3+9BuUdUeoRUMU/ass3QZ5W5mQmFLIqJeTCdgVrqQULiJIQw2R5c6CDefeLGDzmP0hlqs8mP0JLPJlNuOLKvaFGavC3a8xxHoFTDrDhUBEXbFobNqPbfQRUHsUW0wTn7ZBceBJ/3vlWfPx7NE7JVVqEf6nBHdLFhhmp4QQsbjzG3hEASP4XEBZEy4v+d46tTOWFXGTN7S886BuG4ZQreacSsXWcu3/BpkymVLyU
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:24.9268
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c7c30d4d-c547-47c4-f9ac-08df55ec261b
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003B.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12460

Reading registers without the count being enabled is an issue as the
ch->is_busy check inside rz_mtu3_lock_if_count_is_enabled() can race
with PWM operations.

Cache the direction value on every read and on disable, and return the
cached value if the count is disabled.

Initialize the cached directions from hardware during probe.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * read directions while holding a runtime PM reference
 * mention probe initialization in the commit message

V4:
 * initialize cached directions from hardware in probe

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::direction documentation

 drivers/counter/rz-mtu3-cnt.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 4aea8eaf7fc1..98f64c2cd6eb 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -70,6 +70,7 @@
  * @count: Cache for count values
  * @timer_mode: Cache for timer mode values
  * @mtclkc_mtclkd: Cache for external input phase clock select value
+ * @direction: Cache for direction values
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
@@ -78,6 +79,7 @@ struct rz_mtu3_cnt {
 	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	bool direction[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool mtclkc_mtclkd;
 };
 
@@ -193,6 +195,13 @@ static void rz_mtu3_set_phcksel(struct rz_mtu3_channel *const ch, bool enable)
 				      enable);
 }
 
+static bool rz_mtu3_get_direction(struct rz_mtu3_channel *const ch)
+{
+	u8 tsr = rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TSR);
+
+	return !!(tsr & RZ_MTU3_TSR_TCFD);
+}
+
 static int rz_mtu3_count_read(struct counter_device *counter,
 			      struct counter_count *count, u64 *val)
 {
@@ -325,18 +334,17 @@ static int rz_mtu3_count_direction_read(struct counter_device *counter,
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 	int ret;
-	u8 tsr;
 
 	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
 	if (ret)
 		return ret;
 
-	pm_runtime_get_sync(counter->parent);
-	tsr = rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TSR);
-	pm_runtime_put(counter->parent);
+	if (priv->count_is_enabled[count->id])
+		priv->direction[count->id] = rz_mtu3_get_direction(ch);
 
-	*direction = (tsr & RZ_MTU3_TSR_TCFD) ?
+	*direction = priv->direction[count->id] ?
 		COUNTER_COUNT_DIRECTION_FORWARD : COUNTER_COUNT_DIRECTION_BACKWARD;
+
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -479,6 +487,7 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	priv->count[id] = rz_mtu3_get_count(ch, id);
+	priv->direction[id] = rz_mtu3_get_direction(ch);
 
 	if (id == RZ_MTU3_32_BIT_CH) {
 		rz_mtu3_disable(ch2);
@@ -858,8 +867,12 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 
 	priv->mtclkc_mtclkd = rz_mtu3_get_phcksel(priv->ch);
 
-	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
+	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++) {
+		struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, i);
+
 		priv->timer_mode[i] = RZ_MTU3_TMDR1_PH_CNT_MODE_1;
+		priv->direction[i] = rz_mtu3_get_direction(ch);
+	}
 
 	pm_runtime_put_sync(dev);
 
-- 
2.56.1
