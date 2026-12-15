Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344313;
	b=OyGITs84A4J2iYnb2tZ8yhozITkEYPEQzulFiYFCzKu2LfDxn4GAg2guEdy8GqfpCw5I
	 JZV+rWBVmq5gii7pj+cNoPUrj7OXJwFY/R7cAiSCQrIyUUudRdizSPhrJ4rl7ej+Eq7YJ
	 7t75Qg9qg9D8VQWbTD2F289KQDAjASKdmD1GYPIW3Xl95465u+JjXRFZe973EEZigadO0
	 irMQXsEbpGk5FEnupd9rz0x3ym+tV66mpqTBNLn3+DwkdZv2fmLL4799CoWFvIriGbeVs
	 ak2YoFz1Go77u5XHrbDD29r2d16pOTR/MOZs4FqmdCJMjA77hdVpI0gJiRqSoQ7Qrow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344313;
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
	bh=Rly5vt2MOBt8olMa5LlWKW+MqbkNnAhoGni/8Z9EHYk=;
	b=qiDsnCvbGcJt39STdO6JdAzSprYQheCQC1X0PyrDzrZL+guaIM+An71u2BGt420JNiJ/
	 d31QU6ps3stSyJOTT6qFLsb0Kbk13+yVVomcZknRAY98xDd9z/M+A6SWp5JTuNXeaXhLf
	 oSfYRVG9NP199ks4457aUo++s/YZ1PRT0Ko5UNQWuvd2zd2BViVHvM3nEMLrANXE6NtKE
	 bpFRbpuGakRSzSCxlkcxbdhNeh/tTeUVax1GY6pJGUy1ZfWvgrKDfNq1ouBQgLWEJKZKS
	 yxQAE5a8hYvVQ/lSidy/forD332EqXt0Un+db0uyfefsF3BLktimID/Ca1o1X3ZIjBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=p+I2L+FY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.8
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010008.outbound.protection.outlook.com [52.101.228.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F645606A33F;
	Tue, 15 Dec 2026 14:18:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F645606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=p+I2L+FY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AzgT/cB9KRbf0Zlm2Cp5OpyDnCI88bf35sf/q1DSV8XXqRfpCNiXF63rcDypYSZxR9t0FbqUxO8t7xSKjqV3Yn3GY/pD3ezJot76H/7Q84NgmpovZ3pD5BM+rZ5TzFqVwyAQd84Kw30GXdAK/1qMJmXBpffD9ESPmCUmDrFqvuHnV4CjQJjmnhbKqbpFSm7IjZtqSfZqweySessfdebO8+CbbrxiRm86p+5Dkr+d/lCEXBEHGUZKz89yhrBeghEXWIZybDFOA9th+WLzH57rG1+OWcD7Nk0AQpIq7Cq06efvPu5Z6L+DXwHx+h3fY1iPqiAjKbHuIHhAsQrDDwq0Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rly5vt2MOBt8olMa5LlWKW+MqbkNnAhoGni/8Z9EHYk=;
 b=S1sCU8IeVo6cKMG8b3DpD4OwLfcRTv0akTvcPNvobBEEhavVVdioo9aiZw2IjTNbRQCrkytrz6Aina2Dduoynzg5FHCzBI2lBvjWNoxfDsWXyuoIp922w6HrSXGl939EmJ7c8M6aI9OZ48gSlAUmw9eeYxkz3++c8IRblPQv9x9r2bInLd6/RcFOIvrlpE6GVyO6eyznUUanZTGrcVAMoHoNmrnmK905Hi3z+uejtwYt7KkDtgROB/wBq2A97ICZpzykbj1T90iuw0sFmttG5nX6i2PLI/503jtvJR0dB/WW0MEqjs7Wl3CAoKH9Q9WJDgBqdAvvT99lDaPqfogB+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rly5vt2MOBt8olMa5LlWKW+MqbkNnAhoGni/8Z9EHYk=;
 b=p+I2L+FYLdaZ2OyqdkVCqmHOfLybrP15Klwg6xsJcyuQ0cdqYJ9Y3hpFrngbfsEwN5O5q7jWO3i4eej8uVHDMM/A+nNFeIQ3a7nf1Xn8GZgE8vPJoYWDF0m55JLI84IyQ3fz/3eM8CksXAfySctX1pVx7SJxSlhAyB/wCRnW8Og=
Received: from TYCP286CA0352.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:7c::19)
 by TY3PR01MB10535.jpnprd01.prod.outlook.com (2603:1096:400:317::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 14:18:28 +0000
Received: from TYO1EPF00005024.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c:cafe::20) by TYCP286CA0352.outlook.office365.com
 (2603:1096:405:7c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005024.mail.protection.outlook.com (10.167.240.21) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:28 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 4E3D13000283;
	Tue, 15 Dec 2026 23:18:26 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>,
	stable@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 05/19] counter: rz-mtu3-cnt: avoid writing TCR and TMDR1 while counting
