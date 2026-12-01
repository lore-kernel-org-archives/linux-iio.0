Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162660;
	b=kMNQ3KHraVyfwjVZr/VK08dtIAcG/caWOkis+dgVpEqg2+DJzhYnRv1zg5/oX/vpXIP3
	 +kgq5uq9SNXMgrl0vslaLGJXzi4ykjRppXPo7xfrPaY29SYTPIQ8kau6EvZBZ4aR/9fN7
	 Zx7OCJ5UGYmSJfD/2Yn2ySoLK2iZnwH3w+wDqlJi+6BezMHwPHvpJBYdE1IILSPMjjNcw
	 e3qHmmjM8ztF/R9imFrlAbts2QoDwucX4Ls1rbaLjBdC76O31uPjOqP1YulfsYJAusbsS
	 vxJCImgkmKLnwa5m1jHsgr39VDiNyOv+qbmASNNP7r7Swp4AN7mUHnYSICanP0JXuNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162660;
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
	bh=8wWNvMcpS8gr0FCpoGiSKtjXr95YvVoqfY+Or7nDsQA=;
	b=MGmOGueHVFtu/edWkwjr4S7Um2pj8Lpid7wWVtRMSEsqZkJpczJ1UPIZHyJSU95BNjeZ
	 FqbFtbiFV44KhCGLYtdPymNJ1BMILnnX5rFQH2/VWbYm1HPC8PFqJXpHjaSkUVerRhRpm
	 HzF7ymn1Y3fz/q0z+ieFNp09TeX4GyanY+oLcE5B5aMMe2sfvLRDNPcRasC5ri8PuKiDc
	 edwHu7/tftjyVlkth8Lxd4zgOwHMNc0u4VAv+xxExeisofYrx0HcT02VIkxH5ntLyVmIe
	 eN8K/1MugmTvrZOlmAWRnwZc4jsPq2Gjn+xNF5Cxl0oW75HiAOsVs+co5Nft9vn/r7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=n33xcBp+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.5
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011005.outbound.protection.outlook.com [52.101.125.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 748EE606A32D;
	Tue,  1 Dec 2026 22:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 748EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=n33xcBp+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jBsOUqJYa1A/gFAJatrJg0c9INKkpP0BZJCF69ZlX7yqxJ4dy5yMJpDO5P3Psp7s5tVjnRgYRLSn/ZsRuu+g3bfe1jLhIvJQJAOft5RXTc4p/uTA4AQhEzBG8wFWAF9tW5cleMFWCOlM2cWPvsO7l/vJtK0Xy0BWLbkTE1cvxZwacc0TxAIcEh1kFjleg5qFXAiUzY6ETd0wAfsH73Mpn0Ru7t+csnaSXPqRcxayaty5rdhY2yvkOlRFFQo2k8FerNLOlJa2S0mWnAgwwfTv8fmfM+Q1W3HASFeEE04r63J072uvu9Z8s77MghfHxJVQlfzp54O+ZjS6XRk9yQ5jPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8wWNvMcpS8gr0FCpoGiSKtjXr95YvVoqfY+Or7nDsQA=;
 b=tem15VtEhIoQJiaThp0w8c6gVQAA58yOE/jGlVNXYt8T0JViXAbK/tqL7C5tLpav+fATwAwBhwhXg6jztaEuTJ4KU2deHWd73eCwBTcdc+Es6I/3Z27QLMyKb/CPszmgqh6tqpoDJ0tN6EQsBZAaao8ZI9CKnLY061UlJq24hsebhq6kMzg2aEuOk5Phf117mJut5jcuoufzxb3BcUl4NAuoq9t49ZMpEO8oxnli1MRXxTpgKWyFj6lXsZrSL/c6LnB4IVraznz3o3pGFCGCQ2edQ3IVMjbEeoNN/ttl2syZFOzl8L+2RMFuENsQbp2w84ZqDtwLlToIBNJpCD4gAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8wWNvMcpS8gr0FCpoGiSKtjXr95YvVoqfY+Or7nDsQA=;
 b=n33xcBp+bAocpk/hNPDG75EbydMj4tC5C32+hv5zGWs/Tjp0d+mfsYdlBRKRZaFzSieq8AfgCwQXcmQGgoLVtlQIiTl7VRMJNWN7TUlHP7PKlnVXXHo8J10oOMgV1sGX4diWdNvg6K8yd/fzNR4ceVHMwP1fhduCzzL27WFlnjE=
Received: from OS7PR01CA0119.jpnprd01.prod.outlook.com (2603:1096:604:258::6)
 by OSRPR01MB12002.jpnprd01.prod.outlook.com (2603:1096:604:22d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:15 +0000
Received: from OS1PEPF0000D20D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:258:cafe::12) by OS7PR01CA0119.outlook.office365.com
 (2603:1096:604:258::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20D.mail.protection.outlook.com (10.167.240.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:15 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 725D83000274;
	Wed,  2 Dec 2026 07:04:13 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 03/15] counter: rz-mtu3-cnt: use device-managed pm_runtime_enable()
Date: Wed,  2 Dec 2026 00:02:45 +0200
Message-ID: <20261201220257.647022-4-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20D:EE_|OSRPR01MB12002:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e4495012-4414-4a6b-ee4b-08df4ff70a02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	ibH1bhc3o9p78G7p0zvTIbMN23uK8E6+YkEGCYbAW3bBEjvDu5N6GUTJIFqmeZB1ttk+NNM1eQGhopXIFPLsPIwwnrHzd3WFoSd/6gBouQvStNeF/cO8x4UP40wFWtVINcA7zT6n8Mn5OsanGF8Mwbum0+ODFS0kHzEjO2VEZ5VYnRpMq5P5AtxNdlgpSeByfeNMGd+KQwrExY8PMWUfpFuCfAHBjRnSc8nqsx2eYdM9GtYYcyESVjDBuVL/jufPDGdiAZ5pntnnuZG1NM7JVmSR2qpqDHpU+1GAbSpJ8AYZNefEjxBjoZ+8E3RHWCLjsZyvBMgMT+GVRTdzHYTCjc/jpEzSDzpYaCq73szP/8Z/Lac5MorX8SWzSyZnmzcsetMnQ5+Fe5d1Qx+qCvyS+yQ5280bL2WuW+5w8jZagpno/0teoRCfk6aqVLvLuks/oF2+lQSyRw9a1k3x2AOPXy0lfbla/7141S2TVy4QC9OlGl3O7EpqBwVxycU7UJu03GHYTGlvmlz1tgplp2c3ZxtanYDe/3sqDsm8nqDjI+Dioxc3NcNrHLIpg3phJkDF+3FOdEAozSQmLoaZL4gE3QLBet5Vzn6utvRxaNrrEH1SzxDZQchNApm1xDkLJ+iMLeY/r3F68msvo7fv5+yMN26+TBWEHjxxkfoC3vyOZcQqFUEbL8eti/d3ONiguWg2no6No5Nv6JxECnRM1RsqUg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	nGQ5fCvRRh9hWpmgWotUB4XmmEtPUdmTJlh9tz2AhDa4Kr4aOp/3DDovjAUvuZCy6dn6umz6B2AmZJSeqIv9qLJLc/SpFnYJuPNT36oHmSW6i/yyxxDq7D4Z3EJRJb8laaNCxrRkduaLWrTZxVsLP4tyl1zbckSq2BsCk3stMgNMYFSJGwzc+IZQwCLdxSt6LID5zbECTgctCJzPY33rOrcfeH8/qwQUtdDnQq1SSTWPS/Lh5B/XWSJb+4wG66tNqpwXV10w3Z7LLS9jQKS4CEoY/muIHcQvVNlyKgvkkPpj91007SYmgVR7BBgRHEIWEK1+JAjIFt9hZ3PIwqwR38KetREYRlTH3UDTDAZkxmQWk3+IzCR+vQ9bFqTXQRQlnyCd0P/NDsZ8jYmcbdZv5oFPnyfXoGOicvmJdK3j4iGmquTwcVkFBt6JW9cZ5f35
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:15.2739
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e4495012-4414-4a6b-ee4b-08df4ff70a02
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSRPR01MB12002

devm_pm_runtime_enable() has the same semantics as the current logic,
use it.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V4:
 * no changes

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index d8f13c5ac525..b1848a0b17e5 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -804,13 +804,6 @@ static struct counter_comp rz_mtu3_device_ext[] = {
 				 rz_mtu3_ext_input_phase_clock_select_enum),
 };
 
-static void rz_mtu3_cnt_pm_disable(void *data)
-{
-	struct device *dev = data;
-
-	pm_runtime_disable(dev);
-}
-
 static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 {
 	struct rz_mtu3 *ddata = dev_get_drvdata(pdev->dev.parent);
@@ -831,9 +824,9 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 		priv->mtu_16bit_max[i] = U16_MAX;
 
 	mutex_init(&priv->lock);
-	pm_runtime_enable(&pdev->dev);
-	ret = devm_add_action_or_reset(&pdev->dev, rz_mtu3_cnt_pm_disable, dev);
-	if (ret < 0)
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
 		return ret;
 
 	counter->name = dev_name(dev);
-- 
2.56.1
