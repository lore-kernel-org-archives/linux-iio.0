Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344346;
	b=OlyCMU8b3367Qsmlm+JvY1MOQfWogPZCfxQEmBG4vi0MUpkYtxeAfuV18DC2oHDAHINW
	 rG+MjzMrX2pgDOa1dVeq0gmBSX2idQiuXINOkTe2MxEHclFuWbhthAF/3WsDZaq3gF7Sc
	 ezHar1l7myPPL9dbFdarTfIJNkAD7NUyXMmcFY2QyHQ1J6W4FEt5jkZr13QqzydDkH2s6
	 H0rF/o7aCXHP3bBDwwYnp2xFHbVzbc63Y0J02Mf3EHYP4vQQAhcmsOSLYEXcr9RKoi1Nj
	 xT1gQKFf3xilkrH9AmHuJfdZaStYLMMwwTMf33S5l99T1Uei5fz/3vIKsqJ78bdkS7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344346;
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
	bh=ErS3SZzsx4Nx3ZfmlZfilMqT+WMrgUQaNSzDtoLYdUc=;
	b=B1kjjGMfkiTzq6ur6rYRXeu8iFcY3z5sh8z+wglPkgkx4PsHIHgYUBzMfwcnLXcNKNSc
	 a1CE9mDiF5AN7jP06J1roj0NGYegHJfOxPAv0/IquqPIB8mMGb2ocRV1/N9kEQUO1EoyK
	 oPMKgtVR3qcbkxDbGWZP9o9laM2aNsW0QXo503nbWCwN0BD7jZYzielWk0oMmhHpT7h8i
	 s8ptgZ7g1GbeQghg1/MGRWEbafOymk9h0/2/yBUdN530xuyRlJELxCtbDzSJGLjTFXBCQ
	 KMZD0p3cYg6aHrsCZOwOnXXqXUlPq3VJtZQASkgzS+jbjeVzJPYtZYXRy3o/+qcfHTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=f92JOX04;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.15
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010015.outbound.protection.outlook.com [52.101.228.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00C1606A332;
	Tue, 15 Dec 2026 14:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00C1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=f92JOX04
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZCz47z/mgACRcWjFoG+inFIU4tEI7hV2Hv/ilFjgyyRVhkMf3vPQPuQKgnTBHOYHgAi98EXeYWfI4lXzJt4a9JYhchXW0zlKV/AenCQCNpsj/A6fMG2hgWzYxVi+RrjlQmwDPlpgTFw3/8OZe4YH1C//yX8w6yC3m90i9mpgiY3bBjVp7UQ52CMRPFfhmxJwtFbcGtkYuBdIUG6P0mQPjC5yXaVrar7DXrpdpUtt5cG4vYzF+lnmhYvQUyhZ7bZ7ngSxmmM5JPx1qAFvFOdXq/RUp9rZ56+tPu8EujwEWv5PFoD1QpzSmVtl1sRFxJrQwIVkCMmj8xrOTl/wVUxXiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ErS3SZzsx4Nx3ZfmlZfilMqT+WMrgUQaNSzDtoLYdUc=;
 b=zKhHdfsO4LdP3OqK552bCvTl56vxSGtV+GuR/yDfSsneWYZrJ0zopUyrAO4LN8pTGlZOZL3QjREMrQ43ahmvi0Uk0H0+s+koEmnl3ffDl7Il+6BR3FWk5pNQiWNll7xYeJPs53pzpx5eyj+SY8Q5TOQ7SoDS85J8hekwsclDoSqx1RnpswaeXeKL+mVwyvAqEIjR6UE1wYmMWFT5d1DwM5wDTRoGSftqaTJ+da9vS7C1inysllyUwQgq1QQPUJK6I0rzDal3u7yaa5lKBX/vb8JaQx/EFDh26Oeigt1Ov9w76e/MiWQJadpe7/NMYPB1kTCjoJT79TZgvkV92bvtiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ErS3SZzsx4Nx3ZfmlZfilMqT+WMrgUQaNSzDtoLYdUc=;
 b=f92JOX04o8cypWgojunX048O7ZPTyE5eAXHLY+qppDV6nL74XrCVVcEoGwEa/LqtOExjNOKnZ4MWoAEOFVyjcQQcgj/HiyR6SG2y1COM4gbKPCiYGgDgW36VmSdg7WWa7uPdh1QUgIiziy2MX8k4uWUD5FFZ7MtUHvXWfeEitCk=
Received: from OS7PR01CA0160.jpnprd01.prod.outlook.com (2603:1096:604:24d::10)
 by OS3PR01MB9913.jpnprd01.prod.outlook.com (2603:1096:604:1ef::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 14:19:01 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:24d:cafe::4b) by OS7PR01CA0160.outlook.office365.com
 (2603:1096:604:24d::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:19:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:19:01 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 2374230002B7;
	Tue, 15 Dec 2026 23:18:58 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 16/19] counter: rz-mtu3-cnt: keep LWA in sync with usage
Date: Tue, 15 Dec 2026 16:16:52 +0200
Message-ID: <20261215141655.768327-17-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|OS3PR01MB9913:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 4b681416-c511-427b-4465-08df5ab65dae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	mHdDgcYPtbR1owy4aA+eptRmX6xjUrWlF7NZo5E3Xc/VKxzbnnF80skQZnwbu9F/QY6jDUC9n3Wae/lcWz6aFCOB2h7VUOxtdn0QP+ClN5HgO6c9cg3veOEdjgD5zdMN4T+3dcng7WPUeGQjT3KYTu18kSUcr9AqIBoOr2g0ZRpYMbWOdvfMASF8WLe/TQAj90L1ObKl71BosSXSl8/Z7xTNTiQM2bvCCi4yR3T2GO614bsOk623GKKihKQ1kdxlsYtfVeU+SNR1d9AII09+jOY1axehpCgCOgxL8vkxVrFAiSJ+tv7VBImmutTwleg6yDLJBJ+kDEw5d8WQpuqLkD4Xwz+HhBYVqF17nuVyKHvPUZVd2LtVsYVaDG/R+/EpeggZBv4ONswYSxV7CFhBgfBYGrq2dr+QfArO0R6c5idS6V3TwnKshayX0q7jhGLAaLc1wF5Pb4q/ys/vc6Y3joOyCJvltmOmqzdVVRGsC+LhcKcH6wNgKD2d+ywgJewIBL2mMKntHxxZOZcrvhVE68AEDFbeGofTGIOkBQs8b4obhwsXVzDeF5PWmNPf2fBnJPekxPOFhNbCvbdg1AI7d3ubfUOWWAqdd8vUJURYEMjaQ9EjIllD5YKQgeRxEEc2pVhHIm45xGQmHMCF6WTxhc+Lj1TKOR06iEmnTRGBaI5z/uVOC1ZntkGLaKtbVPkUB3qMumq21nTvYeUn228NGg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zcWLzfEZ+7HP5a/4tXV7BfGk2gcc9iNnY/0UCOUMsh+EQSTeqFsW6epGt1H0/49TRKdhX6PL8/Jd9RdpLEJL1l6JSgKvfqWqrxkUynCnvvO95O+ZfnV72LC+Aziwb6yZoNVTmXbrNhlNh7f9gUBzso57GJXTwwd/AltEv61wa7hYAllFtuXHzggXauO2xLBlmYmwSfEcgBAb8txAhFV0vIZLv9808Ej4roHV7tW8V0kC5p+OUq2AZwSw9pp3n6KSKdGVbyQbZKlN/PX8UDW7z3DCwRCjr2fG+NcFgC/yAP2rjYIBvZ7GgFr5TaDl5rG9q6c/O+IfHyAeDxlLeJSgGD5B4QXF3f6gyk0bLSbzi7OZV3Losm8BW8L52CbZ2e7atAg5WFBEEzsbc2fh1lKvA4gkpuk7JkzbCVQWb6QWxvI5dnyUVg0EaFMKHVzB8KwE
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:19:01.1521
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b681416-c511-427b-4465-08df5ab65dae
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9913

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
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das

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
index 0eb54e80f94d..421f9ea1e5de 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -82,6 +82,7 @@
  * @pcb: Cache for TCR2.PCB values
  * @mtclkc_mtclkd: Cache for external input phase clock select value
  * @direction: Cache for direction values
+ * @cascade_enable: Cache for cascade_counts_enable value
  */
 struct rz_mtu3_cnt {
 	struct mutex lock;
@@ -93,6 +94,7 @@ struct rz_mtu3_cnt {
 	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool direction[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
 	bool mtclkc_mtclkd;
+	bool cascade_enable;
 };
 
 static const enum counter_function rz_mtu3_count_functions[] = {
@@ -114,44 +116,6 @@ static inline struct rz_mtu3_channel *rz_mtu3_get_ch(struct counter_device *coun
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
@@ -212,17 +176,19 @@ static bool rz_mtu3_get_direction(struct rz_mtu3_channel *const ch)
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
@@ -237,15 +203,11 @@ static int rz_mtu3_count_write(struct counter_device *counter,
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
@@ -408,14 +370,9 @@ static int rz_mtu3_count_ceiling_read(struct counter_device *counter,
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
@@ -427,11 +384,8 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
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
@@ -467,6 +421,7 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+	rz_mtu3_set_lwa(ch1, true);
 
 	rz_mtu3_set_pcb(ch1, priv->pcb[RZ_MTU3_32_BIT_CH]);
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1,
@@ -490,6 +445,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 
 	if (id == RZ_MTU3_16_BIT_MTU2_CH)
 		rz_mtu3_set_phcksel(priv->ch, priv->mtclkc_mtclkd);
+	rz_mtu3_set_lwa(ch, false);
 	rz_mtu3_set_pcb(ch, priv->pcb[id]);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, priv->timer_mode[id]);
 	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
@@ -548,6 +504,7 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	rz_mtu3_count_stop(counter, id);
 
 	if (id == RZ_MTU3_32_BIT_CH) {
+		rz_mtu3_set_lwa(ch1, false);
 		rz_mtu3_release_channel(ch2);
 		rz_mtu3_release_channel(ch1);
 	} else {
@@ -614,17 +571,9 @@ static int rz_mtu3_cascade_counts_enable_get(struct counter_device *counter,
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
@@ -634,16 +583,9 @@ static int rz_mtu3_cascade_counts_enable_set(struct counter_device *counter,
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
