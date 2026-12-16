Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431444;
	b=2jRF52AsG2EpraxjHx4Ys196nNzPjngDn2nM2SfunnFxthUHfWWY5Jyl1OFAAG9eDxOg
	 8jP5zk5YzzfD9/1Ju/qMcUzeCpN7+/yklu5YMGcj+FeejiBNqMlGMovKAYtn7iLYveb72
	 sDvHMQFVcCYJZhVrvVkVN0XQyMZwBhB6lJgyYHZKPBt29mSIq4H1oTzslrjxi3MLwsBCV
	 jmfuaNv7j4Ec3xnQQsi4JmWCOGxlZ3rFfY/DFIgaaU9ynJOMaswzWkbqjZ3+iUF3cd9eq
	 Q1AwD8tA/q+rZx3cuauS2ltScjW48DLj90KQuW5lojMwekLbe+6p365ht+DAbXX0Hpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431444;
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
	bh=+qTJl9f1nFAnVO2A3k1VyQ2lUHlRAfr5g79rq26eo5Q=;
	b=mFeFqdFJL0RQ6tpf+aejLhXWLTMsvtlP07YUhtGV54P8ttZGZEliWzMbSFRop3UZ/2TT
	 bxYJ26n9GqekKxM2joFqHL6KrCHgXwbuLM5A4+rVyEuSSztREYZ5ZetUDqrb+s4pjbZ1N
	 764DgFKjyUaw+7Y4/JEuHgHNNXnWaCHx/pN4Un353sOdcD62yOfRLUGKMqG/SDlzSm/2/
	 l/mfeyE2dhOA3uTqcX8JjPoQHLjFf41XbI8Jt59S9CZE3YKn3hz4JwBaJK1kYLvJ8BMZ/
	 EG5q7nG2cokB2SwKxa97jIpbill2fyZNfj/RA2bdtEVpztgI130UQW1rENe3iw+XjyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FZbBALlY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.56
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010056.outbound.protection.outlook.com [52.101.228.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB56606A31D;
	Wed, 16 Dec 2026 14:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=FZbBALlY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A95X/mYEhWdDeUBUt4fRzyDJ0twC0y2Ogf5Yg0gFH41HVVhFO4KGtSQ+kFhT8BvtN4xq4szFysKomJ8b4GhS7AXPdsCsLC4FjzxDHxfmUKyHBsbcvjrs3WSohiS6txoVxLIwgWicAlVBLtA1zr0zgLpJZus0/ibiA0BilqmGDsQ/97HRDNK5W4JxIVP0QXXnauBfp7tGfPNiZsP/P9oejSJlEU6JVwO+3Ai//q4xMV2inTTNFiOVEhH8jZpECU+zRepPIicq0clfQ2BHxVQx2EoP+RxIid4hW+iEUQJZruajNh9pSYW4DvtxvQ2pY3/AdHWytJ92ppwMXgsZs0DtTw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+qTJl9f1nFAnVO2A3k1VyQ2lUHlRAfr5g79rq26eo5Q=;
 b=ScwKI/q6mQ0pxfnNeqf47symO3Ea9ItjDi+eeix1KRXUriTo38RWMBZ5Q0oX3wMeMLwluLVfJ2220gWO7kJLwLSS+QeXYG+gLO1VAeSPmkQ8m9SDNeE5q/X/dJ944TfxO+PjJjGKINIJEjPS2OwAZELjW+bjGBCEZq4yWLz6Em55Yrl0xrIgaHzEjgTIh4RjfHZBZ55N3yFym49oTKbb81z8RPQntM1a8Sf6BZnVSktvmlDJW5boCy6gedfm0x0Hbr91zu/ahr8vD9QozO7e7Qiy5HOCRCli0fATFk7CMbWL9W5k6WUMXKD90W2gBBHDWUeP7O4f1tYfqDnnBwYNPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+qTJl9f1nFAnVO2A3k1VyQ2lUHlRAfr5g79rq26eo5Q=;
 b=FZbBALlYwn4oz/UNoVqxX4u53plHEFZP9IQugfeMAaN2amegnE3z1znL1fcNeDBWslVc2qYCej0WDRj9xOkhCNZYryHmCPSU+sEtJVArOFWbUVzcsySIoUiREoFEheK9MCjGwuPx0sg5Qc73kq+3otygdiaXSkw1h5He3Acj9dY=
Received: from TY4P286CA0078.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:36d::19)
 by OS3PR01MB8715.jpnprd01.prod.outlook.com (2603:1096:604:153::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 14:30:39 +0000
Received: from TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36d:cafe::5b) by TY4P286CA0078.outlook.office365.com
 (2603:1096:405:36d::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 14:30:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD9.mail.protection.outlook.com (10.167.240.38) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 14:30:39 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.51])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 5656A300024B;
	Wed, 16 Dec 2026 23:30:35 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: biju.das.jz@bp.renesas.com,
	daniel.lezcano@kernel.org,
	tglx@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] Add MTU3a support for RZ/G3L