Date: Tue, 15 Dec 2026 16:16:41 +0200
Message-ID: <20261215141655.768327-6-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005024:EE_|TY3PR01MB10535:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 15f19bab-f840-4869-50a5-08df5ab64a65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	u4eilL68QO2QJO406hzQpaUroMJh6Ul8lSD/EwlwOMD180NapDgzFkS+yoGau7BlxNDfK0O577iSKbBR2PkvNUnAQ5FtrnmLI1+CAWFNvgmaG7+d0RALPWB3yfZ5lykVeQ8j53JbXZnX17z5ZTLysTVQXaABAVCqBF0ghdkIGWqkS8nxxwf24ox/giJJQilKucY67dx2jS1fSZhQixDRk61FI+/FxwYqVotKcSZ9M0h3esAM+9Mfef2efWPUFyVoJ65TZCv+ZBHR4zE42hGN9uStmLDVVCVa5rC62GwrET89XWKzwMCKT4tbW62mhCTxqqKbnAYbTCk4Jy6Trq9UJfXuh2nczfxBYMZk9n77nRMTLr4UEDaAHdFr3LN0cgDZbURKgvAnQuamPs4lwihItj+b6ijiP5QmzeuxPXeNpm+FhVUdTxCuM1UrUpeMe8RQg0HAnsGRhR4jYbDjW0WhZv0HltKUd7Cvnd1recsqeymyK5p6bp0tshdUGLEbcngFVFtRl/m6OEH8b8ku0fRxGpzcAK87D3+5iUHPnS1sHhwx8NHo8Lg2V15FVUuRKPeQGoIt3ULwVsmhhq8p9EnoNePN9gVD6yVTZAoFOc9oFDeNdA+DYzJnt3y3wCq0v9yy69gxJN4GqpPS10uK2UI4KmIIChcWGnuKhpvyMzGSF8FQNRF6C3I6SmGlxe8QiReoPqM4vn2U7it8GWfimxUKqg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	z6Y01eTJlw87miJt7FaKh/PA8GLlNUpL7mTRGAO0ujYpme1z696cAy1KhNTvlCzf58510L4M0QXEf99vMat1rryibC8OvYC9PIOX4y8hmnlLikIAQLGCvIBa3e1HZMn9vdxtcg/8MEgnRHLOhvrADDaUznd5GIOL7yEyvpJLFRHXNoNzuEqJuzDQTDY78L0ZmRdPH32MuGgdXYyIxllM3eC1l7UfJQRePc2tyIhpyFT1xpnJQx/AAqAHO+ap+VUjwwPSIcTavQ7Jnhol9bFOvv25rGB+dltZuhYdGTCd9egQNrV4iIEZBF1Z/8QCbtbUQf8IOedqkhXnNpxTzE5crJzcJXY1BbGK1/oSDWk9NDnK9FUfpJrXZoKfmNTxNtT+LKB0VGUqAbWL9y5bFnWY1SV4UpTUR7RmYbjP7qF/sVGQSFRIBaVdFlyQcQVtB6YT
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:28.8091
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 15f19bab-f840-4869-50a5-08df5ab64a65
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005024.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB10535

From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

TCR and TMDR1 should only be written while TCNT is stopped. The driver
writes TMDR1 when the function of an enabled count is changed. It also
writes TCR when the ceiling of an enabled count is changed, although
count setup already set the same value.

Stop the count while writing TMDR1. Move starting and stopping a count
into helpers, and use them in count setup and termination. Drop the
redundant TCR write.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V6:
 * new patch

 drivers/counter/rz-mtu3-cnt.c | 49 ++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 9 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 22d8c5d71a5a..6e0d64692312 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -198,6 +198,34 @@ static int rz_mtu3_count_write(struct counter_device *counter,
 	return 0;
 }
 
+static void rz_mtu3_count_stop(struct counter_device *counter, int id)
+{
+	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
+	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
+	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
+
+	if (id == RZ_MTU3_32_BIT_CH) {
+		rz_mtu3_disable(ch2);
+		rz_mtu3_disable(ch1);
+	} else {
+		rz_mtu3_disable(ch);
+	}
+}
+
+static void rz_mtu3_count_start(struct counter_device *counter, int id)
+{
+	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
+	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
+	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
+
+	if (id == RZ_MTU3_32_BIT_CH) {
+		rz_mtu3_enable(ch1);
+		rz_mtu3_enable(ch2);
+	} else {
+		rz_mtu3_enable(ch);
+	}
+}
+
 static int rz_mtu3_count_function_read_helper(struct rz_mtu3_channel *const ch,
 					      struct counter_device *const counter,
 					      enum counter_function *function)
@@ -280,7 +308,15 @@ static int rz_mtu3_count_function_write(struct counter_device *counter,
 	}
 
 	pm_runtime_get_sync(counter->parent);
+
+	if (priv->count_is_enabled[count->id])
+		rz_mtu3_count_stop(counter, count->id);
+
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, timer_mode);
+
+	if (priv->count_is_enabled[count->id])
+		rz_mtu3_count_start(counter, count->id);
+
 	pm_runtime_put(counter->parent);
 	mutex_unlock(&priv->lock);
 
@@ -382,8 +418,6 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TGRALW, ceiling);
 	else
 		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
-
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
 	pm_runtime_put(counter->parent);
 	mutex_unlock(&priv->lock);
 
@@ -393,7 +427,6 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 {
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
-	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 
 	/* Phase counting mode 1 is used as default in initialization. */
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
@@ -401,8 +434,7 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TIOR, RZ_MTU3_TIOR_IC_BOTH);
 
-	rz_mtu3_enable(ch1);
-	rz_mtu3_enable(ch2);
+	rz_mtu3_count_start(counter, RZ_MTU3_32_BIT_CH);
 }
 
 static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
@@ -414,7 +446,7 @@ static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TIOR, RZ_MTU3_TIOR_NO_OUTPUT);
-	rz_mtu3_enable(ch);
+	rz_mtu3_count_start(counter, id);
 }
 
 static int rz_mtu3_initialize_counter(struct counter_device *counter, int id)
@@ -458,13 +490,12 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 
+	rz_mtu3_count_stop(counter, id);
+
 	if (id == RZ_MTU3_32_BIT_CH) {
-		rz_mtu3_disable(ch2);
-		rz_mtu3_disable(ch1);
 		rz_mtu3_release_channel(ch2);
 		rz_mtu3_release_channel(ch1);
 	} else {
-		rz_mtu3_disable(ch);
 		rz_mtu3_release_channel(ch);
 	}
 }
-- 
2.56.1
