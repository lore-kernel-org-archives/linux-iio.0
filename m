Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817676;
	b=o5LVA9D7urTr7QMbxp/ZC25Glr9HMGctaJF9EAgzNrDByOADyVU47ptK8t0E7XP9hbvS
	 ODrrQmvN+OtlpFcRcl5xsN4+TzjnReEMa8dqRN3LFKSpMJn4yXGKBw9UWBZ2SPSQ/x0P8
	 MQufILI02x3Chui8I7gz9yU1SsPPbX3P98+B0KIXuWFUjWwWGpVnn2ohtrZb4gm/b5YG2
	 ED9UGKXWl5fzbHkIFzP2GOxhukK6+LQ9TGHu5Fs7QrKEtFmIkM6hBfdVcgr3eKRSqifM/
	 fgWK7MnBHK3bEipE47aqL9S/c67hGhth4A7HUi1y5eODAZkGkuIwd33t8ZOydbSvd/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817676;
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
	bh=Wh+8PHsyWh7syamO/eQ8zVw9/C/YEm0an7W+WCPSHQY=;
	b=X5K+LO0Bak5L0LS2og3yspNSD507yeWautpqoZWTWeCRYkggdEFCMH5HfY7xZJ0wO3NH
	 TR/dltpqSGTzV9etmOHRwThp5yDrpHGPDRTzIa3LlvX19HPKq+L1q16DAQeb3gW6+j7GV
	 eOWqjrLw9E9pImN37WKyA/tD2LL0hvbIACJNWJYeW2JB4RumxgUhnImphUL4Q7brAJ0EY
	 +oqbACW68AAioZvt0e9W55WMSbDO+ydXOObt9s4PYuYhtJiVWDK5Lt12hLOeU42rOQn1e
	 5XPKhyBSWuXxXpNkFQVIeqDqdP+GeL0Xi+NtdMvCRCX7QNCud8PMF/rPMFPX1guZQmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Pf4gS9MV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.71
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011071.outbound.protection.outlook.com [52.101.125.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED3F606A32F;
	Wed,  9 Dec 2026 12:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED3F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Pf4gS9MV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3Mz6glFzQV0pHr6bmQuVFjruhdFlRtjCtkz38+ZwRhWctOhpACtDPzeCj4HDfBTHgursLF8DC0JwjRiNHHSs1VhzPhpNLpuMnPkjDj+qeEjrvTwTWLTle/gPG44RGB2zxHPSeM28QXEmyI0AzFCf+bJPqrzUN+Vd0EDcqKgy1Yra6qCuwQkJwkmLGc00+93X+uECPffkJTrXzavrW0f3Kj0fDLe7572WWX/gKDjorbzvV22PN9rdEsbiQCWPTvWtYCyYnhnjHj4sbp+XmSWo76T46j8Mvci5EFn7uDGGZjRGM0M2pZgAvf3An5ezQoEbcTxlp6S9zopGxFYhETVuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wh+8PHsyWh7syamO/eQ8zVw9/C/YEm0an7W+WCPSHQY=;
 b=Crviqg3KBxgMI/1obONaf8dUgB0ZDr+GdB+iJshcMy+AYltZWgJHEKiDYSXLn3wA2olh+UBbUtfzIfyAii1vfVtmfEaVO+XTzgYjakMnU3mVRuLLjlVC9b3PXKE4Gi8scIWoSq77eFppChvcfqBKKYxMJx/EG6UsxQEzM/Q3kuFA2CKsoHF6jl0IBywUEOHs7VZphMz/TtjebXt0feoOB59acUEf5sbhZaksJ+ZehDViFPzG9AKmjnCSMiUazHcAsku4uVnxCSY4ITTRrBqQIMTFsyZySCD2PbP+wVC5Yfs2E/NEWlYwGEr4LuPdVpFMoi+igg+cHZwsu1SzmjOjPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wh+8PHsyWh7syamO/eQ8zVw9/C/YEm0an7W+WCPSHQY=;
 b=Pf4gS9MVgwH6HncbHHv4ZTLqWub+lpxEG97HUKirfSQWvhEJwCb3uPhINflgi0VrbAA5SQruz8M0D3aNEqDqVyYVjFz9kYOvNeLLF4GTV8fWpHcvu8qIWakvhFzPX14PV6AJhVBd7nuM50gbq6/RnzMe7Q1x6JU5oxL+BIyMw5Q=
Received: from TYCP286CA0019.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:263::13)
 by TYRPR01MB13194.jpnprd01.prod.outlook.com (2603:1096:405:118::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:01:11 +0000
Received: from TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:263:cafe::a2) by TYCP286CA0019.outlook.office365.com
 (2603:1096:400:263::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:01:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD9.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:01:06 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id F0E923000247;
	Wed,  9 Dec 2026 21:01:03 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 06/16] counter: rz-mtu3-cnt: read enable value from cache
