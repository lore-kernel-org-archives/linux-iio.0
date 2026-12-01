Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162668;
	b=5ViRrDqvC6ELxIGYgtDO+foTMOBYqp/kVReVD891NK2GoZaRq/ma5tSwB05BPQoPhXQS
	 TAMmluEGkqYeRqNbZtWjGClRQbDiGA9tS1vbAuX0l7BpgQ6ZCdMxJ/XG8iOA3eCDesnkC
	 v229u96jyzcD38teRmpFx89XiJ0N/e9mOcfSyPzBBl6R7150Accv4kXTeIfFda5EfvB+F
	 lAj7KhlwpavUpOsHZZYX6z4wys18BnZPfSwNoj5inKE/IkYYAxUuSpTGNqxcon7fJmXDl
	 I3iyDOCscPZXZzP9Ef9EmE0wSdfv0lAayEhmo964wzEsg6n1ukTNrssxMysZG3t2A/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162668;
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
	bh=JkmmqvTFKIBz9omRsJzaJoGOGHS+Z1oqWMP4iDgCk3A=;
	b=SzY4H9tc8QRBPsfMdYim5p1nqbd3rJITZllG4W8/f59SafvyowXmQVGa29QyeVwRB/DO
	 e08HJ7q4j75HxtdkzcOvymUgX1v0P2VTzjytmb24esUXPeja+rvkkvYvvPR5EO3EpIZ17
	 vO9yeHdOdNlMUFt81lH54rLL5J1yYYKj3j+/Jsbs1eBxHIP1bm2b95ROOtpDPfdkr54eF
	 mDJtCj8oMlvhoiBOcQLOnYN4ta+nKmx/7AAAW6LmQdTtCbF2OcUZ7xIV2pgqHHWASnfTL
	 Zxk4YjjdZmMyMN0Kb/qrZnGWrIQDHIzMjcVrcQMcBvWOg/eTxl+kQFtLsJPtO7OyNtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=J8H6yfTB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.50
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011050.outbound.protection.outlook.com [52.101.125.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE519606A31A;
	Tue,  1 Dec 2026 22:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE519606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=J8H6yfTB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hhyYsSIjIc/ASxigZooogiXF8Mx0/y2qJ29h+7SaNjqE2QUfIoCr4u6XoFoJKM0iz/8Bco2FM/OY/Qt3gUeZmaodsxpgjZZ30PQ/zvRIR1DJ31HsX+0k1Gxo3tYtCAHN18h6Wit7zPL1/LdJbFRFIJ8Kpay0vr49ZEidOz58oHzFeKssMnHSViUStS8epzokd1dShLzWqoG9PWc665WQtdvqZaHqhtk9loNtKM0llgS0JSTcJLq4yU6/WdWFvsL3bZShtyi9lRu3pECXNj4D+mT/j920Jp+MOGheuVFJtbV6Rd/Nv76zl8MZUdX/qfyouxwTTYSaodPIsFRyl+l9vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JkmmqvTFKIBz9omRsJzaJoGOGHS+Z1oqWMP4iDgCk3A=;
 b=kbszJSDXWtY9c7cyJZRT7CyYpvsLbxWx0aukMn1uJf15QvOelo3oVrJv5H6fBSRbrduusYaYlKWldU/sOD8v1rn3Jm67+rQWs8dFzvlHJ1OLHkGA2GfCJmD0KMlK+Uc5MKZovwe2JWpaHRNajVhXxd5VwGGRsFiRpBYJVFAIZ2ZPkjylXZhOU5T/H//viLWQBg4Vlw/BaZJezpZ43YG3FiF3Za3RhzOaisuwEPKMnWTrdHp8CAknQzMsIP9z8dFv1IUKmW/UgOWWyf1Si/ZpPBgwr2i35P8+VmfDFMrbDz/IuJPXlnCD0VeF9L9lURohtP9KG7CeJzWjzy382nIwEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JkmmqvTFKIBz9omRsJzaJoGOGHS+Z1oqWMP4iDgCk3A=;
 b=J8H6yfTBFsQplzX8eIOpz+UBwUUVZad+UszNhQPDxHcZsW/JzKe6K2MI+e/sCAJG65zdAD6xIdBXCPe0n97BgGdyVTnXJkLF27cXhJkzbesEY9VMQ+B/nNGqVQoUdwBpKX35l6CSfm7GazP8NkqGVo7CfiWYIH66FhE/ucYgvdg=
Received: from TYCP286CA0082.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:2b3::6)
 by TYRPR01MB14211.jpnprd01.prod.outlook.com (2603:1096:405:21d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:20 +0000
Received: from TY1PEPF00046B4F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b3:cafe::79) by TYCP286CA0082.outlook.office365.com
 (2603:1096:400:2b3::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:20 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4F.mail.protection.outlook.com (10.167.253.39) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:20 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 0D09D3000274;
	Wed,  2 Dec 2026 07:04:18 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 05/15] counter: rz-mtu3-cnt: disable channel before releasing
