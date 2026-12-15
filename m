Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344294;
	b=oD5+25reUpvOCDdIAG/omgcNU1iyGZ8CVk2jq3VeZQ7ud9FE99UjRvumag9FbemOVXC8
	 4wpn+v4BqiWs6/EaDonGFBvtcnCI/OZHtNmexOQbGG/EQJgsqP2gnC207IUDm77W4wYJw
	 swWdw9SqmfK2KWpveSf4fUm2beVMR7n+5dIa2Kd95AapABGHith4qM4HdcCxf2DN4OuKg
	 etFx9Dr7Z26WWu8HxXqphPTjQYQWWpBnz+hW3/95G/ed4seHC0EobYQMFN7Q9WO9D1+gT
	 DH9pbYgfs5S+y7kt8LAbMKlc35tdImpvPapg6wNw9Mxkpa4YmGjcZYqkI9LYm2jZZ2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344294;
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
	bh=/6g7rxv6ECe1/g1g9YJOaaBrFgmetcLAwfS1OGfR5NY=;
	b=PheoWZt1axEUoxo5ffESGCKHIUUG9j9Kqp+2yT807sa3qtz1lMNx6stCHB1/oJwlJpXp
	 mjy0crBLXrlBl0Rku/tekiT+r7oENSLdqD9wd6v8G1vZMoxKI0f2XtxLuUm7yPrn46qvV
	 flipLght/6xsW5omxguIaV25vNZe0RgwDLC8vcgkEbbIRADCK7LOC9STyaTdMAycpBvyR
	 SUEoywvPpeQ/Adn5+1ak1HgMLaSGqMsUbA050F1NJV9H4JWhUVfQWsUl3RrRFIa0ri4Iq
	 McnV9mcDfJSrCX6E+b+gYNFMXT/8tM3aKIZTK6PH2C4pMOJpYyevfdEl8Z7mNafkjHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b="DI4KP/3j";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.39
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011039.outbound.protection.outlook.com [52.101.125.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8BF606A33C;
	Tue, 15 Dec 2026 14:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8BF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=DI4KP/3j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pS1fgp80jvLeg9EPXruWRwCLiGC+vF2rlgFg26LnS8vFTPun0u1VWlx2PQXhJuB7ICmbENnMxsa1oS1dmQinmQNe0ownVB2ZyAM4s1Y6oEnJqqxZ9k988mBLbdK5zXFCRdfzaO8bmrmMRbZgajhY4F6gwG2OjaOomn9CnqmwsATJiDRIJCbMnVeJq5uHNs9Ln6q6OInvf4hhoOKLjqs8EchknVbSDaP8zfgNJJf532jnZvFdJdu7J7/a6OVg9lWodUXADHY3epp3cqLg1wCbALxGe/8PuwEPP/hAB8AkszhjAfav5RzSuTm1BugWOxu+bwZj58GDDYTFN7uHQjS3Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/6g7rxv6ECe1/g1g9YJOaaBrFgmetcLAwfS1OGfR5NY=;
 b=rPtBu9O47HsxKStW/nP616vNHWALBpRalq0Bv29BZEwzNh2DxLXY2/smWnIJtXmRrJoS7pnEzgZL1iA6DVg46rZLxM14THp1WBLapvzv8s4zQCe0whY0oyPPB41OI/7EWDaDyxXNgnPfPJHGBPN5ZlAMT3O1Vy6F6m57BvCr/R+/6lroXXCK31Ag54fPg8SAIpCU3Z97VrfeJZFNrF/5C50fDwPb+697lNxGAFtL+vI4r07hJ7xkVqbW7B/9R5KUJZeJytjAfF0xq3+FSaC1E9fMrMO9ch+2pW+2tNWB4+IyjYvKyu5VLAD/39rHf+5ah7bE3ems9A1c5P/PJqg2sA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/6g7rxv6ECe1/g1g9YJOaaBrFgmetcLAwfS1OGfR5NY=;
 b=DI4KP/3jdpDFdcBNRR9Cn3otjkBtO0r01eUDWwKN970JLG0HhgUI5Ccv7f0EdbKQhrJ8qVzrRDBp1o6DPA4UQ3+JUXY/gL97BOKNoSW54tcfpSzlNNdKbBe0Nru/+z4bPTpQ/G3jC4K/Lt8hciCCpU1oVPCJg33OMyeEI1trpxQ=
Received: from TY4P286CA0063.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:371::14)
 by OSCPR01MB13677.jpnprd01.prod.outlook.com (2603:1096:604:37e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:18:10 +0000
Received: from TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371:cafe::93) by TY4P286CA0063.outlook.office365.com
 (2603:1096:405:371::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD9.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:10 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 9349030002B7;
	Tue, 15 Dec 2026 23:18:07 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 01/19] counter: rz-mtu3-cnt: read enable value from cache
