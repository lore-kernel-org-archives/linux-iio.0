Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344332;
	b=W9X/QT7oB8UCh/aW0251DmXvDqTPxNmjbd8yxPmOSgD1flJ2FRZOvoFcleoe+m4eBw8S
	 blxZwAWQ/NMaayRE+J1vqZACD4ofakdIAgIE9F7OKKAbtn+B0o36SwfjKC0qqRQhhwWFm
	 ppVJrYMgw/yBfZ2speg2lyXP4w+68XNV6GHOXFhELdsOunrLxo0QhwgRmCpdoFN5KIdRL
	 cvQrTE8+Tbqa2tPGwpQ2CVsQsF/5jeafUFvB3ePfemmuxkoSSMc/eEpiEv7VlHsFRO7G8
	 5oZnJO0KCKiGwYbEZnM2/5IbKf5E0iwfGFNwGi/1gB6iUK+DayDU5eYBmMtD5N5Eh1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344332;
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
	bh=s0MBK6BJnFo2e+JI3t0Fe7h9K9j/TxTvOxt6i9wkIm0=;
	b=GALDVlAujGuWLmV7dwyg16ESvdhL3eE3OV00Lzv9FrBGXv95pnFJma9eILEZk58CzPh6
	 64nqHmAv3tsFKaUqeMSJLuwwDmmL/ktS8kdHpfamithlIywLhm4DsEKBk6oUFHHW5iBQi
	 Vz7RfoAu6Jtgk9uVS0rBZZVypDrBB4W8ogL11ESQeYdR2WbHBKMZX5icvek/QLkPyUGVN
	 XU3UNMpzGuJQzT7Hzo84tEX/COEnT+alZeZnZ4uT+4T54S0XIFT15eiYYjJ75RL21CzkN
	 mRIVBrgbKckDt07zwqKBPoqFoBqVARfDZtadbGWNZSlROT3EnxBPFmzrp2iMR7CqPoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WswcPYlQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.61
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010061.outbound.protection.outlook.com [52.101.229.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0BA606A6A1;
	Tue, 15 Dec 2026 14:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0BA606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WswcPYlQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VNcyXQCQl7ZN2ca4dfZDrhX6AVeY8S2hB5xQgwb78ED2N0aWgh4jydiywVWtsoanawQThUB+EfhNJgJKiNknIgCUWH8s3tgVI+hGLKx3fZFcBBRpYnR2X+bGuahtO7wpWliWUmZK1BBEMd/Hhh7XRdCVNAqtrxw0hJSQOV/g/wT+OVxLPE1G8d+BQzblAC8Mvm8FOAH5v8tE/sqtWxc+wWJFJEn/TfwYe4b1J/dAR9r74T0QnnY8LZ4SYTcAWafC4AYsP9SpKMhM1aC09WcXXgwC9jv1d2ubxRX2OkkFX2JYYCsgvB829cBwCMJB9yc7F4TTxkvm56e6bfiKfOFtww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s0MBK6BJnFo2e+JI3t0Fe7h9K9j/TxTvOxt6i9wkIm0=;
 b=Bxm13D6C+y0RMy0pGw5ZcQP82I45SYLoEYBeY0llJJSM4tTwNIWznRslvC+iCmsgeDJQ1k4qsPVIWdEo/aESXCUbfbGRK2+/isI9f05UA35vR8tOnkPTJvo0cci0vdE/1zEp+VSvWyrBW962ZTJywULctinLrgqqqEo+DaEZ6WOjCn4/GSH9wCNFYwGbmImgOoODtVedRhl2hFsJcz5m2LeBKjQnvbR/gYXF1JzKXJk5oIo+7pPVxy4Pm22ZJBTJSgHoWa+2xs/NsO+yXg1mYQ3qnDaHCcLrhyNSs55TM8Y+vBrmy27HlP+jgjTZ7NS992AX7siDZY98lfWGNDCTNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s0MBK6BJnFo2e+JI3t0Fe7h9K9j/TxTvOxt6i9wkIm0=;
 b=WswcPYlQgS7vl9UQxg8Tkr+8K78QssAlSzjFuWhGsMMbm5Vw/7YtDg3qt901Tlt/07kl5qzcG3wbQtIzA9AZupUCJh56lrnnuCkD7qgKAy/6KgECI9DCI5hTdkuAkG5o6O8l/s+msNyeNtdEiUOOjKnyNJctUnWuJ6QklY3OiVk=
Received: from OS7PR01CA0206.jpnprd01.prod.outlook.com (2603:1096:604:24a::18)
 by TYCPR01MB18217.jpnprd01.prod.outlook.com (2603:1096:405:3f2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:18:47 +0000
Received: from OS1PEPF0000D20D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:24a:cafe::1) by OS7PR01CA0206.outlook.office365.com
 (2603:1096:604:24a::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20D.mail.protection.outlook.com (10.167.240.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:46 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id BDBF73000283;
	Tue, 15 Dec 2026 23:18:44 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 11/19] counter: rz-mtu3-cnt: cache ceiling values
Date: Tue, 15 Dec 2026 16:16:47 +0200
Message-ID: <20261215141655.768327-12-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20D:EE_|TYCPR01MB18217:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 18c9cd35-5f2e-45ce-43df-08df5ab6551f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|11063799006|56012099006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261102123227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	p4do0day3yWjC0yo+ACQqxpC6rCD8SCzfVCNti0TFV4VdjRg9mj6jkQxXHfeaQBAYAFphQ8cyjezZFo0F5FomWcURMrLY/n1bOsAaLJlF+E6CHuDD/BubPrMYp1xmUHgmlCI2YqJTgMuInhx5FDfo5uY8enc7tekDq0VPTggbsKEZAqDiG489Aqt5fEBLAUTJP/wUhQ3PRe+9FHvfUwqIl+Xgd7HbysoCGYGIs/sF86g0/we2BXwGka7Z+/U0QHhnrR4Hz8uE+pCP12LJjhBUIIQTseyhW06yCfyK8m68T6kkzw7IXhddm/XQqs6iSY+aJch0TlCaxiZQ8mSWLcUPwIhK5zOSk58b7rfFm5ihBanioHCnsBje/ycaVdoKXEwJE2Veg1fOZyjd1mH3wVXjfj5OzIS7mxPQJLOeozzXxuy/mBG3hQPUxeYBuo0rOu1EKLoAVm4UezF5aX1AsWv1LKy3LyX2gPkSAUmL3obxvBF1tAlPr33oGZGKPTZ3Ji3DirGlQfPeCptgpVg2s3KAtz47bQzat4cq5CzzfZl2RUaMM32cYfOTSIoBF0RWP6XYgSxvtldhmr0HcHdMDLwuv0wIz04bc9NSYElGpkxi729rXTJCUKMCYxjS0VQOHGAhKU8DWAzAZojLk4zzVFBpRfB1n94KRGJcOaYiTuDTnCRWwLXKt+NrCcRKVkRNZ0tCNQEm1EjWG7iIkAI69P13g==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tNpvSRy3T0xw16OvY/c3X+uXYfDQ6w8Fzf502o9lFDKIGi59Kpy1gF1DKqqzsNy4K1vQmWTvUAlKFUp28s7HBeWfX/4WHPAkBnx2UI2J0RrFREpU7dbi7I2i9LgHdeQoai89a4XRYpsGwQBgOtdhWHabWF+OA5FG9LcQGy0gXC47DR9kiSq2UKMCUgBawq7ATYmKgBt3k0FbCgp0YnwLwC6+g2uuTu8IhL2IFsGjBJWn28qOeskw4Ys12c4mgRzH70itU/iEBeLhoxXfmGtXNH8dr6n0SMHWJ3D4e159nQZEX4cVLi9IPjUZVAgW9KGcGfZFsGR8B/lxvBk7ea0UrbjFY+TsPUF+1Ze1CvdE5rhj7SiOTJc0NOxq5jarEr7EnkVJ7aN7Np7sgsNIDrHY2l+b7h/HvbVeUsH0lhZD8F6/JJ2hcooTQQDgE+osdoRQ
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:46.7930
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 18c9cd35-5f2e-45ce-43df-08df5ab6551f
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB18217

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
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * collect Reviewed-by from Biju Das
 * adapt to the new "avoid writing TCR and TMDR1 while counting" patch

V5:
 * no changes

V4:
 * no changes

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 44f4184bf9b5..6e8f47d330ec 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -157,6 +157,15 @@ static int rz_mtu3_lock_if_count_is_enabled(struct rz_mtu3_channel *const ch,
 	return 0;
 }
 
+static void rz_mtu3_set_ceiling(struct rz_mtu3_channel *const ch, int id,
+				u64 ceiling)
+{
+	if (id == RZ_MTU3_32_BIT_CH)
+		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TGRALW, ceiling);
+	else
+		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
+}
+
 static int rz_mtu3_count_read(struct counter_device *counter,
 			      struct counter_count *count, u64 *val)
 {
@@ -411,13 +420,9 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 		return -EINVAL;
 	}
 
-	pm_runtime_get_sync(counter->parent);
-	if (count->id == RZ_MTU3_32_BIT_CH)
-		rz_mtu3_32bit_ch_write(ch, RZ_MTU3_TGRALW, ceiling);
-	else
-		rz_mtu3_16bit_ch_write(ch, RZ_MTU3_TGRA, ceiling);
+	if (priv->count_is_enabled[count->id])
+		rz_mtu3_set_ceiling(ch, count->id, ceiling);
 	priv->ceiling[count->id] = ceiling;
-	pm_runtime_put(counter->parent);
 	mutex_unlock(&priv->lock);
 
 	return 0;
@@ -426,11 +431,15 @@ static int rz_mtu3_count_ceiling_write(struct counter_device *counter,
 static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 {
 	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
+	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	/* Phase counting mode 1 is used as default in initialization. */
 	rz_mtu3_set_pcb(ch1, RZ_MTU3_TCR2_PCB_FALLING);
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
 
+	rz_mtu3_set_ceiling(ch1, RZ_MTU3_32_BIT_CH,
+			    priv->ceiling[RZ_MTU3_32_BIT_CH]);
+
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
 	rz_mtu3_8bit_ch_write(ch1, RZ_MTU3_TIOR, RZ_MTU3_TIOR_IC_BOTH);
 
@@ -440,11 +449,14 @@ static void rz_mtu3_32bit_cnt_setting(struct counter_device *counter)
 static void rz_mtu3_16bit_cnt_setting(struct counter_device *counter, int id)
 {
 	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, id);
+	struct rz_mtu3_cnt *const priv = counter_priv(counter);
 
 	/* Phase counting mode 1 is used as default in initialization. */
 	rz_mtu3_set_pcb(ch, RZ_MTU3_TCR2_PCB_FALLING);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TMDR1, RZ_MTU3_TMDR1_PH_CNT_MODE_1);
 
+	rz_mtu3_set_ceiling(ch, id, priv->ceiling[id]);
+
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TCR, RZ_MTU3_TCR_CCLR_TGRA);
 	rz_mtu3_8bit_ch_write(ch, RZ_MTU3_TIOR, RZ_MTU3_TIOR_NO_OUTPUT);
 	rz_mtu3_count_start(counter, id);
-- 
2.56.1
