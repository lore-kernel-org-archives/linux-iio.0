Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344306;
	b=YJPpoECMITIETbBJEozblIFBLj2z005Oc0YcnHQo/8E+dRWpkLu062vfpP3Tz3QFx22Z
	 H2y77dmzgdE+D46L18QnL/UVoLVHloSHnZET+jezr4vOTQcFVWFslLLqvktcrEk9+ET6c
	 qvya2mYQ9ho0BXFOSJLmW3YskeJw1xj016c0JjT4XhXpPr5Yp1SLvZwH7G+Cf23btVOWM
	 Ic2G+J+17exeopwkzVTIW3lYTjksXTJcxmqs4HFwPenvk9U0KQ1sM8KvMWu+K3xCQxeN/
	 BVsUr2gW8xMqGBdUS8xtGXubyb0tQQbwZn8y2Tkje3VW3sJaNCmzlOzzHDXWslQocmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344306;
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
	bh=uiryIAYlvLal9Bs3DrfPf+qKVfH7wC5yZyl71T2Bxh4=;
	b=ISnP2gwRjBP/2U1JCvJ2PQedMIBL22WLb02fYwQ/MV1khSJIw2m2NzSUIFeyqXihoY3t
	 KUdS3QARqUrw0ZHV4oCK1k2e5w/5DGHCUlr7YvQiDKBcbF0LyPoiz9SQJ2ymfW0rxpu3G
	 SAYtuXIoDC1YgDHsTBSTa8sFjZ4vGf2GCjUyOBULTtTw93Z7YzLW64KzMQv8wAk0MJXO2
	 ACnK9A/5TbiBWc8eg3wmwOYl1j4wdddxIWdzl/+E4Sju3rwnUb/xJsGrJ3ZTgjz6Z+ojW
	 WYohiqF01yO4BIyUT1c2WkmIJoG1nsclycDM6fE6UgT0crHdEefRPCMuXuH3xNImkgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IRaEh5P3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.43
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010043.outbound.protection.outlook.com [52.101.229.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CAC606A332;
	Tue, 15 Dec 2026 14:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CAC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IRaEh5P3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VgDAHAO0lEj/llKQuvyp3al16YgfgNFsNJ/1tmJycMlH83M7uRqtfvdexaw96Js4SV8pSLxp+e9w5EYshN5QtOaYZVSGXmWooRUw6gPe1odR48yj0MuvmnLLS4fhQ3NbNX7NL10f/J4l9n7UxSsaSizqCDP/84mFSSQcbhkkFKhN302blc0s5aRyF6hl+mUAUA0KSB2LSySyT366tN21kAkL7fv8Rksv8HsrjfmfglzlycO2FN7uOxknT2sTzH92HpG/n7eRDHPOsNTq4Ffu9/pe4KsmSrgkqMNL9cyaJh0uamTTYDTysl4e3iwCA0a8T1+9GFpLP9sDRMjHeXlP+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uiryIAYlvLal9Bs3DrfPf+qKVfH7wC5yZyl71T2Bxh4=;
 b=gWUG8JypUnPgXKKV015SuFiqu+gxAd5ji4VT0a9Q8lTO4geCxv+d/XBwzQXo3qadgOCT2aJbYWrkIJz7XTWx0nOzFTsmj4S1hYMR4MoELJZ0Tx4VNN08Z7ZB+ps07ibCjxQpKfwwm/wQ2prTmJFgXKfRogMsbfsjCRo8dJpdEQCdcUOSWeqAJ7KoJ9mgUdC7rPjhRyY0cHJJHs0KTo0O7NRkXPG9KTGgahqfXfJlNjku5FwUxzrig2+wOND+dc85jeWRFU73it5Z4cdHiyCQfWhFiUawd4pqn6e2fk+7QtjZosEwpWOKnwh5vUcEcYHeHcG9MRwNW1IkI+ZXtsKB1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uiryIAYlvLal9Bs3DrfPf+qKVfH7wC5yZyl71T2Bxh4=;
 b=IRaEh5P3byMeXERIG5ziIpokCAPZcAtPRoWlfCvGa+dp/2jEUhB6ziPKzOu7Qb6XdpcBmgxoFEaKLXmqjXTEPv6llyYfG3KmvzBpinnEdGnKWgT0ChECE3Ng2I/MAbOdSmltLLExWBcVk90m2Hx1k8eXy8+oBPqMjkuR1vcl6yU=
Received: from OS7P286CA0025.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:26d::16)
 by TY5PR01MB058937.jpnprd01.prod.outlook.com (2603:1096:403:513::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Tue, 15 Dec
 2026 14:18:22 +0000
Received: from OS1PEPF0000D215.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:26d:cafe::7c) by OS7P286CA0025.outlook.office365.com
 (2603:1096:604:26d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D215.mail.protection.outlook.com (10.167.240.22) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:22 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id BC5053000283;
	Tue, 15 Dec 2026 23:18:19 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 03/19] counter: rz-mtu3-cnt: disable channel before releasing