Date: Wed, 16 Dec 2026 14:30:30 +0000
Message-ID: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD9:EE_|OS3PR01MB8715:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: ed793b0b-170e-4c14-083a-08df5b81288b
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|1800799024|36860700016|376014|7416014|18002099003|921020|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|56012099006|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Z5gECotHlv1gi+4djxhzwmnzsZK0lFFLP1Eecqlgvq33Gt+n7EkQ/t8PgyewqYX3BtABv5+TlEeCUFy5TPTC8ydXWQ2sFB5+vXXdhIJAV/hBmuzNO7uI7SP654lC+tvhHSLTqdlcLkdlEjFjTwX0CTPQg9IJm1wQutDgkgO2Izl72uhi5BJQpiT1AmS6/DD6sLxm1SZI4ojJ9zs/Bi0+rLdAvdYAuQ9O1SLv73CF5iWpklhA2gd4EBbrSYnfFnBcbifh5CqzEpf4UD5qc5h7N3TCgBL6qqakbJV5WBF3VtkUCTkUMHM2DAxUnjbHYQ9T1qg2xEQ8fjqf+4lAoRRQ8KFRH8mFD1Kfw59ym4y+HfbcgsiPRk5WlyDynJliJuocfvZDXye9Zsm78LpgS4I065/x2KbgfdrzxVq2NYcBJwSpoT6qA57sIJz/FttoTDIxko2KUGBlM9LgOseEdpoOVY1Stp7eII9SXYKiWCI3cs7UbUzAaDj9tAfroEwi6FNvlSF5gnmLy4YzSa4yu7ksxsRmS833LWUKfJymm2jweFei6DnfLcgPH3V6MgAaYa001k1/4vb7H1aWlZM5GgnCaF/O5UFJgGdZhWdlS3JrtPhy35uYZZ+W8IZKsSvknUc9yauCLDg1fFEZMv1Wx3H3rasyr0zP2WLfYWa8sK22tJWO1hDBjwNPap5Xmgp0/aP992bXsN2ra2QpHGWYlFlu9sCVpLesC1638LOMPNcxTe93iX5Co4hJRsw75Io5ZUHq
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(1800799024)(36860700016)(376014)(7416014)(18002099003)(921020)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006)(261009221227099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	le7RXKW4VaRe2ZG7DdHhgXABu96fmRY8LpvNiCsI+5bDzA8q3NWWIAy/J79+rBdGlu5TAmfZIMj/Sx2OM37xRUCaRHV3xTSj+fwKKkGYSSxLPWzu99JUV9Hk9Px/e9zFob9mNa4ydFotG0i/2GsXh3RRLkyZJgaUf5G6Y1EzEnrLDmk5016Pq1Xh3XCVElUTqpeLh6lr8YF+EMsydM4pnrmtHqNN2AdzZPn2Fm8b+pUrm2Amk/SD0594xnK02hBw2+01AIdn6wsNy6xSB1v9b1kumvDGG5vmmJ5Jna7VEh6uC3/Ovig6210DVKl+DA1HbdMRpy4pdO7IVEY7JKJTnMmn71dBM+DB7LWlt6QYXXxWdk+6hTvF3M6jBWuYDt778S6+nV7auAsRmVTNfVLUQ9aWRw/IIkxR7Kx6iMmK3Siw+3Yu95ljVoSXI5AAJkDf
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:30:39.8253
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ed793b0b-170e-4c14-083a-08df5b81288b
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD9.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB8715

Hi,

This series adds MTU3a support for RZ/G3L: the binding, the clock and
reset, the SoC DT node, and optional PMOD pins on the SMARC EVK. The
MTU3a block is the same as on RZ/G2L, so no RZ/G3L specific driver change
is needed. The board part is off by default (PMOD_MTU3 = 0).

On RZ/G3L, the ICU INTPMSEL registers select whether each MTU3a interrupt
reaches its GIC SPI, and 29 of the 43 SPIs are shared with GPT. None of
the MTU3a interrupts reach the GIC at reset. The PWM and counter drivers
use no interrupts, so this series lists the GIC SPIs directly and keeps
the reset selection.

Tested on RZ/G3L SMARC EVK with PMOD_MTU3 = 1, on next-20261210.

Thanks,
Ramesh

Ramesh Shanmugasundaram (4):
  dt-bindings: timer: renesas,rz-mtu3: Document RZ/G3L SoC
  clk: renesas: r9a08g046: Add MTU3a clock and reset
  arm64: dts: renesas: r9a08g046: Add MTU3a node
  arm64: dts: renesas: r9a08g046l48-smarc: Enable MTU3a on PMOD

 .../bindings/timer/renesas,rz-mtu3.yaml       |  2 +
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi    | 69 +++++++++++++++++++
 .../boot/dts/renesas/r9a08g046l48-smarc.dts   | 32 +++++++++
 drivers/clk/renesas/r9a08g046-cpg.c           |  3 +
 4 files changed, 106 insertions(+)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0

