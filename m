Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817681;
	b=sURC5LlntxzgjgZwmIPqkRZEu5EZNmtftViNGDp8aiYqL3CjaYsomSDtzxOW9/nkC5rN
	 i2xy07CaZ3oLlVqss71OIAVqFX7naa6iLan2fb3hdUpja90H1mQ05aAay5I1kJlnCNEFN
	 iLPQ4WBiw7e9fvYb0OBucw32Z6pxev+P12pXlwWOvvUpzW0Aj5+5XlW5Lbj56mryDQEoN
	 lixuRlKLTQdlzgooAg6GIqyzI1PVxdIOYTb7cLf7znJR3fDIlE/ae7wagz5rmvtDIX5HS
	 7gmf+b10VjCkVlpLHu4wtrb8OGsM+Mpy8OFrS515MxbgY2JGt+kZfCRFYjG/BCQlkfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817681;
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
	bh=8lCtjb2B3F74pWTOiYxsIGLUZ0VV2vCDUIVShWa4Vok=;
	b=j0n1HeI5euK+uxvo4GJeSBRv0qYPf0z+5KJm64Wvs8A6g6thv8XihgKIxE/isk0tHx+X
	 ORvWChH2YM10fanpnCyWP7Nnz63frOviJtIMFohv64f/QJkd0hg82v+xK0Fsg8S4gVWII
	 IsfRBZkeoYazhFpe1xfAh4zBOgEzXKe7kBKL2n1VpoULUuAIuh8+lbEIpOfLBD+eN428R
	 kipzi1+ynA6EzYM5mim4l+RPOIluhnI2DpRHE4JhDCtRxnz8QqE03unI/zHJ27u3IX7CP
	 9ChwfoPfMwIhZadDGWK5LK+yMVr8+Bf2PuWoEhLvy+dxQuvIVywXKPfRVe8yyvYCplA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=bU4z76h+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.32
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010032.outbound.protection.outlook.com [52.101.229.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F61606A336;
	Wed,  9 Dec 2026 12:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F61606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=bU4z76h+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mV/f3HBBIuAZWBNGae2u5GBsTKJhJGp6ax1UeY6s9kFAv2JEHcN09x7CzPidVSuIACQSOK0mQDfA/nlqaS9S9SZ17eWhMmsymBszgn/1si8icHa2CN/dKdBg2RnT0kez4+T+JYIRYS3Ga8e0g8r30BQgUWLcHImM6iQFI3yW1E38jvJfjyEgV/W0RmmwY67tbLxLbaPDAYK0bfcVdXinBuBVwjRBpikfF0Lm9LbTkTHtfX2o1l4CH2aYO1kqQ6EefRp5UfmMCCLcKlGTcAjofKQ3XNxUl6lXLZFlY2L1anOh5pMmameoYfDCV3Pwy4MpZ57xP1TO/N8pAVuVP3iNQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8lCtjb2B3F74pWTOiYxsIGLUZ0VV2vCDUIVShWa4Vok=;
 b=g9NzgU5yvMsYobz9iPUPrPNHeh7N1/tl3j/12HJysUF9nA0zzEv7xyMjnlD6FUeUYiyrJv5PDylUHdwi9s+mK6SuWDVbxMtMbCl/9x+Xn5Fw/Zovx3nPg4ZgWsqTW1h60SxDjuYowYLyY79UlS9TAxMaoxjvW3nIsl595maNRd4rgbCoxg2T0VnQ4A3zMu1Fd9WQPFAvddsnYXVGFcE1DWpboGg6X3lroGJXPhD1fTE+vw+HYLo+FNCe46RKKitRlko4bdqE64Byh6Baer9g0mCqCpm51qgtRCLH9v+HZVXNM9QBA/85KUEVkkc4Y83m/qce6AAFZPOmY0PSgGMeWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8lCtjb2B3F74pWTOiYxsIGLUZ0VV2vCDUIVShWa4Vok=;
 b=bU4z76h+5Vu4GyWvpHYVPA1M7dgsSeNrzt3+uuObeb5Yip0CFXnwZz4R+22q8jtiYDLlLMkPHurV56DbQ4lpCrG+hRnJZPfanZC38nuZZ8zwmAaJMjnAMSO1C7RwCwZj1Nksj5mQzzApkWNlEJAgEZVBuCsbsov2I1nZltljtq8=
Received: from TYWPR01CA0017.jpnprd01.prod.outlook.com (2603:1096:400:a9::22)
 by OS3PR01MB10106.jpnprd01.prod.outlook.com (2603:1096:604:1e3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:01:12 +0000
Received: from TYO1EPF0000501F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:a9:cafe::67) by TYWPR01CA0017.outlook.office365.com
 (2603:1096:400:a9::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:01:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF0000501F.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:12 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 8EE7E30000AF;
	Wed,  9 Dec 2026 21:01:10 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 08/16] counter: rz-mtu3-cnt: cache ceiling values
Date: Wed,  9 Dec 2026 13:59:31 +0200
Message-ID: <20261209115939.3587933-9-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF0000501F:EE_|OS3PR01MB10106:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: d12d655d-22ab-45ac-a2bf-08df55ec1ec4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|6133799003|261009223027099003|261021121427099003|261021123027099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	fP4kZ9gBVwuvU5+ytpPuZgPsB6lOQ3vXDI/66QQj0NK94AaxSGWHMBh2aaGIi8FFghTrbvfox5tEzh6oVI/yjWwyjCpt2v9AO+uCGHZWyvXtjJtFIag0rXMhh++VtSg6ttg9svgnL7wnT2qvHgFHyDHAuVuluI06U8q7rauCuvnVh8pgLNHzFxo5iTqhoITv1dWyqI8UnKH3LLlMn+qltlK1a6HofoCObEkXtMEiptEdFmDXHoa9w9s1hGTI58OnX1eY43pEvCF5r9aktXwjMD/GeAReWUzoQCR3D6DyHnoppV9xZ41SM3vb/cIzr9iP+ELBmhoCrTGskz/PEH+XhBzg5cDI8aAalCdn2NxYu7EbSQz3xx1fvSVLz0QXGR1lrU9hdU5+qUobzuMZeLb6tKwDCpAU9vppcrVOgmUsqbkq7uhgL2sYQgu+KEPHurLmDsonrVWwa+7DFQbyNF+nhzRWtbAsfnm2URb1I3aSVYXjZSi5aaJFxprCTj+5hMRyLVk0VYy5PJsmb2o3lydcEgDIX9FjGbNcuzn9gdAc6o8gMPDa1ZLpGC0LcTfTB3gQthdkR0V+C3+uFZjJJVCyTf0OVhrPZt3vlk6QSTqqhAz04k7rvQph1b4pBZ4xJ5TYH+0JprwLGazEOI+znFWvpsHzy7YxHk46Q7mtKPLxNre8EBAHchGuD3BjIO5JD/6BCBQx5Jphk+Nc47VzF/Ck+Q==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aMRS4DoyoSYx+6AMeDfgsYLQ0ayEJ/QexXI410jBfb4VeD9VwJgzOfWQujR8hTsBK8q3ZSBFCa4Zc2rdn8QdL9bbxOlWXUi/99mWrkN1eRmnPZMVsZJkZhPZgES8y/vcjduGJDPQXzE5ys+GViHXrIdE+cj7dR7FkFHQmkjKiEFiE/9pM6bNG7HFAqWYEiNMY+62VFrc9CA7YhT1PI7mgBjGY6jbJVbZittZbW/dF9OTATA+rv1a4rzjYDejLoctWMNt2fsnSpQ2tCmoNGyqS+iPYHt5v0bNur5tM+7GgLElcTfWxnACA2s3uqDvOrnST0SuhfIPuFSWqtWCiq/Yg3TzTJCt5R4Og1M8EMj0OCfNJtemMthqu8V1Eg1aj9YRBnOMIvHn1S13wv8coqNUwtkboqVi7/eZzghFDaB7oioBQSOUu0kJlhrYjS+xPF7n
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:12.6228
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d12d655d-22ab-45ac-a2bf-08df55ec1ec4
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF0000501F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB10106

If an MTU3 channel is used in phase counting mode, and then in PWM mode,
when returning to counting mode the ceiling value is lost because PWM
mode clobbers the TGRA registers used to store the ceiling values.

Restore the ceiling value in the count initialization functions for both
16-bit and 32-bit channels.

To avoid writing the ceiling register when the count is disabled, and to
prepare for the removal of the rz_mtu3_lock_if_counter_is_valid()
function which is susceptible to TOCTOU races because of the ch->is_busy
check, only write ceiling if the count is enabled.

Since runtime PM is ensured to be resumed if the count is enabled, drop
the pm_runtime_get_sync() and pm_runtime_put() when writing the ceiling.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V5:
 * no changes

V4:
 * no changes

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index ab327ef41dd0..2af39f9295b7 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -146,6 +146,17 @@ static int rz_mtu3_lock_if_count_is_enabled(struct rz_mtu3_channel *const ch,
 	return 0;
 }
 
+static void rz_mtu3_set_ceiling(struct rz_mtu3_channel *const ch, int id,
+				u64 ceiling)
+{
+	if (id == RZ_MTU3_32_BIT_CH)
+		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TGRALW, ceiling);
+	else
+		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
+
+	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
+}
+
 static int rz_mtu3_count_read(struct counter_device *counter,
 			      struct counter_count *count, u64 *val)
 {
@@ -352,15 +363,9 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(counter->parent);
-	if (count->id == RZ_MTU3_32_BIT_CH)
-		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TGRALW, ceiling);
-	else
-		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
-
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
+	if (priv->count_is_enabled[count->id])
+		rz_mtu3_set_ceiling(ch, count->id, ceiling);
 	priv->ceiling[count->id] = ceiling;
-	pm_runtime_put(counter->parent);
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -370,11 +375,14 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 {
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
+	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	/* Phase counting mode 1 is used as default in initialization. */
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
 
-	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
+	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
+			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
+
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TIOR, RZ_MTU3_TIOR_IC_BOTH);
 
 	rz_mtu3_enable(ch1);
@@ -384,11 +392,13 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
+	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	/* Phase counting mode 1 is used as default in initialization. */
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
 
-	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
+	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
+
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TIOR, RZ_MTU3_TIOR_NO_OUTPUT);
 	rz_mtu3_enable(ch);
 }
-- 
2.56.1