Date: Tue, 15 Dec 2026 16:16:39 +0200
Message-ID: <20261215141655.768327-4-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D215:EE_|TY5PR01MB058937:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e6bff057-cbef-4f0f-f6a6-08df5ab64665
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|56012099006|11063799006|22082099003|18002099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261026140227099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BTBWPpVWyuc+kSidxKA+ln5FhpydikwPAlJCnJeCR97wTlXaQ95PRt+oq5HquwLPQOLC38aKtIcnVO/DiONjdnd8hXJrDxGid+IkN44vk6RIvmPBFGMdsp4gm/Xeqxk0iHy/MkmSko28W9eE7nto4DbHsNbQcedvs6fDgOeTiJ/InYEyheXPTVU/9cu2x/aziNEnFeygBgKDP6E9Ex2Sg5FXMOhYjfqpXFcQAsWaTLV/c1v+OvEfjSxTZAm/QO4ORIl6N+NJdwSYKXNuqbXMbJVLBFosCsyWOijNavOZGcfHs/tzxY4fOzW45jQPyeFEd8vs2CPR9/vggx3mnbFcGrx0K8iBL+sy82pPWZukhhclWnZC1B5Zy0JmRbW5I6coCtMtLbna/MS3Rmaf79pI45R8NNFPhSextPcVbzkm524SwkyLxOFMromW3tOinlyGIzhTIP/xdzQ+lucpC65M+5chr3l5zGO16xr40MX8lqwC22E/t5SAkYq0l+X9ACWWiiUsRz4a/UnaTOd2+IoLkwLjoxCnZuQ3IXvnsK76PQmvfEVpoWNIy+uyrkwJPwUKFHaHjs30XGHt0Vx98ALdFup0Ddqkrwyfgi5SlyVX1HWgLrfB8oCg61C9PazgHx297j3H/LFlM3xnbFci3WVgfFJm8oVUoM+x3jedLb6Ri/zt+QWWTB3wsxq+ggqmowbiaXoU5n6WYInvun3lcwltYA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(56012099006)(11063799006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	SW1Nqt/oR78TD8fCxbXj/kUuYbFT27A9rbHrcKabY1uVpehjaOYyqF6YZu4HlViZH7o28S95YnyvCqsiXBoLSNc3NuJDfnx/dPQeIDcNRxGRk0bHYZZNb4GTASNFlD4rhkmA20cr7i3fCoiKWdHfJJuGc1F/OWSAtxtkakg31A55VZJgO5+wi/cv17OBFLWX1BUCQFXZ2yDkSNyR9XhuadOfme9/6hqgLYvFQ1sXbjR0i66Dlclu6d+qe48OJ9Mh5CRC8b+hydAlLQyoGJZBzf5iHI7IyV//FZjyboQqeMSWzUdKs2MbXaMZsIWxTBYUBftDo1zY71TCYZ17CMbPZa1Oe9PJkK5RlU/J6sMjpb7izUKvcROGpbLCmgv9ikzZfAcR+Njl1ya2y1qGf6OUzk+0S3GHpbVSoN7PtVEG27SeNwUV+uHguuiVKHTdgyAu
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:22.0894
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e6bff057-cbef-4f0f-f6a6-08df5ab64665
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D215.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5PR01MB058937

Releasing a channel marks it as not busy, allowing other threads to
claim it. With the current logic, it is possible for another thread to
claim the channel before disable is called, since we release the channel
before we disable it, causing the channel to possibly remain disabled
while it should have been enabled.

Disable the channel before releasing it.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Cc: stable@vger.kernel.org
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V6:
 * add stable tag

V5:
 * move to the front of the series

V4:
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index 3b9c0926ac2b..3237ffa80531 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -459,13 +459,13 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 
 	if (id == RZ_MTU3_32_BIT_CH) {
-		rz_mtu3_release_channel(ch2);
-		rz_mtu3_release_channel(ch1);
 		rz_mtu3_disable(ch2);
 		rz_mtu3_disable(ch1);
+		rz_mtu3_release_channel(ch2);
+		rz_mtu3_release_channel(ch1);
 	} else {
-		rz_mtu3_release_channel(ch);
 		rz_mtu3_disable(ch);
+		rz_mtu3_release_channel(ch);
 	}
 }
 
-- 
2.56.1
