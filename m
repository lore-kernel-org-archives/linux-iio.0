Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817654;
	b=yFe/+2aUizMQMALwmF+W4r+kyGQZyOE2WW+YGJ5HQLqCfa0gzI4U8peT66IruaLRI7Q0
	 3Z8MEsQOftmO1dJGzfPzr2y3CHlNfdVKzH/cC75cs9XbmVBeBzsLIAG/iiIEt1QB+7SBz
	 UxoF6bgbVzKGpVPHtR5Un+nJkNEf+2bUZz7ElqxQ+W3z7bJ08NACYC9A7XYvMuxYMeqie
	 k9Yzu15ckIL/LghDv8sMA4frwLTH/O0veyiymN6NuOHj+MgyKarx2uBdq1AvCY43B8DeF
	 cXhxY3Suv2UScZ6o+Wz752Uu/owUjRCcHdl3S5KZeyUuvMKgLpG+b1o/l654+Rtdf8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817654;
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
	bh=HpYKqtF69mE5/eookjxy4DXOV4qZ3Qo3GmQmjYZQvuo=;
	b=wwTjA8HySz+Zkcs5+82Sgmfcta/WU7I25+vJwZU3NC/mfrEmvHN/5lWl3G1b4AkFdf4o
	 gOIJpVptkhH+q0BL/jemKwvx81FVxiBQUJW8Yoog8aB3FBMbj9yyGKP+EgVWZPuOHvCOt
	 CGlHjMe/fpUhiObM//lsF/UxKZVkFTgofhocG0PJB0fWOxf0wsqNHkZ59yp0DcDoZ08lK
	 GU40YiAUM08jKIkSQZbMwHWCuiNAFpzEp5K3KzxWfVlWQdBO0ba2QsQ5E7geBu7ZWxAgX
	 2zC4yl7izkBS6iviRFg7L+3lBQGWX9oxbN44b3/hG/PurLpozDMBn0V8P89sJNoJ2bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IsPTFx+l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.31
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010031.outbound.protection.outlook.com [52.101.228.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802F4606A32F;
	Wed,  9 Dec 2026 12:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=IsPTFx+l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g6WBiB1UbymcDeKTuVyZiBi71mBEa+38GU0yXxFMPcWaw9BIIJaZb29xFqm6a3xQ5dSyqnr1YmpPepZpbRuJUC4dqmfav5WMXPvmeG/e3IUgmiIu9P2u9xjmAmztB0Mm1+aZ7QqbCVYzVHde+os33pFjQKgccVq5a4EAcSwSUNGz+1GreaB+jkG/cDIOwoccmkHRgCMXY8XVm/822maQeGzhUn5rAb1r+9/2b/969b+ANhWpz0wrf57YY40j5fs6BQrMD8CWabILsVFnzP+e6w8clmNpW4MMNrDoHkx2NN6QjT9UcSm6u9pUW/sXVcUhNUUh/tMN67DRDi1lNplUSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HpYKqtF69mE5/eookjxy4DXOV4qZ3Qo3GmQmjYZQvuo=;
 b=ZTdyU68/ZZ4izYHSk0bDTr750IT7oa85DTUW54NnYmbxEtb6ugxgXDGqOCh6pkRdfOs2guFj597g0DQ1+8a8l1meADiuQ3kkVX2PFfygrZ5E1es4b0kFRzptSO2NooGn+H61IeZJGh7o223Fm5usM+W8mA78Myep9tKgNQV8Z1aoDkcbKhrIH2DJL6oi7Uee1R/O9i2wV1MxR3CJfSnARJ8sIUN+BLUa8oJJspIvx2lpUekneQ1sIOjxabmexulpFk6ocWggaTzxP1kzUAxPQ9Gs/6V0uJnbPfEEf3E1Nv1wPlAd3zaWT6sumZRQ5lLvBfYUYepC3qxEgU3ECbcu9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HpYKqtF69mE5/eookjxy4DXOV4qZ3Qo3GmQmjYZQvuo=;
 b=IsPTFx+lgzmbIm8RS8aScbuA9APW/JstKQiBgHnm4LrrGTHhoUPX5CfHVfkxwpLvHAk1P89m9L24bdNYNG5cruPBXBgPKPo1BIjcEe5wp5iWcpUrfjdWz2jRHY86/c1okFE4SxvQL0B9qynjauwtd2HQFOj7or9nrzGjzOFYfEI=
Received: from TY4P286CA0064.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:371::13)
 by TYCPR01MB9419.jpnprd01.prod.outlook.com (2603:1096:400:198::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:00:49 +0000
Received: from TYO1EPF00005024.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371:cafe::48) by TY4P286CA0064.outlook.office365.com
 (2603:1096:405:371::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 12:00:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005024.mail.protection.outlook.com (10.167.240.21) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:00:49 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id D15233000247;
	Wed,  9 Dec 2026 21:00:47 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 01/16] counter: rz-mtu3-cnt: disable channel before releasing
