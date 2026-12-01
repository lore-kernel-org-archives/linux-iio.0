Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162656;
	b=VI4QFflclIADAcojiphsvqGilB7XA4uqR4m4RGoV+MatojPZk+xIPlx73OCJULgoxkY1
	 /TTvAYnzuIhonXKwbc5v6ZVl3NmI3esU8lvDKPzu6d/NW3434K3KMHSR8bxBMqqE/EU5r
	 vlrXWZ/VOh3w4MZGxRiaMnWlGiK3sUBMM12pYUxijqNkUvf1iE8wsyPfwqayNM8KVoZg2
	 PjyL4+2A2C3COX7pamZZTkBerBrtbRDxnUwmvvdvlFw9Z7XpMyBWhS8e+ZZYuXyAHQj5C
	 xd1/9dgx9oij+1Ra1sm9q25zIny6VQqraUzNwkzR+XbPc2GNJDnsbXUsziMmiAEvPMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162656;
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
	bh=ORiTLqRAFmpi9n7wDQzTtGdeFH8nyYi2nVdhLowXhsI=;
	b=P9s7sbZ36y/rrpwfEHZuZs9uPWS3wDZLf8R8eidb4l3NcTFxrxOZJPDs5vKlTwfP5Csr
	 1fGyMNxOk64uGnLd3FNQgqV+s4oQo9qCUvSRXBKebosr69GfapyVvQkhELLUuc2k4iY5t
	 CcqRpCT1hhYPCHDP8c3G49OlgBblLVCoh+NdxThr9DPmdTICKHtP+m5UdW4NILukZ72sT
	 FtYITMoLf1ZRWNV/tN2jXGchzv3f/89b54tvi5ctyA5bfsqlucHoN/NSITP4cWDd99+NM
	 Blvj1LxcxbEkGAP9OwbKzuT3QKRA/cykaISARjYApfO+1j5T1t5j5S3pD3+YjZ6x4Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=bkY0ghou;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.68
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011068.outbound.protection.outlook.com [52.101.125.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC8A606A31A;
	Tue,  1 Dec 2026 22:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=bkY0ghou
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YYnoDflWAdrp/ZHN1JniP7dfjYLNFs9Ho/RpspSs6We4Poveq9eKtyze3rOckbpbRawZn06KGuYvQ64osXkr7wuISKTqFtXsDBoUCv6ZT33OPRk4JEP9ZkRsWozjMcrSXcKVU6pHcxq5NYRsiyDle1D/Ni+gngyYJeaZhb1NhdRHtuiLh2wPztvwNmo0zTPIZ76hJAAa3OvtwDVKazMYLn44Q3v48JRjVc6aOxz4dQbai8mZDUNxuo/ZqB0/CW6Z6tKYnxWWT0uxf/QVnWwy3+ymNc5RtD82eeyKrcNQ6mluSUdQZk9uTIvsEjpewZtFsUHMS29m0r/lG0KNucX8lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ORiTLqRAFmpi9n7wDQzTtGdeFH8nyYi2nVdhLowXhsI=;
 b=dD7NJXgPjROuMhMUNmS9ZPOdMXebWiInHZroyIBH8Gm1LY7oTQbsDpnUGG/+zBtVCkmM/tPN/e+oPmxWYdyYzZMvnTk7O7hL0YwYRJ9j5fXU5jdrAGtGQAnlO3a3qSv9sGZHL1bnrhcwYcrnWoiwqcbU+gxJ1ICDgc11ahCusjmZiCeqThlrZcXC3eiuXcL7T7AaOvpzJhG1jh8aXiflTjdJcA6GlAHH7X5qS/7NW35W6blkUQjY4v1/NrU9sP61f5Zb9g/+0kNf2f3fXRbiaYFwdQF4qjaAdwtQ9/v7C7E/7Qg6iM6M8ev8n4C+O08XKjeryIzdXuveKKaJZeQBtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ORiTLqRAFmpi9n7wDQzTtGdeFH8nyYi2nVdhLowXhsI=;
 b=bkY0ghouB9HAV3czE9lq8KSE21TWIKZZq0SyMlUP71CRvIXCfPgyIX6FRiBXKg0BVkF1ulD1VuavYJLtxf8fUNQhAtlBwKF0wx5NbDcB80KMgaalvPFWEQrf0uNTEc8nSmVMxR2LKn3DT0jzUScKq7EXoyyWXXXHi5sfLWx8LoE=
Received: from OSTPR01CA0046.jpnprd01.prod.outlook.com (2603:1096:604:222::19)
 by TY7PR01MB455641.jpnprd01.prod.outlook.com (2603:1096:403:408::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:09 +0000
Received: from OS1PEPF0000D215.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:222:cafe::3f) by OSTPR01CA0046.outlook.office365.com
 (2603:1096:604:222::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D215.mail.protection.outlook.com (10.167.240.22) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:09 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 926093000274;
	Wed,  2 Dec 2026 07:04:07 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 01/15] counter: rz-mtu3-cnt: do not assign struct rz_mtu3_channel::dev
Date: Wed,  2 Dec 2026 00:02:43 +0200
Message-ID: <20261201220257.647022-2-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D215:EE_|TY7PR01MB455641:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 425adc2c-12d5-4ab0-c1ce-08df4ff70682
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|1800799024|376014|36860700016|11063799006|18002099003|261009223027099003|7136999003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	aFVGkHKaDNsOsGUqO03Ub2QjV7USVSPL3lymnNKBIy9UJtqHP+i+Y/kuNV+Apy++W34Ln1TlAynd2KxnJHQINnZuR4640Dvm9pLspeWg9DFhLWWRccozAu2vHYgj33cOsBxbVh6kx0YHhHgTNdrBosJ7ihOH1mJrxJ1Tj/L7aiLuGjDTUdN5aGx8yQA2D/WsMGwkqwBnaAlx3YCMTE/lvCRDIMSYu6JBYv/96AwVsNcJywCXGT15juyIMKRO04hiPYkxHqCr5IY2ihtznTo0wG3yEmZS3kXeO91i50/xsBZRz/lXHt2FjUscjATKLLn+0yjWdY8UV77v8iqXHy15JhJl9hyn3rCjZLyrttuQrB04T3PvCXK3epAPDdfO6aDx/pqT1q9cZYBlqmX78xxWhVrIs6UR0Vx82QCJ0hlIZX00+WQ/B7QRfO5jnjR08KZXD4pA6xbr8djjzdGdmJZ7zbLCr18BBlm3fOc8hRrryMYl9SMharzjm417vMzUNO0UI+Ja2FYhCt632PgIrrKaM0ho4rth9fN/q4vcjelrVsuTD67Cm79b9ITbaCQlDIJYpAeJuGVnzo20DYSCaPIIxZQ83mBFhleRPRnf/opzapJydqZyLk+DmicxJBO0F+NExWZNs8+K/E6IJAE4B+y2ErkYPtw1sxH7YNoDnSB4TDB2zbF0G7QIcM4Njp2SYb7w/ir3r1Txdat6ewehU4IITg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(1800799024)(376014)(36860700016)(11063799006)(18002099003)(261009223027099003)(7136999003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dHrBEQgIYILucvIdbOlH8Q5Q2QyIiFs7XLjou2v2RBBTn2QwmxSaEutPzl+NNo76nr24i/WGFKNceZe3FPN0HdGlwwo7Hh3gOyOcAj9NglJ+VNgdBymIfJ5g7Ek7aZ6BpH9yPMqA0aXdA6KGkrBr6O7jRkRlA79Ia3pAcPe7KKm0DLOauGspOC7NNmiqStBt5KqEMLZm2w7FdA6o+uWTfgiGR7RNKESRWCihIUWpl88kfju1uiXGtjmy7Cuqx74Iu6yujOssE696l6emrFxNO0MJqbKK49rhdPNSF0vVNyHz1CAnnfDmDcihiPXrpoM01w9VibfxKRips1FASkVFSDFvn9tZu/OCum1GFpT5unjtSJMTlFVyPtIRcen3ZPDgjtGMyryxiJSDeZjW+xBzHqV6ZCZcYexUH7OD+9z/HMGsA6PNYQ3B7/Eiq+RqUVjA
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:09.4009
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 425adc2c-12d5-4ab0-c1ce-08df4ff70682
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D215.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB455641

struct rz_mtu3_channel::dev is now unused. Remove the assignment to
prepare for removing it entirely.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V4:
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index e7fe8bf45164..bafb8ef82afb 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -842,7 +842,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct rz_mtu3 *ddata = dev_get_drvdata(pdev->dev.parent);
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
-	struct rz_mtu3_channel *ch;
 	struct rz_mtu3_cnt *priv;
 	unsigned int i;
 	int ret;
@@ -855,12 +854,8 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	priv->clk = ddata->clk;
 	priv->mtu_32bit_max = U32_MAX;
 	priv->ch = &ddata->channels[RZ_MTU3_CHAN_1];
-	ch = &priv->ch[0];
-	for (i = 0; i < RZ_MTU3_MAX_HW_CNTR_CHANNELS; i++) {
-		ch->dev = dev;
+	for (i = 0; i < RZ_MTU3_MAX_HW_CNTR_CHANNELS; i++)
 		priv->mtu_16bit_max[i] = U16_MAX;
-		ch++;
-	}
 
 	mutex_init(&priv->lock);
 	platform_set_drvdata(pdev, priv->clk);
-- 
2.56.1
