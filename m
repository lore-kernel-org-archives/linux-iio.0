Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817660;
	b=zpqE/p82yo72PMuzYwdxegG+tkh7IXqleblCro22KqmZ/LcSJQHjhgvtC/ySM8vFj7At
	 RJKmO6f960aGbjl5d+gJbzUVwtbB0ozsXGegmj29fkagstjp41Zqji/AuTM01B9oySFAS
	 YY/uqwXMIn7CnQqp+TSJE06V6xK22N6/tmViIXrt02BRXxqLpjhqReURSKSGoZPCYLUbz
	 /Wb1IVh6k1gB4jqU98QAgQpaX+QauAJqJ2qbHMsrlgKUsgyPfDUcS727xJWkQAVPL1svO
	 u4lYRiW+s07+J45Cr6hqdvkM7resgOaiSqng+DLKYds4KKqN6GXf/LQCKtEOQSjUtdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817660;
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
	bh=/u3AQGNlN65U9Fv/S8Yl1ZD7OhNQ5pVhC6v1006y9RA=;
	b=Pe54Uq7ALAQ/N1Py4vvZNjvdImOp3ws9XGVhS67b4OkSfkgqJGF/isDNrf5jrZ8IN9nF
	 TlBHqOmsqBWGQ7BD1Til8ib8M/2MfmWPYvF3jQXFpFisPDAe3/BTiz0XWP+bh3LPvfh6D
	 S7QLAxp8eEdumZlFUG6tjGhCykBXe7IB3d4LaJyIv+NBlrlRn836OZjkOIVVlVAahD5IS
	 c8LZiNVZCOYug40alTR41XHLMxZVIFnVjAhGpiSQc41unyQRUBdRwIVkuCJVYxPl6+922
	 NR5tHBUToIkFsRPLr070dFoJqbj4eKLbe7T3nHR6gb4yZsPsZ+XUEASOCa7xPEHfzgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WXarxlJx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.19
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011019.outbound.protection.outlook.com [52.101.125.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD68E606A680;
	Wed,  9 Dec 2026 12:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD68E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WXarxlJx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mlNtYWfyUalZ6FN+TbJqI0dpntcCdg1s/kyoVAP4S0vdkpjKKBjVcYP5nhuhckt6/dJDRibBeu66XK2iS1A8JDZvdM1BrIn9XN90n/gyeJOv2VAa6B2Aj+b1pJCMCi0LEAmMh0M1scbgX3NCAjEJ/dnUViEzB3D1bRRkuo/Mos6GBzqF37SbZKRAC7r57h1h5mT7SU4N06H9a+/6gb9IHXAqYFhbeTzEV1XQEq0qymUbHaLV9VWzTOy5qYmYFq83gCmp/d2EMsoYU+S38+aBXNF3tZoWMSYxO/3TCTY+q4oxG0966zsBJfP9yvivZXQua/6QgMDHwQHlimXru6OqCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/u3AQGNlN65U9Fv/S8Yl1ZD7OhNQ5pVhC6v1006y9RA=;
 b=a/i/tjN3dzRUeLpSLW/vks8Y8wgWc4fFC/wkN0nHcqGEE+wcMq9nKyx1P01WrW8a+fF103YVgDTyfbiB0dZ/f4XmHRpT0owLs+M3aBcGO5IKg2dgq8TAhJ8V74yfyKX7Rfdv7cpuYltTEXmiAIdDH0IaptZ9yNKukq+9d3CEySDBMOzfAsrFJ4VwkrarquVmALPr3DxT4ISoaMw3FZ7NUalNTlw3RCtAu0WBN8WfrAVcUCnvsQtTfO2QTUfF4M7lUM4oOoh489kXuRokd2GNeNSh43oKGMlqLjR8F9sSeONak36DkrRmmIQ2IE8sm6X18DeQ1aJUXHnmaV4cCAvDLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/u3AQGNlN65U9Fv/S8Yl1ZD7OhNQ5pVhC6v1006y9RA=;
 b=WXarxlJxYRTa/HocjS8t4AK0nde0N+NbTGXmi+F8jTsxJwAGe+3u0E59/qd5+Q1WZE5q1OTXkbnYYrKDqu6GemmuMX9+u3RUQXCuLJCZaIo3t76vnykqHGf5u7zbnJLxBH4BG8B1EiyFNusEe+n0C5+fvN7wVxRfsGByHU+HEnY=
Received: from TY4P286CA0063.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:371::14)
 by OS3PR01MB8241.jpnprd01.prod.outlook.com (2603:1096:604:173::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:00:56 +0000
Received: from TYO1EPF00005024.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371:cafe::85) by TY4P286CA0063.outlook.office365.com
 (2603:1096:405:371::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:00:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005024.mail.protection.outlook.com (10.167.240.21) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:00:56 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 109DD3000247;
	Wed,  9 Dec 2026 21:00:53 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 03/16] counter: rz-mtu3-cnt: do not assign struct rz_mtu3_channel::dev
