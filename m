Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344303;
	b=XcaYez6ol0AeF/JSlnGKPzk6HQ6aX9Iu9gDtktxs4xw94v2Mga9/NPOhx1aiDTYHOYxX
	 xv767tblcQuGUphZZDTlmvdHtRfZmJXYRbnfvA2vTVRmrDxuELpH7Qxc0BAYeWAWnEh94
	 BtGMAGQrGaYrswZQD+TWoQgc1pDfZkAgUk2ZpkAcLdO9V0/j58Mw/YNywoiq+A5Ir19jM
	 C6Vss5PfUwtvvoGkNAxAerybJzdfQO63WBHnhmg+GBM9/9afhv0g0CYsQcr1ufXZSYGEd
	 7/3pnlc89RtFCMCCQVG8StFlQUJfg8JQlDlih4qi4lU3ltYBcR4QGruwVQyrIykzGSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344303;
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
	bh=sBGy2TAOhYajZ1m9MJkaonwGEWI8HfFvbAnnpybR+Do=;
	b=kEwsClUST14POZAZkmqrPGNknqX90N/upwg+7CMaMW5H0ZCE0HeTW8wGuCDY5+plTLw7
	 WNL6sqMZBh4Z3pnb19wQlM7lCCjYiBevh6ciIvD4S1atgopGoylWIVCZnXh2iJiGUQ9md
	 GXSbIbDr0G5xjY93d7+iFdq4zNV/wu4EZE5ZibCu5jMgsNcDAYzIIY96/+QugGJJ2TX7L
	 BSxcfiblU8/IbmWn7R2TxgFQjxG1lYLVW+oSbEDvWWDSgmT8OlB9heO1q9On2X7TxxvFp
	 JCd/23+4Bvh/7BkTxOIVfPNEzndB/ejGFxzEmDkgolsUYUCCUjG3sGmc+xV4Kc5TTRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jaqqj1J6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.59
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011059.outbound.protection.outlook.com [40.107.74.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEDA606A31F;
	Tue, 15 Dec 2026 14:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DEDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=jaqqj1J6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Eb0KIOxFK0yEexZ7WTfnsWCwQv7+PGXe46zhVhuTVDywtBSD1lyG7ejxYK54Zfgj+wSxx+LtK0VFIR5po5LumlmMI+yZSD/qKfP78cbZet5uxdsUqfXXegJpCVUi1K0nZEWqhdjHgxhW/4CEKvcAPJdkGzvPLtSb4dHy3d493HlqdrxBC30uiSQ4zfZlVMnevOdXVUOwuzhOLexjbRbQrSlFxb2KiDtglDabozaJeczbdBgX1u8u7kdoqD51CQM2RBlJGiAPkFLD6V5e40EgIMntSjQsuQm2ayeWUBVnQe6/w94cQe+5FHb1k3czNPPNMw6biLRORAGXTFB70nrFXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sBGy2TAOhYajZ1m9MJkaonwGEWI8HfFvbAnnpybR+Do=;
 b=fgQ4wo7csdy6KuyE7RWj2lF2G4ufA0mH5rhETp5XNpRaULsLrQMfbXlzdXkUn/2QXPf2GvKHHs7DVJ6B4pl954f9NGMqyX4zsM4yQ34OcmPyOFJBma6H9XziZzbV1vqpBaamyvqQP5Jw6C1OsAuDtQK36nO6E3GpzN7yPxTnBmAP07gY0NRXoEARYa/h8erKhFPD7JX0KA8PiMqvysdnyfq57N84o1eVhkFtPqS6D2re6FwQ4Q7Koqw+L6SS9vELTeL4U4V5LIfsCruD/04Flq0McBl1w0Ze9c+C6rT7knl12ykuZfRgdCv1yTB2PHoKHbnPZ8T4ivzc4fGGykIdOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sBGy2TAOhYajZ1m9MJkaonwGEWI8HfFvbAnnpybR+Do=;
 b=jaqqj1J6RUSz1dyAg4wCioyTK/r3b4mJvRG7SxesBTK7fzD0t+i18x/fCoqxdvCtFenvLF9XZ6oYIPVfo7DEd6XcdwhIJ4VMkWTcO0Cq7cq7OP/4E1jONjVhwLRp83J7Oubr6tdApHU4E+hEhetw6HJ037Ume40+N1vNmyNPGQg=
Received: from OS3P301CA0054.JPNP301.PROD.OUTLOOK.COM (2603:1096:604:21c::13)
 by OS3PR01MB7898.jpnprd01.prod.outlook.com (2603:1096:604:177::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:18:19 +0000
Received: from OS1PEPF0000D214.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:21c:cafe::5) by OS3P301CA0054.outlook.office365.com
 (2603:1096:604:21c::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D214.mail.protection.outlook.com (10.167.240.21) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:18 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 8C58630002B7;
	Tue, 15 Dec 2026 23:18:16 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 02/19] counter: rz-mtu3-cnt: resume device before reading TMDR3
Date: Tue, 15 Dec 2026 16:16:38 +0200
Message-ID: <20261215141655.768327-3-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D214:EE_|OS3PR01MB7898:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 358be186-ee99-415e-b6d1-08df5ab6447e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|30052699003|82310400026|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	vbvmpih2m6pTsrjA5+5+jkhuW4Cmbh4ntI+m5qETY1nEB+czFhgFxlmmC7H+z7dh33xzuU8K14OxoBXdyY0XHeTZGSLXspTP3SkNMVrkZuT/FmWTCXiow/xMsCwSMqNxvhDxpqwIW3HorKZmBQlE7EJU30fv2SlzB1EFDUdW0HgQbKBFMhCB5WPNGtYhX8P/nGFixtCtmo8lBjTlp2k8IHvX5NYnSTfTMRQRJh40zB+BitNbIsBkBIEKPHo4x1t3n/Cvy5zU9q3VLJntizoC5lsl8o6shBYcUNh/24jMt9S4OW95FASoYaFzXPnM/NHzARo6+eXXmnp8Is8bnTPWFTCnhxm41mv96lbkPqmW7VVwpDoA+4p+5pQ1/rHpfELlHQHv3LIAYKD2OUe18qpj12pThPvqLrg+SrHxQcP+6OZeU7sKB+bexlbPDC8LlNVDPseTax+GDHht4FfLupCrnX+NTXbwfKccAQyTSGgLKs5Mhe92chdQLsFmlbqfUipL6uRQo/yzzb5ksTGjmfdgG4RecGdezHGW839wqa/xeUOd0mrYzX2EOebk4qKZY/e927c4Hdv8NL56FKuV55901AIOfuEeFnpJ37S/pAAX33Od9aFsYujLBpK2rOJRy+X8zMqchcN4EaWpbfrN6gvkzj/HxPWb+QcZbiMvF1E8ERPewyD7jMg7sAxi/kN3WGtV4+HaWXGH4BS5uTdmMFV/+w==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(30052699003)(82310400026)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fk/0kG45FMi1DasVVWyjwoeTUih0Q6T3X2Wefhr7nippc+fbgega/pToEDFbsZZMUXgA9t8R1DZld4r9MWIzuv6I/kKByyKHe+bW30tGninKHCBoXgaepOWrJEtTvsnN7dmBwEBxjwNaCujTEYb/+8CJmhtRYxjXKVOwrKryagX4xaOVhgpxOO4DSRpReIfSed88zUE59w2pm0U5VxAbvRyWAEE0DY4potX1+UY5ydUWfiZjGLX2rfcK2ePtmy3PUaRObLWsdjI44+LGL95BkAEoa4Ff7OXrAhq6iWUXvCm9H/P3uaCEMusNZ/p52N5foGs2TqiEq0c788G2i9a/zqpOOsaPprSJ9Dbf5ZDE88+aP0DsVSGkJZkujAPAOIYDRsPxIQmIqa/lDt+0DumZFvUHJ/7aIx3tnXWinZLPs3iDU/T/47dyVyfxftTgqJpb
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:18.8965
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 358be186-ee99-415e-b6d1-08df5ab6447e
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D214.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB7898

rz_mtu3_action_read() reads TMDR3 without holding a runtime PM
reference. It only works by chance, because the preceding call to
rz_mtu3_count_function_read_helper() resumes the device and its
asynchronous pm_runtime_put() has not suspended it yet.

Hold a runtime PM reference while reading TMDR3.

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Cc: stable@vger.kernel.org
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
---

V6:
 * new patch

 drivers/counter/rz-mtu3-cnt.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/counter/rz-mtu3-cnt.c b/drivers/counter/rz-mtu3-cnt.c
index a3501ebecaa4..3b9c0926ac2b 100644
--- a/drivers/counter/rz-mtu3-cnt.c
+++ b/drivers/counter/rz-mtu3-cnt.c
@@ -645,7 +645,14 @@ static int rz_mtu3_action_read(struct counter_device *counter,
 	*action = COUNTER_SYNAPSE_ACTION_NONE;
 
 	if (count->id != RZ_MTU3_16_BIT_MTU1_CH) {
+		ret = pm_runtime_resume_and_get(counter->parent);
+		if (ret) {
+			mutex_unlock(&priv->lock);
+			return ret;
+		}
+
 		tmdr = rz_mtu3_shared_reg_read(priv->ch, RZ_MTU3_TMDR3);
+		pm_runtime_put(counter->parent);
 		mtclkc_mtclkd = test_bit(RZ_MTU3_TMDR3_PHCKSEL, &tmdr);
 		if ((mtclkc_mtclkd && is_signal_ab) ||
 		    (!mtclkc_mtclkd && !is_signal_ab)) {
-- 
2.56.1
