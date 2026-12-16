Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431451;
	b=va9HIGzG+A0oJsZfBQtKP2dILKDN8moQp43uTg1XqpvqvawnT/oo4PIDmauWTZNw9O/d
	 SfsAQ0k7SUG3e0z/AAp1njDrwVlx3NHhxn1yLSCYr4Ehto3LENZsSfxvyRab/U98v2fP6
	 sEBsjtXKyifeZGmrThVQNA0WtEn6bsKXB+iOsZnmjyXdYLraP/c9yich4fmYZYvD01kEG
	 9hs3pHBegOC+PKZ0rzuUmNjJUfxZJW3mLiL08E+wzN+ehomq8KYXf2HbCgGerSk1cK+aY
	 i08JLV4i+zte3CI7jfXMha0JvkPQnNET/3Tks94IMigROVi9DN+RO37k24dPquYaDLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431451;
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
	bh=F9Iq3+WvApPxAVfCmTK6FgvSftcUWl4paLceic/qWmw=;
	b=wJdxZO9d7L5TEYoBYS9cwFF6n7CIn3VLQa0dnJhvvv8LY5/zzZdTEPJ+Fujov6aXXuYv
	 Y03oid77a265JfdjfB0ufTlZw7ye3h9OB///faROGmtUVwFM0e0/n9sdahsLRvKejC6I1
	 KcL42U3WN87Qd7iP75pOvAOkTdsnhf4RVWkTxGmsxYxzR53a2arK/5gtEEV8SYjcY+swj
	 /wcT8JAO65xseVvtkGZfdbY+jhr8WBlMHAImJBS/FyEUKcDryvWy6HcA4K0YcqNutrW+k
	 vEJRnvCfzCf2PFlcdhnJrW0CzW8TZ7dxP91pjc6kdw+L1KId05ctfpPBPgOPRPFaGbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=auamudnB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.59
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010059.outbound.protection.outlook.com [52.101.229.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF1E606A320;
	Wed, 16 Dec 2026 14:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FF1E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=auamudnB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t78vQbTvnoJrGA2GPfSOVjYFo2F2CqMXxWfNKn63z2+e3R3dOum3wwgJ8WmLY9sa59YTqIksOU3gfqNnWLQamjhzpXRB30owu5IAnnKL3F6zIHBblE8onPQX6AEly8qMMPXcZHEK5Zu63OLkxTcPqvLCF80jkUc6LhDlmTi07KC3x3i6oXTwGaXz7+LXU2LQFQa/tKhmKKqdkm39xF6ZG7G7xLtRSSh4DEaQ0yQ2d2F/FQ1CGUHWZVdTcD03BcZeif4MgLo8Mfam5aOUoag12oGGJT/ibmCuzlb0RFEyFs1oA39GFWdpHEnQ25A2zCNNad2zqrl9KLvx36jygp3X7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F9Iq3+WvApPxAVfCmTK6FgvSftcUWl4paLceic/qWmw=;
 b=xq93dwF6GzDOR6GMmCkOsC1gj9ZQCSiiAGQ6oS7HHTd+kL/fuFbDFofN5dlL9bY+1SaKE5JGjgeBgUF2IGNsnHvBynqxxn4qpqOTMTV6rdJEapKWcQz7orHURz/OC5CxcC+lP5EM5vmauOORV5zbXZl7i3scEiZsFDhisdaI41U7XYoSSsWBFpR7xDoreFzrZsZcgit8ULGAbugFJS8jWbFtJ4Ou4dLx9eWpvexFX/xm/fNVdSwkW2PVfnZWeePpV4r7wsaA5rgQoHXCUv/xi+6UI3xrAkqojo40tmA4dCXvRQvMihvX5KrxZ8V8A0CdgSmBQnlWNhEd0jnLZOmvjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F9Iq3+WvApPxAVfCmTK6FgvSftcUWl4paLceic/qWmw=;
 b=auamudnBmWct7CVxXR9G6jSFhW24eDISVO4nhypCU2lRa2Sd9wIebDN7vMkriiPbl5fe/xCuyVjhhD2M8sX9fFjrNF1sfPeF4OLd9fhvxLMN/F57jZ0CzxKAZaj+93ZVPFyFRJHv/GUXuZ9Q8atSbIlcobqKy32INbUgTHgqzB0=
Received: from OSTPR01CA0039.jpnprd01.prod.outlook.com (2603:1096:604:21b::14)
 by OS3PR01MB8684.jpnprd01.prod.outlook.com (2603:1096:604:154::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Wed, 16 Dec
 2026 14:30:45 +0000
Received: from OS1PEPF0000D215.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:21b:cafe::7c) by OSTPR01CA0039.outlook.office365.com
 (2603:1096:604:21b::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 14:30:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D215.mail.protection.outlook.com (10.167.240.22) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 14:30:44 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.51])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 47563300024B;
	Wed, 16 Dec 2026 23:30:40 +0900 (JST)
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
Subject: [PATCH 1/4] dt-bindings: timer: renesas,rz-mtu3: Document RZ/G3L SoC
Date: Wed, 16 Dec 2026 14:30:31 +0000
Message-ID: <20261216143034.135345-2-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D215:EE_|OS3PR01MB8684:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 35b7fecf-217f-454c-28a1-08df5b812b83
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|7416014|56012099006|11063799006|921020|18002099003|22082099003|261026121527099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	t5hnU+7htAWjAdBuefC67ixhuJLuVw6VsZ1Z28Vz/OZapVKpHUPrfwuhQ9Sk99kmVlvOmJ3ufb0n0cVuXLD9qXt43WEc4niJOP36bFsh4TtUDdc62mErWMEH771oUu0cEMJlo7n3QqH97N2AG6rulZh2u0ZAG4N6XGNYN7jEp61lkVXxXukyHFDvrVeYhQMAQ+uuRR9Sw9MOkIfPisIRpMv2Er6l18KUBx3eHx/Y5ay0G2CQheqJM5B0289LmyGI5faCAx5+y/2mjfGkyvDazK9eU1kevcpDxbn+7TiFTYM16K8dGz/1ZdeC0O8OkI3rV6x7wMtd14ja87T0Geg1uyOZj4eZzpKZFqaxKM6MgewKp8TY5LnMzxXXbLFC3HVIDTh3ioidGUvwwicuK3tdUiQRcwTUPWRUm9nuwLwLLiZ0sQcqTGr46z6vExH8iaeQZc+14HJCJlFwdd14AmOJogTZP4T6b1+kjfIcCB5rWvSvZ+cOjHm2BD609fyBXjfbFcJkHLV+GOKlSM9vEsOwu6W/R/mZpaC/DncvnaPb1OOrhQTZi6/fXM0+arhQpxWAWTEwL/E/tH6xUSmoTvhumBepy2B0n1hNNh6EYi1ciwoZ0hJkiXzDPW0xeZN3wkQ0TPOKl/UuoB9PMaHDWz+akstO/WROcZHoO9cLZvuv/JQEVRHGuJZWxQJ4svzobx2Eu6P+ysdIYW2oY2nujLrcXR7Qhhj2/wIxoh739jALQpOBQ3Kc7RRJmsYC1jMpcWEx
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(11063799006)(921020)(18002099003)(22082099003)(261026121527099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kpY1aY7xFxsTVRx36lgHQG9T9cb9102KA7q8Vofj15uIzn23v4Yeh4KDNS3yoloec/nkYF270Dr6E+vqx6NyaCTB8DhlFXceHN4AWnk7x45Uf88IuhKjnvNAGQF7jaQ5o2Malo7rI8BN0Qffi4+nZHIxAm65CREcbBe3+N8DOuHkEzOzUZKgnF4YQ8nI8G8mEHC9C4A2ugLALNLreLGYrExNoIELg697TNfsRbY00Oe2eBQ3n88tbNw97HlBdHCy2VppHLiDyhE9k9cey2U6nYQs3F6qXIOmRyJMmn+yM8Cx7/QfUKT8wHjT5snSu4T1XMrbgkrSsqGfBhNgcLhRS5mUIsvT8Bb98cpuaPZSRCoz8xYvhj0iF7wRMrjdRQd5xXvNaFBjz4oWxYZmOUW7JdPiuZvCPnAePqxblrIvmZ+o8yJTK0mHzBK+tHs7HgN8
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:30:44.8187
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 35b7fecf-217f-454c-28a1-08df5b812b83
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D215.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB8684

Document the MTU3a block found on the Renesas RZ/G3L SoC. It has the
same channels, registers and interrupt sources as RZ/G2L, so the fallback
compatible "renesas,rz-mtu3" is used and no driver changes are needed.

Unlike on RZ/G2L, the ICU selects whether each MTU3a interrupt
reaches its GIC SPI, outside this block. 29 of the 43 SPIs are
shared with GPT.

Like on RZ/G2L, the MTU3a block has a reset line, so make the resets
property required.

Signed-off-by: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
---
Patch 3/4 lists the GIC SPIs directly and keeps the reset ICU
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

