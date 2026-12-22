Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928527;
	b=2KBxG5hInHo24PCiBLpgvPkr9wnrv/SP0nH7hGSH9paASPM6KTacqXbKSrf40KnrMb6m
	 yuAEdfeYA9wZWHSYx7QELXVC3rcsbaa6bFMR4BFSVvCCI/0DRmlld/Xrwg7yKx/om7fKZ
	 ugM7/ZobkWoOOR20bD2vE8RNZINvZ4Nrj4alusIY9FPExJM7/AxPnR+h3aNYKqDzwqOjw
	 FnfZSmyGlVg4OiW1uf4dnyUaLbiwzD50esJviemkhcL4AzvHQACXOwlg4QGDlSy5+Jzjs
	 lj6xhLfNHdiFGSbWtAlq7+yD9f1pJgZB6/2usTTaAfCT+u4vWVCVQceBmS4vqGZILPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928527;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1bAeCLXvmscTDRbmIct9Rat2nhobJTdr8m2XQb1hpkw=;
	b=QV/Qv72FxqbM8oKCcFBOXS0W0t+QeFNm60+9wFl4mDhN6aXFeOxHzMS6zmzrMke5kRDb
	 jT8BhAJS+dxdTnEoy6pdSjwK33YzVOyy1XLJpdxuGUf/JAOB9XNARJeFhUm9S1jsVUZaW
	 tVFXG4JCR1rU4RWK3TAic1z66Nd1qAQcK0Dhw6VYKEReAl3gnN6aNmgPZUzVK/z2qWBJe
	 apHi6mdyBNitWGJ4nu0mlg5LE+B+oqiiFb7Cb0gW3OERMbdS5+RQPJY4UgTzSZwNEopfI
	 eqwDP1dVH3QBlXMrgrJsCACs3kWkF9NbLHqavuYqZn9/wgRb93n5lsPPGFT4mBuxkbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EpbeF0bB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.59
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010059.outbound.protection.outlook.com [52.101.229.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B61D606A337;
	Tue, 22 Dec 2026 08:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B61D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EpbeF0bB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t1KkBXbtRDCWbB0jKikde9XunzWTKogPY+gV/zX5qhup5t2RXdZ2t0ukW6KOYZSwDfSolFMZ+JgyeDuU12/ADnaCqltfdwljCTCxHKggFre5xDI/jY18vjWvEVegavC90WnCSjyx37yMPni5Ebv2u+rp+Lga9Hww/H0Hq86ha3tyBaLyM0CDLGlIBD9Fw20gvQLPHaX2cuAeaLpIGE26Wj4N2nodQ7IjywH2UfwGFXOZGveDIKnxEtp3p5Z919VgQlX6wwxQID5yjS9HA9P383RhRuFQD9EiDe3ZjtXcRFKNHweKprPm3INQKHilvRnH8utG3LMa+PbAdyAqjV51kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1bAeCLXvmscTDRbmIct9Rat2nhobJTdr8m2XQb1hpkw=;
 b=Eq5cbxjo1tk1YH2KlGDTgoNAu9H0cxUdhgoVinAyL5uNNaH2SqlQUZwUKUHfRzSCqOeLG8VPXpRFhoJ83YTJpN5jWlx23HxmqTTeqIcEmN3cQ1xI4GJZm2AFGVwKrj7T6adFNTSI8ViiMnUtG8nOuw/X20JMxpyE23UHRQKOyper5dbdktmVwq+eI7z5hNj1wwB7E68phU0p/pSuXO77fDPoAhipOKe269op1JaK2+fQrwg0rSnteMwX4KDVURt74lx9YBnWyZtxTkC3zl3EzxoikDLDyQHyd+mw5Vzh1KaS6DtRp57CY4gx1fyP7QnGWCq+KfKnD8LVKcPEGE8lAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1bAeCLXvmscTDRbmIct9Rat2nhobJTdr8m2XQb1hpkw=;
 b=EpbeF0bBs+2hORdfhc03IYlHfcuoe85+QLsg4NOjfVsxCwASq5XoQcxMKkBnPXJDA3ZhcM8GT0dtlyz0kVkzrJye3gv4eH9sCYfKZzVTU9DhI1WXe50qHAEKllyLgB0WdY1P+mSA+6OEmjp3Ycdx3YbTElLMRviS4Ue5AjI1wfs=
Received: from TYCP301CA0001.JPNP301.PROD.OUTLOOK.COM (2603:1096:400:386::19)
 by TYYPR01MB12940.jpnprd01.prod.outlook.com (2603:1096:405:15b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:35:21 +0000
Received: from TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:386:cafe::7b) by TYCP301CA0001.outlook.office365.com
 (2603:1096:400:386::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 08:35:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY2PEPF00005622.mail.protection.outlook.com (10.167.240.53) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13
 via Frontend Transport; Tue, 22 Dec 2026 08:35:21 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.81])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 0E1063000241;
	Tue, 22 Dec 2026 17:35:17 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: geert+renesas@glider.be,
	magnus.damm@gmail.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	biju.das.jz@bp.renesas.com,
	daniel.lezcano@kernel.org,
	tglx@kernel.org
