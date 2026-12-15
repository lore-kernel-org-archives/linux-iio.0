Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344341;
	b=lBQxQZNiFXOubbDTl7k9uq5WCCbRYFWD0kQ8AZPk0m3bG6KIfkVgEDdziwD6+odnp3O4
	 27CTHbl1fLc23i1pf2mzxzUOhKaRci4uDJgMGZyV5qNSkkzKc19VQa8+5U5KwiWMGUECL
	 p8imq0ABQOXC5zQ/AN0BrtfQ3SeyvZ/iRO9WWsX4LVBVZSAxviMHkCvh/RiL6Nr76nL05
	 cW3jo/w+hT1bsCHUtZOzg6TpWZ/eVsG+Yv4mr464ApEWSUWKp0kvLUzAybdh5IT8A+byK
	 ZF7vQ3wAJEl+uDtArX5bKBDvUoBbQ9y7YyYbZl29Q6FPkpa5a9O2LGShnoTjym066IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344341;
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
	bh=VaL6DgzZ+ICwEpaQD4su7N9G7YZ9OhfP4BPoE+2n5k4=;
	b=jP8hXTng3Z+LYwa/jh+TTxj5gKDWAcgMjHTwA55tIs+m1IxfWE6IfQ3/ysqvFBUtTVGE
	 B61cPBdjRGsbRM6xyYz+CDUxe7zG7jWsn6MhRhcqRLcdK1fPVkIt1Cv9EkRfwkjoWNYlw
	 r9Rx6TMdCAIz2osfOQyU1GOBo0Zy5ffvhd8bg15Ug/bK7VqiOg8ZI5Ndu31ljrM/jrZsh
	 ST0gzTHZawlBNT3oQMhp241EejUawORyPBxEhZxVx/ms5U8cN0aNXvR2hVT07iHhuNfZl
	 fsf3SfjESBwVG1dxZRmNAfQ175InuN0jrLEYpfi1GirvYNUZTd9Wf3koGVr8veiBEKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=htt97ZHO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.66
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011066.outbound.protection.outlook.com [40.107.74.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E810606A69F;
	Tue, 15 Dec 2026 14:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E810606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=htt97ZHO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DH3fxEmjPXsbeU7xsa8vNMXcwFV24RMsSGTDE+Cr3+f77cP23yFwOVBqANBws5VhanzLLVlRHZD6hm97DgHbyHn0Bb6di8p2NNpvIJIKo8Ihti/VL6huQ0VjdpBm7//I3sZcqk5F/+3Ed5qa4vJiR2zNU8V7D56uFiHy49Tad8JN+opkuqUin3eo9vntJT3FskhURZQlA7azfwiLi2/ByoogOvJZsktRt4A2/Sr/30x2ypnwhU1IA5+2sJyxGSYKRklspuaYCDWBdDixGiN4Hx4wPfiu7h1MhdkS3eQNsaaIpvEHPPrhfYfv9wcIdgAiYNjcjsX1AhyB5/BosDK32A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VaL6DgzZ+ICwEpaQD4su7N9G7YZ9OhfP4BPoE+2n5k4=;
 b=tRo7JtaTuXFeIrA/BWrlVw5ru/TX7Qwzupm0PJCIqd1+YEKFB5hKwCMUn486arzt3mHEHhAVtEofjwaHmAEOiAzqO7vhCpI3ffrPlv+EQEpKVa4euENLKqytjJQUHxFuo5xLS+E1R/0ilo2kkp8p+S7vS/BM3v6meMjSOCloCxqbOQHFWuLsn+3IRDglHaUJ+6Uz3SuoTWNgUYu4R/lg1DGzu9KHj2hybWBnsizMdg18bFdRRfIXWUwMK/LcbdobgK9z3hUQ0mm1SNUu85VsUO4Rv0ansiwaxkI+m/Yriy22GoM7KUEEnLeB0pjjcA9raA+vucxoinEvoexqxvK91Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VaL6DgzZ+ICwEpaQD4su7N9G7YZ9OhfP4BPoE+2n5k4=;
 b=htt97ZHOSF0kxz/+SVfGoQDAiFxgjiUJrgUAtgOub1NAsXnwUfu3DbSaRkwelmTMOXqePGdv9Mjo5P1zSeREmGEQqz0stYRJgjKEAytO28vWyFYpeHDk1F5oIc/MJ9YgnMeQdK4MMPqwFEaxOLgF7yhSYHnczNTpM+eiyeQyr+k=
Received: from OS0PR01CA0021.jpnprd01.prod.outlook.com (2603:1096:604:25::8)
 by OS9PR01MB13222.jpnprd01.prod.outlook.com (2603:1096:604:313::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:18:58 +0000
Received: from OS1PEPF0000D210.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:25:cafe::2d) by OS0PR01CA0021.outlook.office365.com
 (2603:1096:604:25::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.13 via Frontend Transport; Tue,
 15 Dec 2026 14:18:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D210.mail.protection.outlook.com (10.167.240.39) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:58 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 51D273000283;
	Tue, 15 Dec 2026 23:18:56 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 15/19] counter: rz-mtu3-cnt: cache direction values
Date: Tue, 15 Dec 2026 16:16:51 +0200
Message-ID: <20261215141655.768327-16-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D210:EE_|OS9PR01MB13222:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 043122ff-8315-4527-a6ae-08df5ab65c01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261026121527099003|261009223027099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	+Hzek9+NaYD7mwF/UoYmnZaF4kF+3exuJLI87ionJoEpslNTMp9UO3crxdPULnm8fXX0P+OpvZnb/mVr6a92tXw3CaxbCcRTPg5MvlzPYfev6gF/C/XTsd5MRcfGE3xdbtEiDGugyAMkdtSYo01nSFifJBZKNWx9s3wLV/EyfbXeDgVgNixl05ruv8CruDAlb8h8Gi7rMxLjPcugQizH+Q7pO5u9e9Z9aCkWTL3RKzLiKUWQomQnp54curKbauTLIhlEHmbJNe2Js2jod8DYb1hc0UNSjD+5KnLTosYT613mwVId5qsOD/sMji9kwGwEWIFEOg0DJgx1+ofmuGccTjAatEaocq9SZFds/puGh4DTuvR2JkkQ0RGD26voXpeyO4qqr7L5HGk+M9OEQdYcw0QbK/3bOnsnoeOgGSLHE7yY36w/C8YxC7M6m9fT67UH24EVpjy50yHoiSh52F0tcMb4HRCwlvLiT9XTGicH2FqJ9vDKCVh5RnrtlbAe9W7jrcSoWqYnAyftDxmZPYiDhmPhy6okNe5l3NxybTTvUvOEHWWbYEAJMwV487ByxOrmt+1YWyCnynBFSVOxbrTnhR9Lqml0njAAC8cAeOEcNsCdHPJv8SuCcW3yDmgWNHkuVDs+zo5hgcBhqaNcfCN0w4PfDWzwtvuDuZ5JlaIAbus57GOPBORaoD6KA3kQN+rwJy0qRRzjcQZFnMt2DDzp9A==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261026121527099003)(261009223027099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	r1UiK/2SCfwB4cJwG7MrHbXakCdZla99x+fdX0N6RzJiSDMYkYsz4jgG9BGlc3TuRq8wGxQDbDjay//ZBbASvNLJmJCuMGj0Vxc+gyeg1o78GVExpuTcwFkkIRBWCrcVx90aPcfejhM2N2/uHL4we+Ixdqlm4jqmA4pfJ0DPLHwgaahjyLOYn+KEDBvhsKMxSuN9cFQUwllDzEkc+7st6tdHEvol+6DWE+6aKm1KFh2qGJ4g29hOc9gnEkxeDEurNZbzVjYzY9aYEJ0S4yXQZbeUX6y0RTI1IASO5TrReCHxnwhfI/YVLWTssCKYxsfZ/P8BVNqoqtsagenFKdNyApxhHeeG8jg1ja2ZAXLVT9cppv92eecrVbO3I/eYydeqbVADNhUgj6ibXHfzcn1LPypPgM+WHDb1uDKw/VfGdXzcR/PuAYAhlVApHUyHWYvy
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:58.3416
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 043122ff-8315-4527-a6ae-08df5ab65c01
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D210.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB13222

Reading registers without the count being enabled is an issue as the
ch->is_busy check inside rz_mtu3_lock_if_count_is_enabled() can race
with PWM operations.

Cache the direction value on every read and on disable, and return the
cached value if the count is disabled.

Initialize the cached directions from hardware during probe.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das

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
index f339b8675b2b..0eb54e80f94d 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -81,6 +81,7 @@
  * @timer_mode: Cache for timer mode values
  * @pcb: Cache for TCR2.PCB values
  * @mtclkc_mtclkd: Cache for external input phase clock select value
+ * @direction: Cache for direction values
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
@@ -90,6 +91,7 @@ struct rz_mtu3_cnt {
 	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u8 pcb[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	bool direction[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool mtclkc_mtclkd;
 };
 
@@ -203,6 +205,13 @@ static void rz_mtu3_set_phcksel(struct rz_mtu3_channel *const ch, bool enable)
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
@@ -379,18 +388,17 @@ static int rz_mtu3_count_direction_read(struct counter_device *counter,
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
@@ -535,6 +543,7 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	priv->count[id] = rz_mtu3_get_count(ch, id);
+	priv->direction[id] = rz_mtu3_get_direction(ch);
 
 	rz_mtu3_count_stop(counter, id);
 
@@ -913,8 +922,12 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 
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
