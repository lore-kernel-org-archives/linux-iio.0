Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162689;
	b=WOFymdC/czCwXvZLC3KtMHuh82IM/SnGGU6yZPizGizIfVkgzz4cK44RzzGIpvBRQ59P
	 pI+nvSVTG6ye1HOJ1kh/8OB3dunmoaaR0ljVQFe/29Ty6VMfe49QbFPdmKTOTMyvCqzOH
	 zOXzzB4aLZxv+fUZRlnMANnWe/G9Yr47MesqZIFDVF4t72PTVJ8d91h8LYI9bFNeaxjfo
	 lp2dilU9NScrTcBcSPUsrGg2/AZWm84EXBH+1fZGjpcKzLRk2sIQJ+gJzOH6/l+l+hSyJ
	 L+lqBF+1CjE3vVRJdnPvQ0+8vSmfX3J+eRWs/oFKpK97MDGRyQ4aXzzWWQ/v1H0wUHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162689;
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
	bh=bc6+Hx8crevuA5ZC1lbT8joNeTO8XXKNLzb4u3UhM30=;
	b=SheoEI2nhEqz0XGmcsO8XRk0RibEKdUPnw2dM83JpQObr0fC4s4ZUg5Fa9QcNozQXzK0
	 B0weqiJcijEldJ2QJ1d1eFBDJ/peIjI/aC1IBVfn1SaCraUScwz6KvVGIPcw9OtJXQrwM
	 wzbsWne5D0w4APAyx9zoOBb5COdTTmhKnrs4EMzb8ffINsvkdH6L6vtGknzextbEOgZIk
	 2T1G4W8RsYSemjocGpTLDcAin6fPghhlasylD/7DeGDOsx+Tc+7hG5aBiOukUKD64LiXJ
	 583sEHVYKIAx7gcM/sNftVjE/e+O/HDfkQ8fp++7P7nsETWvauj9+Hvg3wQ5KAtS6zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mvQ4OVeB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.69
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011069.outbound.protection.outlook.com [40.107.74.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389B7606A31A;
	Tue,  1 Dec 2026 22:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=mvQ4OVeB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LqC+8QoFUTqIshfBErDeZWuBfvp7EG3DEfJg2p1zcFu9IOQoLZUSuhRYmAvCj4XnFdV5Zyksp02Upkh98PwpCrvPpmrwgSHQw5EoEPN/oSqvkz2ufVQCDrxivolGLe18sP7frx+CQfmHLRutc3UVK+Oil2J7AeOwT1EnHmrN6Iu9CBp/YGw9Q3wAzfONn23IJy++LcvF0/q0HyndssdR2sqWemanas4shRNYoWi2nuCfl6XhdK6HcYhJWBmg34W6hUfpfAkXwZ0cpEWHOOC9f7OeLleUhMmrvr3s46M3UPp++eB8/i1VnnFnMbOoTOjOY5U8pGFu6/8/0ObEF+BAyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bc6+Hx8crevuA5ZC1lbT8joNeTO8XXKNLzb4u3UhM30=;
 b=ACFVGQE2gMdZOxCF0QBDF/64cp6pY0+fP9oCanyyExYCbR0t4nyD/eGYwRp7aTr3ow3EVQQ+KCuJMNOEucxph2l28C52IsHDPfP3PEiYqPHDbNc4FMtCczLmM+PRK+W5hUGIIwkBjWRX/J3G280ZID5QDPz5Xp7XtYhSnRgwdS2eR8VnT8TJcCtCHz3hi3Zon/OhQ767iXdf6Tup0ZEUkbXl5IHkSow+fTRZswk1KYDbXAcAlpF5by88zPlGudV11s1gHMmynQffQsTrX3fBlwOsqLHgcZbuNOxu1CsezjgBOzaRc6RdCbAZQuvy5emzjmtUeVPaBxgeF/wDg0CyXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bc6+Hx8crevuA5ZC1lbT8joNeTO8XXKNLzb4u3UhM30=;
 b=mvQ4OVeB7U2/AE9l1MBYxHEgSsg1U7aYjWPHVfQM8sJp8J/W0aTpJlz2dcWH87NtK/Yp/6SMXXLj/k6h9T2DtD+IyzZ020PVzRnh0cCtLafshD20HwCSKPO++jPdSywpcyON88411eb98zFTJnzmZV4a9ykaB3Q6hKuuDPmAhkg=
Received: from TYCP301CA0010.JPNP301.PROD.OUTLOOK.COM (2603:1096:400:386::13)
 by OSCPR01MB13050.jpnprd01.prod.outlook.com (2603:1096:604:330::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:45 +0000
Received: from TY2PEPF00005623.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:386:cafe::a5) by TYCP301CA0010.outlook.office365.com
 (2603:1096:400:386::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005623.mail.protection.outlook.com (10.167.240.54) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:44 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id C5E8B3000274;
	Wed,  2 Dec 2026 07:04:42 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 13/15] Documentation: ABI: sysfs-bus-counter: deprecate cascade_counts_enable
Date: Wed,  2 Dec 2026 00:02:55 +0200
Message-ID: <20261201220257.647022-14-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005623:EE_|OSCPR01MB13050:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ae94f308-4fb8-42c0-a2b8-08df4ff71ba8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|56012099006|10067099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	2og9ade4BhYoCyzb4H0mFSasReSld+8ZWYEXp/eCmrk/MVFYKUqC2UKMMdrnpygJonN5L9VaIUFNieFzU7kQ2q9HjRPkmuhmjJVQwqolRoVgJ7HhAuq0h2fqrbwpCt6jRyblyP3p5G0X+Br9o97NO7Xm9+sd7Mx7qIeAYATXOR/jyrDmRTFaYUMHqzQ0aRDv1Bk0WKJNYROwD9OqFLr/jqylamBS/JD3vGta531/H+n4WZNUYpc+Chw5B8u2SVjvfYRAhI7qfnPXaK8dMZ70UviM3cgOazWdVqxB42Bb3ULczg+nLro0WkndtLDEarndBeN8XF0c10dIsJEP+nS12/zJd4toqf80nWobyey/WXq9oa/vLvQtEfIe5kSzPbnu0dHX5LFx1yXdFjWCLri2e+QOPcVXAKhl2N8ZmAwp37AQX1MTQcJY8VWSZ8mwgzQlLKdsGWggoycP6pdBIRxrMtm/FWJlZrRSw08PNywLNAC80W+SWQoya/PC7RD3Bi1CtEvcgRmSOFxUu6j+0I1rj/vNnrRbO83aSNu0VXn9Ty5vBD0LpS4T2X2f7YbS+9L+mqukS0WxhH44ZJGvJqFPQKJMSmrbYm8bBeI/y8MUwFee6ElXo8duR/5StgMre/FV1DVm9u8UJPHSQy2NS27y9FCXog4xvITornytEB2i9byyQR/udxzXU7WWbaOoLrR0OBsoSHNGTBppf4ICLOq+Hw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zC/mkpmZ5v7KqNebxAic7eotCcCr72wCxSfKSEL9ezRlmNcPnjUF4FfCepun4B/ukUDx5+aeSfVFrBAfU3sPscYtNI3kl3hoAHMf4Df5j8KD2/DTh7RakwPIOghC7bUhPqM+aInuir/MO70VW5i5pEFpXN7khzEf+hgR14Pdms7AhraiI6q/AMJMcavlLYSrebr+nqKeumZWGNnDS9n0mwvigq6bEat9ydY8MgQLgnbr1tWY2lhf0sBBZ3e0DkkhmYnY7I5TzKiU0lS/64ts+i5qn1hJT/l/RqunerLJpl0j8Jju5RvFEZYgIG2rQ9GpH50evaA8p0fW4QJ5dkn965hFHFBnlrZBjRR/5GgEFizQyAB+UB1XEKYvUFME99MaAghm506VGnN/OjPAFhEbW7EKb3pVg2J0CCA3DJvTWqAurAtBYpOSRLMAJnOto6M4
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:44.8937
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ae94f308-4fb8-42c0-a2b8-08df4ff71ba8
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005623.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB13050

Only the rz-mtu3-cnt driver provides cascade_counts_enable. The driver
now handles count cascading automatically, so writing the attribute
has no effect.

Mark the attribute as deprecated and document its current behavior.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V4:
 * new patch

 Documentation/ABI/testing/sysfs-bus-counter | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-bus-counter b/Documentation/ABI/testing/sysfs-bus-counter
index 3e7eddd8aff3..d0498f4a2e4b 100644
--- a/Documentation/ABI/testing/sysfs-bus-counter
+++ b/Documentation/ABI/testing/sysfs-bus-counter
@@ -2,7 +2,10 @@ What:		/sys/bus/counter/devices/counterX/cascade_counts_enable
 KernelVersion:	6.4
 Contact:	linux-iio@vger.kernel.org
 Description:
-		Indicates the cascading of Counts on Counter X.
+		This attribute is deprecated and has no effect. Reading it
+		returns the last value written. It previously enabled count
+		cascading, which the driver now handles automatically. The
+		attribute is kept for backwards compatibility.
 
 		Valid attribute values are boolean.
 
-- 
2.56.1