Date: Tue, 15 Dec 2026 16:16:37 +0200
Message-ID: <20261215141655.768327-2-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD9:EE_|OSCPR01MB13677:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: cf34bf1e-27a1-498b-09ab-08df5ab63f38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|82310400026|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	sWQwyhft+roQoWzZbAiruWCN4ToxQ0Gz49ZJ5D3ygAek3ghohkMt52LPopPB93ORra0U2d+e9N7uxlVHj/e/ArRw1OLZUm2jTzejflt1NoWWJ+iPez2csM95mtcRGjo9QpxyBD8TvFYYzvyqRinxgOD1Fet5KImfZzV3+3sarnVPl/TB19U76Y2QVp9onfHcwQTxMxdkEPpxlNMsIcwmstdy10uR9pQ2RGSzOPL2DNkEI8vm4eaRptDzWmoBOhALBOYyO94c5AEKE4gTFX8xx/QbVJKGRZYhtofSsdRTurTdXi08nSO3Re8PBvzSk1XPRA/6bvITLpkrd5ZIIrUDc7hz4H6tfNFcSgf8bDYsBaqvVgrZhkZIvI3J9Sj3pxjHo+ABi1JkFY3WgdwJLCiOrBJNYP+OPVc3Gm7T8Sepftj95DD4unb4KDhLry90tIDtN3qADNSMeWhiSz+DbGKT9vOidlyWhCP2EbJYpiw9b0NfsLYq4w/2HatMGi60bHsY2LjIHcucHT3rokVBK9aj1EyM7cEAKIxFZ6aqmUGPsMuuPxxCtLbndnR4ughjylCsDCmsDoqIRLTttieR5JlgZfl6hftHMuvKAbS0Y9Rb7RJV+dOrXJmeaAjxzu38+eUHWzi7eyil9FoqVds2e6/1WbSDihewu5HD2oaBqSEL5aYHF9UzDaxqwUasOOyaL4bZ0Z0AUejDl3VCPRN3F+lHUw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	cu8L9Wbj2ng0oWs1mo+6jMTbneA80qcKH5pRmb2aHjve9KbvxGoMNAPPJGxnSo71CufqqHYV+BjdVJc4roP/ycTZTdkDwRnnATMgFO+NjA8pIZm5+fVyiXCzislrAtr/xOmJ26FZIPIk9tfsHbx5i3mwHTdGFe7ZpV8dfieyyM8wqIAQd6oo4uW0TZitosI3wDiGoj0xcMFOalMq92DLAYvhou1bv7xwt0Van4xYuyhKjmqi6MrK/qfJ3/d8/sBYzE5lGd1iCFxS/CD1c7jD+V84VsDmojITSRuNNAtirRVAB+smTDe0MFBDOcIcAHK7n8+1bRVLeMFV/sM9hop+pal+ZvEU00L1d1mqB5eNLn+IMSwbvSxS3WkTkJCuB782lHM2XFamTo5tO6slZ+6JI5PEgG95tfFTHRctCVO3oUGontU5ata9YNo3/PrZ8IHj
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:10.0555
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: cf34bf1e-27a1-498b-09ab-08df5ab63f38
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB13677

Reading the enable value reads TSTRA through rz_mtu3_is_enabled()
without holding a runtime PM reference. If no count and no PWM channel
is enabled, the MTU3 is runtime suspended and the read causes a
synchronous external abort:

  Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
  pc : rz_mtu3_shared_reg_read+0x64/0x80
  lr : rz_mtu3_is_enabled+0x54/0xd0
  Call trace:
   rz_mtu3_shared_reg_read+0x64/0x80 (P)
   rz_mtu3_count_enable_read+0x78/0xe0
   counter_comp_u8_show+0xd4/0x100

Reading the enable value when PWM is in use returns -EINVAL because of
the checks inside rz_mtu3_lock_if_count_is_enabled(). Reading the enable
value should not be an issue even if PWM on that specific MTU channel is
enabled.

There is no need to check whether the underlying MTU3 channel is enabled
when determining whether a count is enabled, as we have a local
count_is_enabled array containing exactly that information, which cannot
be wrong.

Use the information in the local count_is_enabled array and allow
reading it even if PWM is in use.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Cc: stable@vger.kernel.org
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * describe the synchronous external abort and add Fixes and stable tags
 * move to the front of the series

V5:
 * no changes

V4:
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index e7fe8bf45164..a3501ebecaa4 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -472,21 +472,10 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 static int rz_mtu3_count_enable_read(struct counter_device *counter,
 				     struct counter_count *count, u8 *enable)
 {
-	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
-	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
-	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
-
-	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
-	if (ret)
-		return ret;
-
-	if (count->id == RZ_MTU3_32_BIT_CH)
-		*enable = rz_mtu3_is_enabled(ch1) && rz_mtu3_is_enabled(ch2);
-	else
-		*enable = rz_mtu3_is_enabled(ch);
 
+	mutex_lock(&priv->lock);
+	*enable = priv->count_is_enabled[count->id];
 	mutex_unlock(&priv->lock);
 
 	return 0;
-- 
2.56.1