Cc: cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] Add MTU3a support for RZ/G3L
Date: Tue, 22 Dec 2026 08:35:13 +0000
Message-ID: <20261222083516.148366-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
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
X-MS-TrafficTypeDiagnostic: TY2PEPF00005622:EE_|TYYPR01MB12940:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 636ccd92-4ef5-4bb5-96a0-08df6006845a
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|7416014|36860700016|376014|23010399003|11063799006|56012099006|260925022911599003|18002099003|260925021911599003|260925021311599003|10067099003|261009223027099003|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	VbecGv7NB0NgLpx+QkPke09IiS47xgX87a24St2c9yB8ErH+vD9SxNs/eAQE9tqVyiDauLCzsBIhqaXXB787N9q3ZoAt9S8euGzmrhb3J6wWGBFa3Yg2bd+JBwqc80SiLgqAQ+PTcugfBme3Yh/rPPgPLjLVaWf+2bhzt3rODV0yP666P+YrOjvcQP3US12ToXOaTEXS1Uz2dpvnGBQQ9oXYA8/qCeWy/KhDPgBIErnOF5y94abTA4FfyHmt1+rvvdD2713CHeOdeQGeMX54337GY9s5xFatZyn4uY9OefsJPQLLSWnDLrXFeTBCivAuAMoMvLI41b2YbZL+vVKAyGeMowLaRLNH2F1XaV+x8F7rZ/l/hhcYIH7Kfo8E1LQlxYuxxrShteBHnBBeIXtREdOMO9aoYXSL9Svnl36zAwKEyRFXHa4kP6Vqtw3S7azENozbfRusQA1nlCV6Gpqk5Q43grdYO9ern39Gg+gqbGZcM71s5hqZGBLpN7rdH8nB2TruJVPeOnJy9aAnpRnXIq/3Us9ZmjYNgtdHzw9VtiaQrRF6eYXp64+9sIMtcpluMwqgZ4Tm9zVdzkNhk2IWL1UNRaQLhOumIGpv030hxKga0F0bchLumc+/0DH/APhK2JDU33z9IE+5llibQFtRjVPOHZWBCMrM7l6S7IU9Aew=
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(7416014)(36860700016)(376014)(23010399003)(11063799006)(56012099006)(260925022911599003)(18002099003)(260925021911599003)(260925021311599003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7XkygRkHCoeycP0T95nmGNAAo1fuv2C1MKXOm7uOlAQQ8nvpovbJUqgyUCgTFhYadxr3X6dBohxKFsG5K5Eds0Qcb8CikZ1XTSt0AF8lwT59nJ6OArRB+HSecUZaRlKWUJO7c+JMFdXDFgasVr8xxzcEjJY58ltaJSn+tPKBflDpfWJ0FcQu8QS/jfGu+7kVHzXUOpkJnogI8xsE8Pec0RwBJWYEs8bOqbkHgFhuyI3LgKkLZEYWMfgnI96W7Ko9yjmaPxRWBFqP3GiG1+QIdpPfNfcZU4FUvrk3ng+ftbqdk1G4qu4wsPLMlNstkJ7JJ5OzIYZuOc3+05fIUAvuzD5Y0bxMeLSnvsbZqussOWhqkZJKrKSpaM1R39rUcH8N00EFHyO/QHWniFnk9otYHS7B+L8fc8Pw8FHInFZ3sko0wQGHr58+ApshTClUye80
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:35:21.5994
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 636ccd92-4ef5-4bb5-96a0-08df6006845a
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY2PEPF00005622.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB12940

Hi,

This series adds MTU3a support for RZ/G3L: the binding, the SoC DT node,
and optional PMOD pins on the SMARC EVK. The MTU3a block is the same as on
RZ/G2L, so no RZ/G3L specific driver change is needed. The board part is
off by default (PMOD_MTU3 = 0).

The clock and reset patch (v1 2/4) is not included, as Geert will queue it
in renesas-clk. The MTU3a node needs it to probe. It is listed below as
the prerequisite patch.

On RZ/G3L, the ICU INTPMSEL registers select whether each MTU3a interrupt
reaches its GIC SPI, and 29 of the 43 SPIs are shared with GPT. None of
the MTU3a interrupts reach the GIC at reset. The PWM and counter drivers
use no interrupts, so this series lists the GIC SPIs directly and keeps
the reset selection.

Tested on RZ/G3L SMARC EVK with PMOD_MTU3 = 1, on next-20261221.

v1->v2:
 - Rebased on next-20261221.
 - Dropped v1 patch 2/4, to be queued in renesas-clk (Geert).
 - Collected Acked-by and Reviewed-by tags.
 - PATCH 3/3: Added the SW_GPIO_PMOD switch macro, its description in
   renesas-smarc2.dtsi, and a check for it with PMOD_MTU3 (Geert).
 - PATCH 3/3: Set power-source to 1.8 V for the MTU3a pins (Sashiko).

v1: https://lore.kernel.org/r/20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com

Thanks,
Ramesh

Ramesh Shanmugasundaram (3):
  dt-bindings: timer: renesas,rz-mtu3: Document RZ/G3L SoC
  arm64: dts: renesas: r9a08g046: Add MTU3a node
  arm64: dts: renesas: r9a08g046l48-smarc: Enable MTU3a on PMOD

 .../bindings/timer/renesas,rz-mtu3.yaml       |  2 +
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi    | 69 +++++++++++++++++++
 .../boot/dts/renesas/r9a08g046l48-smarc.dts   | 39 +++++++++++
 .../boot/dts/renesas/renesas-smarc2.dtsi      |  7 ++
 4 files changed, 117 insertions(+)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
prerequisite-patch-id: 0e11c00f225e22cf2284ab3e209dfe3bfa3e9ce1
-- 
2.53.0

