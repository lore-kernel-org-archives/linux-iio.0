Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928536;
	b=sjqeZnMKB0ydC+8z9TenqnsH+b1n4jbdMSaiFCnO2ja43GpPZTb6gJj4GIMMkkCcjH+w
	 +4pm1J4qZJWT9yU9Jt4JIzaDN/qWFyXaVO65N9Souk9CfhvGaMfn9PpfojFOzvC7wEEiR
	 WnanFqWwX1dpPTxvNCTz7y4kYQ3gx+SNx3MS2wYB7RapX6csQhrzmEyBvFeslEeuRXncQ
	 YKKrO3F2hU9CxMyHZvqxJDrUX74dK4JO2dPe9yQcZf9U5SauDzZirO1wcZgUwNOw7nf2N
	 5yQQoUcrSjNJJDdnLnJS9JTW3XXB0lycwflV/e89y58vcXgECqxjaUHk3LxKxk9MYag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928536;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=96UQ+RaYydQ8Hy+FO6D40NCxK7yhG05V/8xFqvZWFSs=;
	b=rG5EcTD46l5uuHeSb14f39PLCFbmBFgcd6wnzErRgwB1dmBbrqTnlXmFDbC2ERQS9Qzm
	 JxpIFTn/jYsds6hN2e2bzuHElCAfh5hQVptE1u4l2csJN16L+Kah8Opz3ESdJkIXlMRDY
	 J15IZatMwUxe8OQZFi0KaV9Qt/X2495M9IWShSdD3TWL6Irt2a6azgBmtrkf10/ea5mUI
	 tfVxHzbPyyWVW8mM1I3ENdewb+16/RheyluC5JC3HNWYEkP1qcwtM+TTJBm4xAe1j9ESz
	 3m37OnpoEMRFk3WXOMI+LoWLpXM3gzYpVmJsLLWeAQrlFlFwD0bcMcZtTEF5Yqihqrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PQ6R4Csy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.33
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011033.outbound.protection.outlook.com [52.101.125.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A2AC606A339;
	Tue, 22 Dec 2026 08:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A2AC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=PQ6R4Csy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LuvY1D2fpjtHcxReXkz8yMQysZX3pi+Koz14OG7B+sSWDgsWbPvLLXlipMAvKCxY3S5ccvgfIK5ghAMjiiLKEozGQPsBqmf6+HWx2cCllLuvRckQatE/glSqGgqR++3dhwlIskoTPnlZZE0MMQgQslFHBjGYjQLXunPAvBGMRXMYKpNJjQ/zDBrFdD0ai7heelzfseCyCcRW9KJdYPzdftq0+X4oJ40pl+YxKYZotz8CX1HjhWec1pAWxlFWeXD7DnG0Xg3aZ2Y+J36Fi6jWLKn+FEnhsGlJRqfoLwycJNkFuKZrrVhcPVFxqP1vGRjGvRaa660Yyc/g+IkxFTKviQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=96UQ+RaYydQ8Hy+FO6D40NCxK7yhG05V/8xFqvZWFSs=;
 b=j1/rtZmhHDrOn7UIeJIhF4HLzfOiTph+w/m+w5u1ap30+vnOW0FqfLO2i5388aQs2HY4PIKpanqJLtDPpOKbPAo0/vjEb2YdfvomOm5+Mx4MCvKlLcD0jxQ7cdFQhZlkAHSYLOkLc6+adb/wdI8x3JMOtujfwcOtXDX1/c5Av/7Nrl0cezG53Jyxs3S9DAzldU82HBk7aGE+fYEcp8BE8t3e7ccjw1bFQ6Mj4/uZr877whtkY97H0hQbMZ9Gb2Oz7o0C+bKo+NcX/7LUMJXhYLToqnhjnocQn9hUiEDh9o7cco3jIOhankwRptFOMfsBbmca/HN0fSdhoXNkxEKtzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=96UQ+RaYydQ8Hy+FO6D40NCxK7yhG05V/8xFqvZWFSs=;
 b=PQ6R4CsymsWN0m54CH9PKHbUVe8skr3CMI1pq4EbjZ3J3wCsaW+nze6JsKlyol8DKZaQwexMn6FEcqF8wCzGjclnaQJMrnvc9HNqodoeYKXyp6WvuYb5RBypVFw8rRu9F9KwLmQEFIBlQpMJ1Mx4Yxw1qf5D6pK5byALNFWlrBw=
Received: from TY6P286CA0029.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:3b7::19)
 by OS9PR01MB15638.jpnprd01.prod.outlook.com (2603:1096:604:3bc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:35:26 +0000
Received: from TYO1EPF00005025.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7:cafe::77) by TY6P286CA0029.outlook.office365.com
 (2603:1096:405:3b7::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Tue, 22
 Dec 2026 08:35:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005025.mail.protection.outlook.com (10.167.240.22) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 22 Dec 2026 08:35:26 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.81])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 08CF23000241;
	Tue, 22 Dec 2026 17:35:21 +0900 (JST)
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
Subject: [PATCH v2 1/3] dt-bindings: timer: renesas,rz-mtu3: Document RZ/G3L SoC
Date: Tue, 22 Dec 2026 08:35:14 +0000
Message-ID: <20261222083516.148366-2-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222083516.148366-1-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261222083516.148366-1-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005025:EE_|OS9PR01MB15638:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a3345be8-bce7-4b6a-de5f-08df60068705
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|23010399003|36860700016|376014|7416014|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	HXaYUryvvixxz4hZcUAoBb2Bsg+WwvEvfn3wpWCOzXwfDoUih+X3CtIaMipdbI+MpAsSE+OcCOIkDmF+aGMeqo8lZfUW6e9dg7F9kdg8w7DzL+r4tvkKov2OM13/b2Vlii9fyBUaxIBhX6EloZ+TFUZz+vpW/Kx7Jb3VxbZXBp/ug3x2oUBJRlBhXz2SUytIKrPgtI2+iFJC1gNQnN67cs07VELVZmSIljGZrUHNUXR/FEzDQd5jLDFNHujOs+VRh8HhagbL/RoywSjdX4U5VHGvsvh1DV7QfUT49HUjNaiHVBnW3xJi2vfffq4Q/B3hEZDUij/vIW1J4puamWNSWCjbXrKhXFAu/oAQLe51l3A5MBBkjiTzjZXHeL8AgluKS+jMkVycZ93hZUN4y+O0xPwpCVbu4JShH4b6WmsljBBF8PG96pr2z3N6Glphvr0FK/YrJMEwcRoEd+S6Q5FefMgkrDZ2keU4LtJBt8cQCibETS7qxnGHxaYNEbSfxjgx4XqVaLSi3j+3sWZTenRSpgVMz6lILo/e2ykxXp2dYyqYg9Xk6pbZg3GGxQZ0/LrM7OT446/wCGF615811wsKYw0X1lVnmsDkRq6WuUjf2aj/nJtNwHIurb2pKBw5XVd2k9tjsAbecWXNNOgP1Qc0J0w4XvD4NiZEKBGr/qxYnVguy1TJIfRbTlVaG0XOswTRsGNvz5DtKj1OmjdEs046sg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(23010399003)(36860700016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iyQVIqmz0wQmDQSvwj3gW1kAvSHNlMPOjxOOqY8EMWmHzwTG4GSkYADtNPhQ5MR9GZe8N+crVVYea/8rMrqu5hhWXXkZtMbbunnL0lWCGA+exnTSbK5y/NJyqXYZOurbbGbl6jrHeZZyN/2PrNdiTqFtuHLAt9izjvlbfOwJlJCEzKi+GGxcu3yZb0Sckr0OQPuy3N9N/EFy8byXd9FiaqcsiDV7lwfeCoV3d8SgWDtvdJIU3YCzqnHxz2a5KYLZ41ih9ZHWv+5z0PFDV+00a3Ljg8ASkxpWNqg0lqJqs3v300ZSolasclkwh/XqeNrhElgnjBgmVJx6uJzXX3jTr6n4+pfjeuO6R/5FCo2VP6eJMI7/WdOmxx1ZfxdM0RsJzrDhMZFi5NLjXc5yYcrkL6m8DcqjHfB3bpqfgyaASb4NrTT8Wn4DFfxH09qZBvUc
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:35:26.0764
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3345be8-bce7-4b6a-de5f-08df60068705
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005025.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB15638

Document the MTU3a block found on the Renesas RZ/G3L SoC. It has the
same channels, registers and interrupt sources as RZ/G2L, so the fallback
compatible "renesas,rz-mtu3" is used and no driver changes are needed.

Unlike on RZ/G2L, the ICU selects whether each MTU3a interrupt
reaches its GIC SPI, outside this block. 29 of the 43 SPIs are
shared with GPT.

Like on RZ/G2L, the MTU3a block has a reset line, so make the resets
property required.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
Patch 2/3 lists the GIC SPIs directly and keeps the reset ICU
selection, as the PWM and counter drivers use no interrupts.

 Documentation/devicetree/bindings/timer/renesas,rz-mtu3.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/renesas,rz-mtu3.yaml b/Documentation/devicetree/bindings/timer/renesas,rz-mtu3.yaml
index ecff2912d812..4a7194bbc1bc 100644
--- a/Documentation/devicetree/bindings/timer/renesas,rz-mtu3.yaml
+++ b/Documentation/devicetree/bindings/timer/renesas,rz-mtu3.yaml
@@ -112,6 +112,7 @@ properties:
           - renesas,r9a07g043-mtu3  # RZ/{G2UL,Five}
           - renesas,r9a07g044-mtu3  # RZ/G2{L,LC}
           - renesas,r9a07g054-mtu3  # RZ/V2L
+          - renesas,r9a08g046-mtu3  # RZ/G3L
           - renesas,r9a09g077-mtu3  # RZ/T2H
           - renesas,r9a09g087-mtu3  # RZ/N2H
       - const: renesas,rz-mtu3
@@ -243,6 +244,7 @@ allOf:
               - renesas,r9a07g043-mtu3
               - renesas,r9a07g044-mtu3
               - renesas,r9a07g054-mtu3
+              - renesas,r9a08g046-mtu3
     then:
       required:
         - resets
-- 
2.53.0

