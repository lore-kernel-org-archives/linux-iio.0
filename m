Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162664;
	b=St6mLDKz+7HP6dx0EDoBXwAZwiWDKnYMuh6dbuP2O4f8H8N7TOgcucnsqXhl8Nq8HoiV
	 XyrfNil88Hz/wX+Rnos0R8WG9wxgVAiuydt3fdYeMMX+dW6CXs6pCvFQOKZkBWaYMVoZ8
	 JubdUf+Hicp+/Llyq+TNfyBKKiOzu9yQ770D0EbRpFHXcuRXa3bmltKfS2PFpv6T9+Mrw
	 aOkHAe05PWbTe5NVRTGKWkMLrXYB5pvv/7YQ095SHevqXD/gN9CcgmgoZmDxqbB7MNPis
	 Lpj6TxZp2dGXr9m2aJk6C9sl3iBMZMCL0WbEWMXZehKzWOktKQ5UVC5R7CCXWhtLSMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162664;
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
	bh=jxDnQsFCkDW5RwSUDKpK4ssVHKNau7kXM+5cv316Dnw=;
	b=AJvbBZlr1MuY7w4kxf30Y9v8gY9uJIwJVi62dkN4P7VWBjxQ8v8GtZ96b9zmu1SMG27X
	 f7e/y0H/ApBU0XHI/XnlZtfoDMWCxT91WiUe2WghRj91AtX/tCDL7mDvkEgTheLfwcn4V
	 GV85wTYNIq0HRnRBLLjC+RYRlAo4PJKesLOuNgz750n0Z8kambG5QZJ5yASAQpzTovtY8
	 DGsXLlhOw2D2qx644Yfzc4paYGxxPchJbhl5/efyjAn4da5Kl5gL/bGe3qhmhu+RlSU0T
	 jmoefsGyHfQ7SnTSEnWdDIo/zsQAnXgx40EbTeE3+X9qhblc842I7HrC/4b+CdN9f9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gvYYzlkI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.39
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010039.outbound.protection.outlook.com [52.101.228.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944DD606A323;
	Tue,  1 Dec 2026 22:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944DD606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gvYYzlkI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mUeMHQ1Gl+qzUx966L6bVCPXvHyQxgBZ/mlE+qQBN91rY7Wm7+RL7SwePjmnHpBtFXe6qbUHWEKkR/dhFqFbnQH35AAjdp+sgxw8AXi8z2Yt+FdEqsUzWsyMxLrT1nCvbIlCzL9r0F0hBDsQbChOj+as3WlF3zOlQl1YCOt+D9yLOqgQPNiCHCzepQepFv39Mr7gIa4aBefU2fs/dYEepO94z3YXLxUzc+u3eQqikSR2BIpwIC4maws9yVYCdUK0gyoHVbFmYg7i8E7ZIpwh/fp/SmNQ01xVcyakGkDDmteSj/eS2Sxk0v+grKy3ofFfSfc3TQ2z10LDmaYOpr+iPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jxDnQsFCkDW5RwSUDKpK4ssVHKNau7kXM+5cv316Dnw=;
 b=HtCzw3Ehlk3VES0+28SkrLP8af2ToINikLX4fe3aUC7Zipim6NqWLNsnRVbw/MHdW1q30lxdMoQL2SfkihbPYV5pGp7cmUc+WfrnrSXdThEkZqBSV4QKMexoqOvIl4M5xSovIXkWogSq8my4Ch3hFPuhXaR0+wrvR03GM/igGKxosA+1cMZgq0eHvTV1mwopk43aVB/GmuI95yU34zu0+qYszjyEcXFep0lhUVjnZqIRg/4BIlQPNY8antPRhZNxqZqDOmOxHANhx5cg+iSIT8kKAjXssR3CBkAxUAEfjY/YqBN6mCBnI7Q4P74qQh2oj7cV3pjjsvvUKnrr3VUJiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jxDnQsFCkDW5RwSUDKpK4ssVHKNau7kXM+5cv316Dnw=;
 b=gvYYzlkIQm9cndg8mTCoNFOR4JWAa/xTZ9CDMbvJnhBxT2H0L+FxLBRT+SEzvm/bC7hLo+K+GJvexK1S8DpzotHYZDZ9zCYaiZgl8gDxx9vfyTV5EXDCRB973+RbUHvJhCX/ZMI9cBD1ipmkaHp/nV2Kpis0I4uwmecaP3rDAsk=
Received: from OSTPR01CA0071.jpnprd01.prod.outlook.com (2603:1096:604:21a::8)
 by OS7PR01MB17016.jpnprd01.prod.outlook.com (2603:1096:604:41e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:18 +0000
Received: from OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:21a:cafe::4a) by OSTPR01CA0071.outlook.office365.com
 (2603:1096:604:21a::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS3PEPF0000003D.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:18 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id 43CCD3000274;
	Wed,  2 Dec 2026 07:04:16 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 04/15] counter: rz-mtu3-cnt: read enable value from cache
Date: Wed,  2 Dec 2026 00:02:46 +0200
Message-ID: <20261201220257.647022-5-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS3PEPF0000003D:EE_|OS7PR01MB17016:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: aa7bfb96-c1ec-4b3a-91e3-08df4ff70bb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|11063799006|18002099003|261009223027099003|22082099003|56012099006|10067099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	iq5AmpHtptqtPpydF88FrSUR4AJz7I25E9siV7phfezLbTfsXWvEDV1NRHl2FMOhU+14NpK0iWn8CVVjgsvOpzKpif0hFB/qg0TUN1hH7cto4HNlx5Fxeh6W1UEv++S9bXKcpq4iol4QaygTfMOEFdWbeQYfpdPQ/is6oIshJcmgVcadL76P/NRnT8p93sWCsUp9U0Q2RBtmN9bmEXY8LfoinjkCGAFvI8hyHUaH8CGemm3uu12ClA6ojfySlEHM7+AMBx7f2VC+2sTJsu7jyEuAcH3b4kendLeYPwhImIN6ZjLMZMvZ3yLn+KcK8M/FZdZh1TfFpkR3n2+VxGhSb3GKr75JwYfXXkd9F9tppL6faEoQCJIDZWMe4X/vWP3saOjl5iz6RLyKjQI57Jiwf8hRBLY3kJQ3cIJdyjCs1mdeSTdkqvS/VjgPnlccj4kOWwsK9JX4FWnFp/I03vdk61p5DJ3ZCZqzhnBOnsBnusgnEp8PhjVq1fhJ41RXzOKhti4RCMDX9cgA5uUZP5fm+gKgBsYUJrnSRvYQpqrVI8jd62v45C+yQrDpXsKAX2dfABABAxWulU6xMt7iiwQQjB7eth1Buj3GbG83kxDih1aki9GWXFsoN6m5FBcNJnSiAaejGJKV1xfljPbOgh+J10WDPsxCos2hL96PIjzwf99Z8XTOpYMuQh3XLh/f7/fNlsewQDyCjHXf8Ms0sNvoFA==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(11063799006)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1nTfQLd+PoD2k3MxNc+enS1ivCf4br2As1C2tnD4aUi5nQ7T0uKBS/0kLFpjh7Td6M/dkgcTrQfY/gxmK4kuu8SUhbWCuC4SD5hwP2nq7CsSoc1GdPYVYicuiGMIumr2H+dQW3+xXIa0mEJuLl2E/aooaf0vOFNNl968HquReUnbUougGFBESsiU3/251FIXSNr7h6iunzWw9nFTKVjYPyc/QwoLycUks713yvbsU2aRNTMf44zo5GYNxwEuinIUhY3hukPBW6ERB4ZV+9xd9Xlh0kDQoj7HNpUi28oQeOdt1/T91I5bwiwWBVjsMHIopAyvOZkwPUqlj6A5ZNq1PYs9i2YTTburzOxClvLIPuIgjEWf7HmiLb7U9/tImmWx++LTN9yoTxFBHly5MlbW3uozudz8h9PusGT/VMXo7VoQjCfdRnCQQoE9EHHOfkH3
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:18.0900
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: aa7bfb96-c1ec-4b3a-91e3-08df4ff70bb0
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS3PEPF0000003D.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB17016

Reading the enable value when PWM is in use returns -EINVAL because of
the checks inside rz_mtu3_lock_if_count_is_enabled(). Reading the enable
value should not be an issue even if PWM on that specific MTU channel is
enabled.

There is no need to check whether the underlying MTU3 channel is enabled
when determining whether a count is enabled, as we have a local
count_is_enabled array containing exactly that information, which cannot
be wrong.

Use the information in the local count_is_enabled array and allow
reading it even if PWM is in use.

Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
---

V4:
 * collect Reviewed-by from Biju Das

V3:
 * no changes

V2:
 * no changes

 drivers/counter/rz-mtu3-cnt.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index b1848a0b17e5..db30470215c2 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -469,21 +469,10 @@ static void rz_mtu3_terminate_counter(struct counter_device *counter, int id)
 static int rz_mtu3_count_enable_read(struct counter_device *counter,
 				     struct counter_count *count, u8 *enable)
 {
-	struct rz_mtu3_channel *const ch = rz_mtu3_get_ch(counter, count->id);
-	struct rz_mtu3_channel *const ch1 = rz_mtu3_get_ch(counter, 0);
-	struct rz_mtu3_channel *const ch2 = rz_mtu3_get_ch(counter, 1);
 	struct rz_mtu3_cnt *const priv = counter_priv(counter);
-	int ret;
-
-	ret = rz_mtu3_lock_if_count_is_enabled(ch, priv, count->id);
-	if (ret)
-		return ret;
-
-	if (count->id == RZ_MTU3_32_BIT_CH)
-		*enable = rz_mtu3_is_enabled(ch1) && rz_mtu3_is_enabled(ch2);
-	else
-		*enable = rz_mtu3_is_enabled(ch);
 
+	mutex_lock(&priv->lock);
+	*enable = priv->count_is_enabled[count->id];
 	mutex_unlock(&priv->lock);
 
 	return 0;
-- 
2.56.1