Date: Wed,  9 Dec 2026 13:59:26 +0200
Message-ID: <20261209115939.3587933-4-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005024:EE_|OS3PR01MB8241:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 1929813f-04c7-4f96-7dd8-08df55ec1534
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|376014|1800799024|36860700016|11063799006|261021123027099003|261009223027099003|261021121427099003|7136999003|22082099003|18002099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2TlBQSbuldq3ygQ2C4CRo492akltRwkSFQmqftjyheFYXcSrm8oBCaBjiVOaN2nZXSEsyA3VMwbcjDFi7FglAXJkJ39pROc4HyfGqlfMy8gZdA39W9VVzOdXATu3jd59omKf4CEhlt0rln/Eu2Yxp60ut1sg6TOfiAcPuqdC9UZeZTEvNoyjObGxz4NGkqA+W9KfkjaGMXZp2y34+i2wv1BOX3tpLkiyXV2qNwcP277OxcVaJGGwsJzMLIjPRtfWkAcLPxvT/jRJCYgUFddprjnqB8lk1pP0n++zEN5xPij8TWEAvhrB3WEYBQ4/+TrjljSPHRcKue4o8Fxk+qlawkK9N/sSzVxTyRepsu73BdeRiuyztMndq8WdwoUmLVWjQmd7AtsLSDKX5ZzBBJl9W5cMHvVkwiF8p3ZNu9S02qN2VZpDw9Q67qCqJAQuGJO29d40ltPRTGbkXp+QtducrTqjOhXvnQaLrmty6cO9aXRpptsjjG0F/eKy+JCmmRr4FGosOhjKLTRJgJQlgxwWp3dYXpXLvFN7Y8cDG6MDak9OWh5l4WgBG9oYMyLi0iEJ0PMoWKrEf7ybty/cqyWj2933+HP4t5Ip2FzjfxX4Njm62PcrXKrB9OmARlpoAF19/XNvtB37d1jx5LrLRwMFiLBWrp1sF+ZEAj07a42Vn4SIf+HREGdbkCabix8xX4V3do9XwV1Z2z54I7nVJjRCKw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(1800799024)(36860700016)(11063799006)(261021123027099003)(261009223027099003)(261021121427099003)(7136999003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	F3LhdvSAHOU9wQ3pSRdmxlp/PXBd4fWHwsQvFlZz5lVgQ1FhiRoY6thqtFpJ/lFRW82Xyqcz860fn04gqtgTghAPbBIi+mFHJ1mpQbEjv9mTPFfrBXcxzsvHYwN4yZn2tgkwe0B3aeRHxHOqEoSwB6EsaI+wxTq6VSCg3TdLX7UkyeeEIKPHD47No4KIKM8u1sONZ2U0+qe6dl9lH92fc1QyTYTmTFEU8p2/Fr0Qyv1ilTHIEIbIVbS+Umj03q+oMM6S9NVKWCyL7iUAOtqeOLHaGY2Fontg8uZAJsLorI1egJ7lPlvufe5k9GKvnX37K6GjkvPlzZR7Ez5oHzpP26fcr1261vy4xeTVet0hJud6pSOguEw3axu6DiyS1NbwxyeaaMbEI1Zp6w3e+PW5EbCX1kAINpB9ymV2n1LZvd+tcoUfHebLpqej3/ycLRie
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:00:56.5797
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1929813f-04c7-4f96-7dd8-08df55ec1534
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005024.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB8241

struct rz_mtu3_channel::dev is now unused. Remove the assignment to
prepare for removing it entirely.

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

 drivers/counter/rz-mtu3-cnt.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index a030f9f03d15..9f7c2ab0c3f5 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -862,7 +862,6 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
 	struct rz_mtu3 *ddata = dev_get_drvdata(pdev->dev.parent);
 	struct device *dev = &pdev->dev;
 	struct counter_device *counter;
-	struct rz_mtu3_channel *ch;
 	struct rz_mtu3_cnt *priv;
 	unsigned int i;
 	int ret;
@@ -875,12 +874,8 @@ static int rz_mtu3_cnt_probe(struct platform_device *pdev)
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
