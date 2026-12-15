Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344337;
	b=Y73QdAGSKYPAYaRUbqUlGH6N94oZp/e6tdk6TWILrs0MKwtO8hV6qEovawsxrT4oyLsN
	 80LGkF5fAokERe6IZqvVcaCOrbmpq+ic1/G4oM8OdsBI4ytE1dHX6JYUFC4VnN7UJxSmq
	 DCfHfdLJxkiJyvLE7tOclobZ4Eg4HcBCc+lOowvCXnLb9ZLxyPkBUtyZy82GaQfcZr4Xx
	 pDbRTc7NbAdNmIND0FjOhFrN+FgwIygdVydq1EM6wdDq7574P1Q94xoqwLeLDd9Qw5iK5
	 /Ptpk1yFiR7ia89hO8BYlSvxLwdAeW72KsWFvSOIwbGGAyxB7Cr3BpBaD9HsXc1e5dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344337;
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
	bh=wfYF3RQ+f/2HaMwfWFvjyN7P/prCM9KVulOKaqmjvks=;
	b=01kUQT8nAvR7Eko/6z5g27d0ZLof7z1XpRJtXa60JBCN7bgg1xdIRsu8PA5cW5ERu/1c
	 Brz00SUSHalOvRgs7+to4EYh6h0DR0ZPQ1myIWCX+LpFTvzMMreOFBYo7Eti65hVCDo6v
	 9t1ZbxZT8WSsaWHScBCn0bWZAPpNE8PkcwHEaq8AYqGEVq3ciNrxgt60/4nuNjBjy1XmE
	 OZ2um4GeAOzw5QMwh665OM5e7BEo0QdtwHywU9r8O/92N8n3YtFc957kfEwcgSUEEn3a/
	 0IeWpeJwf2gJuBfSVgbEAOmLjkP1DqvhAGf72qoOajoF7vsywJNxvuyh++Q233i7eGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=apo0QOLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.36
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011036.outbound.protection.outlook.com [40.107.74.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA573606A6A5;
	Tue, 15 Dec 2026 14:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA573606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=apo0QOLi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e6g3hx0jHmqz9D9WASxltha3qiy09/JCVWQlDNB/zE95F4XmYheXcpe2eTnYgdH2E0Ss7VItJfU3qI+kijRqV3TnXqkMtsLPRaweuLWLWgPWncPw0BZ91VhLPirGvc7j/dQdEiTr/+Lb3pLM7e0UM7x4yBw6+TZbumTtMvyWxjfN2ZGhvksYjgY5GQSQfdLqu2DRJhsZsU0fSku0UVDnt/B+bB8H/sMU4ruZLxER7zQyAun9FsPkDRYJd2LYL+v4KikM+LflJeWbwjZtKRSPKMrxBHLbsBbEtUYaiq3A7DNuUyBY7PGeRgwsiowpzkMViMxTEAPbVMOnmMeGxzD4Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wfYF3RQ+f/2HaMwfWFvjyN7P/prCM9KVulOKaqmjvks=;
 b=OkrgGLqWr9oIz/t/tk6U2BwymuK1JC5eowbQMAVX0AAaXTe8YIGt3OChMCXhvaIrQ3yISaMHf4pZmpxUH6S7YWuf5HaA104/s6g3yDujwU/4osLkIJtg7hqzvqMr5pWOauYEVLgAnReCCvnPHbU3hGnNy67KgO8U/1teJ71BETyWiYI+nWpLJ4fwtKIQrpsKsTYUiSh06WS/gy8WaVKuvWJKIKnXZnnFvw+q6yYlPeTGbxGJ8i9rsSLQyb3/oXpLIfRwm6f0LO3bg/nKpUX0HuemDC/1dxgmeX1ezIgr9BPR7rK2ikh+trbkOJcv3Rqr00m9wPMfhBknICdgl7MYTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wfYF3RQ+f/2HaMwfWFvjyN7P/prCM9KVulOKaqmjvks=;
 b=apo0QOLirs3Jpt6IBznFOIfMT3HHEME70MXLxbrH5gQPBYaaPElw2Y1lpNW5teXW+Vm4Pq1NTgkCH04hRN3J3/HFqL7F9jp3v6KsyNCNO9wWHkjZRFZpBpXthjenHqxqKq1aAY7WeArqlxQ8w17QzLRhbwiXv32fa/DF6+H6BfM=
Received: from TYCPR01CA0189.jpnprd01.prod.outlook.com (2603:1096:400:2b0::14)
 by TYCPR01MB9450.jpnprd01.prod.outlook.com (2603:1096:400:198::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:18:52 +0000
Received: from TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b0:cafe::5d) by TYCPR01CA0189.outlook.office365.com
 (2603:1096:400:2b0::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4D.mail.protection.outlook.com (10.167.253.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:52 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id A45953000283;
	Tue, 15 Dec 2026 23:18:50 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 13/19] counter: rz-mtu3-cnt: cache function values
Date: Tue, 15 Dec 2026 16:16:49 +0200
Message-ID: <20261215141655.768327-14-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4D:EE_|TYCPR01MB9450:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 4a31153a-2e55-42a0-e057-08df5ab65895
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|376014|1800799024|56012099006|11063799006|261009223027099003|6133799003|18002099003|22082099003|18092099006|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yvdMm/xreVgJINogkisjAK6v7/WBDf5FjIYrjJeHadPA5z8pWqqqdb/xsqdi79FkiBa67m9c6A7flQvR116BWK3TT0RlrSIstXyRPL2FYMgFm5hAcIGaLLhp+7PkbgRNiRNG7rGqSiKMHISmvBzX9nzSntuL5aqboJ4FKsM7TqDwKOduVRWgAC9ajrIFBahtEvDah0R8ui/qE4UAB4r0ijd9QrxKzVAsKD69JsgxhLJzTbFKfFZzMyfhQj6m5ue1sMFGCWMGPZxanBam9IOnPHk2hhjXbOF8i/HXAbQaIJZ0RJ7DelT3LNVDzwPnwBChj4HQdIqjVlU1ZC0A8c8Ge9ErlT88JEmp1rWZrX437NGvF6kKPEQoLuI1qzKIdk0hDypCIQdEtnUgd0TPkFaKuV9LaLqdibtTtJwguFbE59I5xf/dYqb58TU8cFg0cLcc/rMENVjjbM/PdmwQ19FPOBR2zqe5ge9l/511a8oc1EmRkynPD3GIPZ0ddge2XRbUE3UmLR+DG0GkfrB9QzXa44EX93oQCZiC+veaOurJBKGOWZrfzwtKdGl0Djf4SjBT77FpldFy2dDsiEDB8nMSDi15twdap+R42jdP6zhZHnu4rCpwf8yi5KJm6BqgTZkibTUv1B6duY6m+dEpKdXi4hjJ7+f8WNvU9o46mIAXwMAxWJdoPxvN1tOfMohK82eBNIB+0rjf4DcC685tvDpAEg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(18092099006)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6/2+kgpjR2/URcnmeV6TcsAysDfeb3JolQMt6TNgq04I0pQjMI8vW0oRgyaa0RjsOQHNehfV0hxCUjlZESxyvV5Z5c8Lp7YWc9Ke1hl7ctGZ2ygne9SFZH89yN12sDO92oH0AjmaHXiDuaZIXvKrkpMPMR31HtgL8gWHPbVru9me/74bfn2eSo8NFObtyOzLAzAoqvoAByZdD7kO1E68eJkeGRIhGq7wmBjZQ6FB3AaNRRSvIXT/5ydfSXUzWSKSeVe1YEdP0FLSpYCq6wO1rwPUAsWiZ16RPz2AroKypwCNFzmx4pHToAHZ6idbhrblXT0FNey504zXheCOw+OvYBQ2Mcwu8wHAIff5K1XuP7aa7qTWJh4udVyKgRNheuMVWjRgRWU+psUX7Ok/k3nfcR7RVAuhAYwU8ks7QhkruC+6SQyxkuAGUsrxEYMLzozc
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:52.6161
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a31153a-2e55-42a0-e057-08df5ab65895
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9450

If an MTU3 channel is used in a specific phase counting mode, when
disabling it and enabling it again, the user set mode is lost because
the timer mode register (TMDR1) is initialized to the default value.

Save the timer mode and the TCR2.PCB value after setting them and
restore them on enable. Use the cached timer mode to determine the
function in rz_mtu3_count_function_read_helper().

Avoid writing the TMDR1 and TCR2 registers when the count is disabled
to prevent writing registers without actually owning the channel, as the
ch->is_busy check inside rz_mtu3_lock_if_count_is_enabled() can race
with PWM operations.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() calls.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das
 * cache the TCR2.PCB value together with the timer mode
 * adapt to the new "avoid writing TCR and TMDR1 while counting" patch
 * remove unused RZ_MTU3_TMDR1_PH_CNT_MODE_MASK macro
 * fix ch->is_busy message wording

V5:
 * no changes

V4:
 * no changes

V3:
 * no changes

V2:
 * add struct rz_mtu3_cnt::timer_mode documentation

 drivers/counter/rz-mtu3-cnt.c | 52 ++++++++++++++++-------------------
 1 file changed, 23 insertions(+), 29 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 592dc94da735..612a4dc41042 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -34,7 +34,6 @@
 #define RZ_MTU3_TMDR1_PH_CNT_MODE_3	(6) /* Phase counting mode 3 */
 #define RZ_MTU3_TMDR1_PH_CNT_MODE_4	(7) /* Phase counting mode 4 */
 #define RZ_MTU3_TMDR1_PH_CNT_MODE_5	(9) /* Phase counting mode 5 */
-#define RZ_MTU3_TMDR1_PH_CNT_MODE_MASK	(0xf)
 
 /*
  * LWA: MTU1/MTU2 Combination Longword Access Control
@@ -79,12 +78,16 @@
  * @count_is_enabled: Enabled state of Counter value channel
  * @ceiling: Cache for ceiling values
  * @count: Cache for count values
+ * @timer_mode: Cache for timer mode values
+ * @pcb: Cache for TCR2.PCB values
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
 	struct rz_mtu3_channel *ch;
 	u32 ceiling[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	u32 count[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	u8 timer_mode[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
+	u8 pcb[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 };
 
@@ -264,17 +267,11 @@ static void rz_mtu3_set_pcb(struct rz_mtu3_channel *const ch, u8 pcb)
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR2, tcr2);
 }
 
-static int rz_mtu3_count_function_read_helper(struct rz_mtu3_channel *const ch,
-					      struct counter_device *const counter,
+static int rz_mtu3_count_function_read_helper(struct rz_mtu3_cnt *const priv,
+					      int id,
 					      enum counter_function *function)
 {
-	u8 timer_mode;
-
-	pm_runtime_get_sync(counter->parent);
-	timer_mode = rz_mtu3_8bit_ch_read(ch, RZ_MTU3_TMDR1);
-	pm_runtime_put(counter->parent);
-
-	switch (timer_mode & RZ_MTU3_TMDR1_PH_CNT_MODE_MASK) {
+	switch (priv->timer_mode[id]) {
 	case RZ_MTU3_TMDR1_PH_CNT_MODE_1:
 		*function = COUNTER_FUNCTION_QUADRATURE_X4;
 		return 0;
@@ -306,7 +303,7 @@ static int rz_mtu3_count_function_read(struct counter_device *counter,
 	if (ret)
 		return ret;
 
-	ret = rz_mtu3_count_function_read_helper(ch, counter, function);
+	ret = rz_mtu3_count_function_read_helper(priv, count->id, function);
 	mutex_unlock(&priv->lock);
 
 	return ret;
@@ -347,18 +344,14 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(counter->parent);
-
-	if (priv->count_is_enabled[count->id])
+	if (priv->count_is_enabled[count->id]) {
 		rz_mtu3_count_stop(counter, count->id);
-
-	rz_mtu3_set_pcb(ch, pcb);
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
-
-	if (priv->count_is_enabled[count->id])
+		rz_mtu3_set_pcb(ch, pcb);
+		rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
 		rz_mtu3_count_start(counter, count->id);
-
-	pm_runtime_put(counter->parent);
+	}
+	priv->pcb[count->id] = pcb;
+	priv->timer_mode[count->id] = timer_mode;
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -450,9 +443,9 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	/* Phase counting mode 1 is used as default in initialization. */
-	rz_mtu3_set_pcb(ch1, RZ_MTU3_TCR2_PCB_FALLING);
-	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
+	rz_mtu3_set_pcb(ch1, priv->pcb[RZ_MTU3_32_BIT_CH]);
+	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
+			      priv->timer_mode[RZ_MTU3_32_BIT_CH]);
 
 	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
 			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
@@ -470,10 +463,8 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
-	/* Phase counting mode 1 is used as default in initialization. */
-	rz_mtu3_set_pcb(ch, RZ_MTU3_TCR2_PCB_FALLING);
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
-
+	rz_mtu3_set_pcb(ch, priv->pcb[id]);
+	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
 	rz_mtu3_set_count(ch, id, priv->count[id]);
 
@@ -702,7 +693,7 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	if (ret)
 		return ret;
 
-	ret = rz_mtu3_count_function_read_helper(ch, counter, &function);
+	ret = rz_mtu3_count_function_read_helper(priv, count->id, &function);
 	if (ret) {
 		mutex_unlock(&priv->lock);
 		return ret;
@@ -896,6 +887,7 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
 	struct rz_mtu3_cnt *priv;
+	unsigned int i;
 	int ret;
 
 	counter = devm_counter_alloc(dev, sizeof(*priv));
@@ -911,6 +903,8 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	priv->ceiling[RZ_MTU3_16_BIT_MTU2_CH] = U16_MAX;
 	priv->ceiling[RZ_MTU3_32_BIT_CH] = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
+	for (i = 0; i < RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS; i++)
+		priv->timer_mode[i] = RZ_MTU3_TMDR1_PH_CNT_MODE_1;
 
 	mutex_init(&priv->lock);
 
-- 
2.56.1