Date: Wed,  9 Dec 2026 13:59:29 +0200
Message-ID: <20261209115939.3587933-7-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD9:EE_|TYRPR01MB13194:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a7bf4b18-3db8-4434-c707-08df55ec1ad2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dZ5hwqYOMeykv2kigeLl19/XaGjdKM/+4OkGGBVBIeTY4PP/CYj3N4wVoK3auJ43bB/ydHf3jvuGhpvan9mLI81ILH2SJrLMJZkj/rRbzQIE8TvT+aQKWI0kjfep8k0cJZyp2WXaObjvzEE+nuu4QIaU1tPB6L+Mah4FU5nA386+9FQp2oy/PVPfWsUpa5dCsJFw0Nzmt/0hBBsmkpNWEm9dTQshI+ETiEzppntBSx+jf7Bp3ChLTxKrVc7rsgDd/ASwne9mYsbNuh0lxyWCI7JiOBRoQR/Umr+YHIlqS2O8At9KrhdOnrJpFmRJ10wc252zW73t/Wt1zGep7hxkFT7PvfmFPuJV5ZbnXHgtWqWGiM4/zGRsCUASW+Xa2XfmHUWpfMJ0WePwodyCin+zfYCsKtE/NZgWDpaZbKNl8sly6i2x6KAUxg59hy3FUtZN1ROeare2xxD1NeBfEFOsqkBOZMvARSTRSXP9C2KhKlXbvjB0a89YqRXREIEDh5KjNCo3hNADJXQUvLHVsRNCmn3fr4spY/ml0wsGFvppMFgzIKqUaEyN4HlI+/A3TJhkfHeQXmbtm7oDt7nguOOzFn6FbNg3mSkDGf++IXpTvYwZmGwjMydEsJLUU8qH6s4o7J7BmTzawJnJRLHbMsnjChxkKMcJOqRq83p+k+h1aRmEAr19S3zmT8QGmlketgA55fQ4GHoML9PJD7vj29VBkg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	4n+5o6hbWWLWwWZ90gSTrrfeKPMPq8mKePgRKxY3g/iXCLDR7Jg/g90Vxrwb96n/Mjw1XuFkh6MGhYV7lbft7UIjBMmwL76XO+AiDrVKHJOXGClW1buRfgcnTM9+cqW2DFZLamzcZJaLUwE8/Ko+/JPzszS3i+4x7gt4Q9252O26MqY9GSUHNTwEqm35blFvvnSTrVnT9iyE+8cAODqRN7eYjMKA+hfCmShu4+g4UGCWg+vaYM24COentcD/AvlZwDct2b1Qcet5xSoy9L71iMcS118UoR0PhnQlCQFmTQY2Fhcq/8Lm5F0wNW6ofFP23cPssJtX7hc+KyaaI8s7Dvrzh/kjRkkZGNaySOSFZFt578Kw+eWX3jkxof3Jcm1ZckDsFEpCVIyC2CujHkOTx+wg5IQAycTokfpNjnzHJdnk2AqsUU2z5VJToKboPzrQ
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:01:06.0045
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a7bf4b18-3db8-4434-c707-08df55ec1ad2
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB13194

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

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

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
index 58630bb88272..66d2fdfa79ce 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -469,21 +469,10 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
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