Date: Wed,  2 Dec 2026 00:02:47 +0200
Message-ID: <20261201220257.647022-6-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4F:EE_|TYRPR01MB14211:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 67221fc1-42ac-4d89-b258-08df4ff70d4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|261028144727099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	W18YTZaVbJw5TKbAmeYKchCT6Ns8iuyo6YllPKRa85PGlbDh3DKj3NVspQiUaDuS9GCymIEQBl1bPUnNBnhc3PA7Q2ddKZk0y8XTfRZOKn4JR0ZvEzVYvonTSg0p+DttGHeLt8CS+2WsqKpW/anm+2UEIKYuYUIpdGj8ftUtYiPMXXwokMoXAN/Z0TxakfJrjD5mGbaLW2JAFmyH8DCsBJ67ldPBnTLyLTIWJBfgnuih1LpEUKIytlpUJotUcjzpbZtLwHXtJ1r9N+PwstYPhfnu0E0gh2DH9GuUYSVSutY/pjxef09qy+EQVeffc3bFIjbb8Tk231dkXIZnfwJvBjZt+n65fOt4bygM+GaVHDDFZ+xkOFyQXinxvSY+QMo9HBg8Mo4oXqf4MKb+kk40enTadZgqqmvPiPAZN3lD/O/2wJcWnfA9hLcLEuxuX2dqzhHHko0lfx1dySYa9NGxX1ic3X1kOVwEngDYpA4IdRAjdZJQHPv1BGIAzcmGTdhzUM/sdjYbv0LKvXrvGSupOtmZWP7m8XM2R/J3R5QvV+DXPuXGxNIfpqW/ctDMwm76F2/7KVHlCIQLKCiR7eMSw+JD5UZXYtS1UmqXuWR/TQ3QyedC//tHOMYRnM1HBeOQQYAvQAhNWBNcAn096wypGJtfaS41uyJ2n6yd4CI/C8JjNvFEjaF+CfKfAI+ercpD6HB6qaw53TdRZNCd1yQb0Q==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3gJkXQhVKDFCVbO8c8DK1J10/jPYDPRB32hRAIVH+kadeDZGYtLmQK1LwWmA5j4fYWUvw05HklsMDDcLhYexXUkSyAsyXi86hgWrnlAKR5/ys6NaYwdpVCqI3IvBJl5xlwLYgWrzenKAzF8oJdi1b/ylsZ1z1dgLzf3z4gIavUPdKyGTQsTIqfCe6aulJSYpe909KTkPWFG9olBbri72Yt4JAs1rjS9bFMsDX78LvTHOxo55HzILOeTejyAWwm5fcDFpXXmaITIuXxIVqoDoOGPIhK4WqxqhwZj4Cuys5d+9n7NILaoCw2fxrF9RXfzTUlp7dO0gQTM8PgHi6ItyCwf0a+Eh0cRcWFRCFCb4RuyfjUjkMeTMq0R4widmDiLuHrHsWtS2R8qHuadkyr6ChLs57mIBC42VYcj3OphCH/gp9vt1HJWI8xctzNmkOOW1
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:20.7910
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 67221fc1-42ac-4d89-b258-08df4ff70d4a
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB14211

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

V4:
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index db30470215c2..23dbca3b5cfb 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -456,13 +456,13 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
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
