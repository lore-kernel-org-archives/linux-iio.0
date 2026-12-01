Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162673;
	b=mmUp/sbQTuNKF1x4j5AtvS7XITPMR13TMUGbZg17zXG45IIR/73h3raN8km6N9tvkEQa
	 Q/Ix2PL60qSbVWerDWqTXSBTDk1Ku3oHiS7yv/RG9ReBF5sPr5k3MzEDlza84jtdi/5TL
	 yuWu3i8vFdpSQSmGrCMoyr/eHwBQ3gnblzNZg/HNrgojHXye55M4TqsaEHqeATt/ACFEq
	 knL+WIOWytgOiqcQFyOMMlvin+08jzu5bUC0DBHHvnHW6ZWG71COwFAV5aI74yTeTi2Ak
	 KitVpV5h3xnjBsbl+PSUzx3bV8HkWQVYon/0QShO1jSZfSmMbpw7QXwmINIZZVmsz1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162673;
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
	bh=mHuYuQQq9uuuRRiAyfONmLNWxAcsXhvtYMFgYA/WZRY=;
	b=AMBuYiJ7cvZ2Yq39h43fpmC2kKlCwmBCZgnZHp0z9oHS3U12mABXwNoqzzdywfUtxyAt
	 xkY+qARtf51YX5ezcjMEiJM54wDhiPQgcofOf/ELzAyZe2ZfhVR5ALqwsciWEzwZsj7Kq
	 lrzkn5aBQ4mIst4xl9CCs79o7rYjpb/dDEOzM7I/1DS4dR7DEh9EKgdxLqjQXKauGz/8k
	 4l4R9TIV7iukaKRr73gX6NH1JX2iLZpBSZJHQaT+gOkN+QiG55fzvmCIJISOBGBfYSotX
	 v0pJEhh66jWYSH91P0vvzKnuvHw/WjdQQmEPye/tjy2Mc9cIWnJZT3ATMlKW5Xf+PIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OaiUvKc3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.22
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010022.outbound.protection.outlook.com [52.101.229.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB77B606A31A;
	Tue,  1 Dec 2026 22:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB77B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=OaiUvKc3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oym+1mx04j/HWZSN79Fyh9EQA8A4z9gqioMXg7/bcY21LVQ2GymSRf4pHqxJ3BQJ+KfYvoqPbd/0xiWA0HC3oUEEOZ9P5pDdBn4k3gXcfcJsmy97BrCjgBoySdM4TS7GIKrjjJ2yd3IGKOc4FEBSFghgXP4KLvSwzQlZz2aeGkyZXEllDIEtAqe7L3NJr6MLZrrXUwgifzewHDlrPn0QOwYf3TSGSfIEiDv+Rn+QX6WjHKLoVNAV21m9IcCGP5y31G70OeMmdQC08GKmHdhds4Ti/rN5pTMkKXvYR8QooJpiuxlJ0XrfEp9rkKtL3n7WRupPlyyN8Wurqh3GWFyUig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mHuYuQQq9uuuRRiAyfONmLNWxAcsXhvtYMFgYA/WZRY=;
 b=VX5AuEdOz0sNcHWaEBsLrvF/GXce/DuQc3fcO8xyDSv3WffO5FhDjg725eFqzfqQYKVmMpk/6+grAWushOmtx2J0eUIydNpkRK6gddFV7K4Hx8JgdyvVHXvOkP0RaD8rlHfKNs6xqOZvP61xeW+QJ8TVCYHIul4BXduTmbnTgbMBE6CnQHyPcKVKbzh2kwjmwCxqV22/PtmSgoX6Q+LkpmMYiuFQ9gdHv1rCake58qhhJaHHO8RrDu4xtXhrHYCwE7TCbhE5O0wyAXglENmO0fmQf9HzNsZGAM09WVfOoOfj8YDOyX5L0HD4s1POF3k4zY4YzUP7UCHNyxCKGJ9Geg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mHuYuQQq9uuuRRiAyfONmLNWxAcsXhvtYMFgYA/WZRY=;
 b=OaiUvKc3xpABCqASodxycze1RFD4WV9aIklE4X6cKMAaLuMzsHMZMFr+kW4ApDdyE0WcY9ni6PxspVFicLcPR0Y/+lIMneYlQNytJBDsbuF9L2/h69/CDRf4UoivaamacJK8T6M/STmO/62bvO5gwa8emHJzEs3SywLhnCbhRC0=
Received: from OS3PR01CA0038.jpnprd01.prod.outlook.com (2603:1096:604:dd::7)
 by OSOPR01MB12203.jpnprd01.prod.outlook.com (2603:1096:604:2dd::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:27 +0000
Received: from OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:dd:cafe::9e) by OS3PR01CA0038.outlook.office365.com
 (2603:1096:604:dd::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20E.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:27 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 8083E3000274;
	Wed,  2 Dec 2026 07:04:25 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 07/15] counter: rz-mtu3-cnt: cache ceiling values
Date: Wed,  2 Dec 2026 00:02:49 +0200
Message-ID: <20261201220257.647022-8-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20E:EE_|OSOPR01MB12203:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: c63240e1-a7b3-440f-db7b-08df4ff7112e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|3023799007|56012099006|10067099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	bXc79EdgvjEh3DNuSvB/s/Un+PxNWqguEh4dp7UBmKtRcktP7DRFEf2pdxHkRmdJseNVGfI+iN+Tjb1nPm/62C/rYBBig1yZG37C61dq3peovK4RavsSCPPX+Rc0zLUsxu88n42lEGW41d28xBKuDAjJPl7zyQ0YM5fFvIhIMlif0pWgY/4T/r8t++Yw1xAsyDW8l1VKrvGr5lqpgP/u4hbFkwgxlpWbmaTE7fWvFsYhfnolf4wTLJQ+EbuXYFNu4LIchiNJKmjnw6RtktL/1anePfBmSrokyAP4zRFPdRhtyLqMQMyAF+lhZ+ICXN32Ab378zAgBPyK20yuXx/LkSgDINHJQykje8qhosLZKZkaI6FwLkgR+ggrFS1k3CQFPoFjkovS3pGgpza/1mLbBMu4HReYS1G5y/HCVBikrLW2cVCU1McwEVqrTKmxmYDaTycklhiPWY4uyFTPJS6qz5zaOX7O/8IIw9OSekBSHP5KfFoQvXfE6/BzqNBv8Trf2KmleUjuLopFffx5zNMdk6MOLKvpuK82iS3W3yqlXLf9rWMVmuQwTYSt4OR4l5nVC7U9kOcRLEyuEmYxmZox7RQreUQgt0N7IccTJMjt2Fu/Jg+p6R2nx+NUs1SI0bY/iXHZHSCCXw2e13QZEl21PdGj9KGJ6ZqOmZ6LTaVn4Rcc1o2+UQbkVE+8afJ7D4D0DRQadKo7W4yirVraHyLIpg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6ln4mh10MGRYKD6GnQDwuI1+0z1PB475OQYHDjyLVRKrebZWFGWyOH2SDtKvbaCesNUeB6rUw+f1mNTcdsw3ab2SkzRrZW3N5I03qyf+DdgBvRmOWmy9ttl30mTuVrFuVcFVvurPYS8WauAG1V0wDq/VRT/KF4vJPaedCvqvSzBKFEbTMm2ESmSU5vhU0B5uYXTMy3kZAR24rhLE8AHSIJY/g4vezzzmHZ1NJ0HjM4sJoUCUg60tYqLE+erh2aEJ7VJeDh6PNKUa4+czSS7SXonV9l/NZgRSBwObmu1x/HUpd+DTJiu/iPtGxLcgiiIL/mdgCUDUukhnEETVyV/zD97pg2xpJ9ggsuRw2PvkYMczXXsbVZySp0Si95TkxY2/qeKzSjKnrcuY00EhUu/emVKoS5l5pAXPOIkSyKmdi52wuQIVQ79yUep5TxdUHr/I
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:27.3060
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c63240e1-a7b3-440f-db7b-08df4ff7112e
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB12203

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

V4:
 * no changes

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 97bdf2d3d760..ff89ad409270 100644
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