Date: Wed,  9 Dec 2026 13:59:24 +0200
Message-ID: <20261209115939.3587933-2-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005024:EE_|TYCPR01MB9419:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 76d5cdee-84d0-40b4-70f6-08df55ec1130
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|82310400026|1800799024|36860700016|11063799006|261021123027099003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cwQ0OqK+d+RgXTG8nR0VY1UTunCufQqATn+vq4qs8XBKuBvMk+mJuRzkuA7CxwtEozw8PG9afvsf+3uw/BaH+yqM8J/lj1nmGc0ktwgm/cOI0SbTLt4oLQg9K0I1rkUKI7UpMytlxyQr8foKRcDJHBp6Z1KTVxhk+fIEF9DlyXi0B8ycMwhuFVxvBB/P85Lp6yocHqN0jhxubtJZ5BwVLB3VoBgjRc8WPNSPcnbXghty1OFyYA2V0SeBk5QDfDzSuhQe/K9NSidYW74go/WKbnjPyMTckOZjNfe+fpfr3+7kssNZs7jvvIXZh1jLSstaG+rtOCWa+bNdsLTXkDWGUfxRsasNZRO8Z1ZCm+CDzjnUKjD1Pdr2v7LXp7ulusI9J91GRu7FtBCOb8bw6mto48gs9Xsjmic8zy6cJSHzaHp9c/prkje0umK9yX6fl50UWe6W9YOAmG4AT42nzv++6f1ICmkR7zjtfHW0Yao0kkO/ZCc9QmhePhvZ5lpOmSH668aP74yBD/RmaHOntcmgAkcmA5beWm68CW0s5Sp/LmczFMOMQv6FaRKJjSCHc2toL/BH88yjt0UP3KPN74mpTZIKKTIFhPU80TDe+wF+QA+jeALoH3jExsbDp3qdC3fdklUygS3VUccxE8XII/yYa6YRGdFXU1iRRi0wz/GUzZLfBrGecO2PZESWEXriuhFRWVG5KUtJTVttUiOaKB+KKA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(36860700016)(11063799006)(261021123027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	i9rUeDQiJ7aIRRo4nF1EUMDvdPCJ7xKIqu7lQk+03jgo6Gv7vYI8vd7ThFYIDEHYCnZFVFqoZ3K2fO9ceuCHoTARDyUZ6JOYF1AXs5LWVkmMspqbQWk70zfqJPYyl0icc45yESUxPbLS1oQ4pYchAxZAd7dz99DHfumZ4cJgKiQsG28iy4hZcltW6gyM57YATEIR/FSvhs/qkmLIQlMlk0z8eCLjfF0BQQTe8Br1/TVeAuzsuZv0BhriySW2L4c2rOHOMg0ugjpvZ0Z62IApvswsYPoS7LZl8KjbtdPXwioyNnig5dfIbYRhHQ2St8k/+2F1bLFZP9XQvCna2itWc8Zgq3fswAJ2ptDoqhBU+zM63sLS82lwYXXo9nWFNL0JFNRTkqRoldzrThiZYcv4yc38u6MD9HJGH4Lg3ncLWJ+3XaJ64GpLiUa9j45WcDiT
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:00:49.8417
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76d5cdee-84d0-40b4-70f6-08df55ec1130
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005024.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9419

Releasing a channel marks it as not busy, allowing other threads to
claim it. With the current logic, it is possible for another thread to
claim the channel before disable is called, since we release the channel
before we disable it, causing the channel to possibly remain disabled
while it should have been enabled.

Disable the channel before releasing it.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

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
index e7fe8bf45164..e9f31cd83e00 100644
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
