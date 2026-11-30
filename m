Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034001;
	b=oZQgaNKypMxTL442DIaiTyVh+dHuOc5oB7u+Eg7P1KSLobf3BlAip0B/w8CsrKAdemRF
	 udlO2ZbrzwAi7dxZy/HhuiczFZrCtWtw+L1P9/TduYW0bsgMpIr0GwYxgjY/cTj0tyT/f
	 PVOFmfkBgtRxysKHD1RSag20NVkVLDlv8RcG+6o+FOt7D+ihywsuGpiZ782TgzxCttPAC
	 ErAGwced/+53xa9gNkoqJ5yKxdtGKYdrs7kZFv6LK20FVzVHu0ap4DhvJMvILLg3wg9GV
	 n0c4hZ5YmyXzvpTrcE7zzb2XniiBJHFUghp2Q7ZfyHIcrUxui6wBnPUNh0Ixuqz91Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034001;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=lBLInAf2SuhA+Z7AwIkgkTxURWkKpukjXaGYxwBEOUc=;
	b=Zah/wRdgzW4AtyFHIILPt0G60dVblK4sGow8UExDZgwWeJcx54vIgDOXAC6IGkqxJYAT
	 HN00Wg29Z72F5Q6EmctNvIWB/owGqLb1quZ4HpkD7o9whxlnyffE1K8sEFuXAG/UmW1Ti
	 SaJNDNTCo+NhQwn3MMQydBxWhWvGNlcRO+/r+LIQbV8wAE8W72vS6Hjd8szmMMWu4D0aC
	 hMpldxvz9OE+yD73b0P+p5tc99EphFW6v9DoVQtG2cojg8YIMlIHYB46pXML05aZppr19
	 S0YaqxIGjf15USpQ69/+9NP5QKdQbEEzBJ4JbhH4NFgOKEpmz22Zat/FdXVAXxfznjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ECFhYjHq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.13
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012013.outbound.protection.outlook.com [52.101.43.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B41B606A329;
	Mon, 30 Nov 2026 10:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B41B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ECFhYjHq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AMdx+Ug9YeN3HUvqrjdzUfvYLL2xgrhvV80qtKPMKjvJ1Nxuz9pNbR98uJkd13jCTUhIFftYaw1YhTJWbqtKqtB49lAMb39bXZVtLTQaYxR+uVfCb7u+G3GNJN+PbXvLkzqTMH1MMMWKh/RSzqJXJGZ3I+0TmGMnyJY20VMxIRARgxAUrYGk3oGWGpl5SqhycSaBG7HuCTqOyQ/QSt0w3+/vSGun+vyUh1ELDS7dvk2yOdlQbPfP1wl/sj95w8nPhLg7Emi9JrtWAdUmm4b3CcifBhbeYDZTtCVAWT2xNRC9mvjLmRkO19Gs5ZjFBOXEIM4BM5LNhp9yk3ckSudViw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lBLInAf2SuhA+Z7AwIkgkTxURWkKpukjXaGYxwBEOUc=;
 b=yCEIICjuvvBO+Aq7rma3FqZGHiXw0qW9xWPMHSMNeeVl3OoKIhmrZYf74cyb6X3lb8PS2x9ZoWeitxuYyDzHtQ31/xrdkwevqPO55RFzccOTkJDRtmMoK7hu+p0st0g56XoiH5g1+CKw+W8revOyDiU5BsLGhYfmGYei6S5Pnr1b7Irujq5LSF2AXOc7S508kLVHye2U9lurtIC97FA+tNCr/MmzMNKR2NCBF6zpmqJjCig7gm3tfqf8Q+Pa4TVG5JlPj6ZYt5wKAzh9DQg8KMS9EnZ4Ow+KMQr2WplKOsCnZvtk6horwoiXE0QBM9NF5OXoLF+004YRl2kDFwOgZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lBLInAf2SuhA+Z7AwIkgkTxURWkKpukjXaGYxwBEOUc=;
 b=ECFhYjHqPATXDgKg8wuls6+UGwqk0UKZF5j09QxaBHQ8TWyPwNOrfa3QYmHAlcPPiodmWh/77gxVjVbLLkKQhFmPBg3WWLOdPemCzYlB1U2UQHg7/WkAcnh79nB3J799x3w1bzbUlW/0juPr02p5GjACMxRErl9CdZ+Wx/9O96g=
Received: from PH8PR02CA0043.namprd02.prod.outlook.com (2603:10b6:510:2da::12)
 by CY8PR12MB7217.namprd12.prod.outlook.com (2603:10b6:930:5b::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:19:55 +0000
Received: from SJ5PEPF00000205.namprd05.prod.outlook.com
 (2603:10b6:510:2da:cafe::43) by PH8PR02CA0043.outlook.office365.com
 (2603:10b6:510:2da::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:19:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF00000205.mail.protection.outlook.com (10.167.244.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:19:55 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:19:53 -0600
Received: from xhdakumarma40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 04:19:50 -0600
From: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: <linux-iio@vger.kernel.org>, David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Michal Simek <michal.simek@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>, Prasanna Kumar T S M
	<ptsm@linux.microsoft.com>, <linux-kernel@vger.kernel.org>, <git@amd.com>,
	<amitrkcian2002@gmail.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>
Subject: [PATCH v2 1/3] iio: adc: versal-sysmon: fix race in interrupt teardown
Date: Mon, 30 Nov 2026 15:49:35 +0530
Message-ID: <20261130101937.1022383-2-amit.kumar-mahapatra@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com>
References: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com>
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000205:EE_|CY8PR12MB7217:EE_
X-MS-Office365-Filtering-Correlation-Id: e6cb2b70-3762-4a45-8360-08df4ecb7a91
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|1800799024|22082099003|18002099003|5023799004|11063799006|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|261009221227099003|261022105027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	qqSPFg7EsP3IqkdZshEHRPcK2PFMtwbHq+sI2Uv18MxSYuAnN27Shc1McjdfTGs+onHdH2Jlkhzah4jCBZowdp1F8JQZT/Jafj+xkkyszSksLD7Qui9IQlhuXGsWLbrpREvbNn2540MFrkqrA5GaHySWzyauo+eQ3YkE1UVI6Q3DVO10Lqk/vOlSoqVhddykXHRsDWVnP6zrT8MwKHXEXJbSVDtNgZOsADLjD5TSadSy2BEB1DDumUx092wp9aeiOPiPrzEULgMrU31GkFDvyE0T16YpU8GKkei/Fq0+V87g0BSQxmobI2EfhVO8Nf2j6rrc3VWe6ggGyfpXsFgVWxUGYD7whNadYbrEiOopUjnLeUtRc417JLn52n+onrcWwHbarRv0qskDfYJCEo+AhryHCUSAC4QL0vAC5BCnVf5uItrO1w2m9pkAxlSw9/GbL/kldFkrZh3bzR3Sl0MqVLlvsOVDnx7EWWCUuOEu7XdKBrziH/+MJjj2BNhCZfvoXrcMG04+nw7DYaiNf0Kv5a23wB0nPDkMgBuzQUHXwVDKF9+TrUsJ430O26CP+avhXqmFNXADxf7XZl1iP/iRRLmvLMPPlhQp6X6LhVyscYDvVqSlKeQnhd99RvFsUHRMgYh7Udeyrx4UDHxcH+QWsPNVqAHvVxDvr692R5HIuBcYUuanF1F5QZzLwGj6M6X67L7bIjHwAkb7ODdjkEnBfg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(22082099003)(18002099003)(5023799004)(11063799006)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261022105027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wYemaxID6trYWwK2YFCvH/c6LIuWCDsIRj47T4BcV/j6UwD9eKeLqfApAOqqhNKh3LAmZgMhk1NFxjZ99CKmPvuStKj/Zdyv/Rlq2r+Fe03uWQkNISFR0emRX0oRbFM0dp1/SqnIo3q8K4Mv3XbIiR5AZ8B6OZ1o04EWsK463jBH2+/mlPaC2WgoI0BqItVG72GH6g4ymp3Ymq2GCFa6Fd4J1DREO5kFd/ViiesUtSKvyolMoJcuzdfszgrzuMBBSaiYUYVkG7u9rxTGT1RMTQR69mxcBTYRJW4+6LlYF4EL1LUo3PTVLqGWfRyB5SJu8WnZNAbZ3Qi3zuIjONbIkMC4GgZLQu+mwVzcrjzBkOq7j8ltMc2SGTbwYMcrl3PMpEGsnNgKvvWHGFKJeHBAguCWqO1Gpbu83sUl7v2dfXEVKOY+E4t4vr/oMhdNx4wZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:19:55.0877
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e6cb2b70-3762-4a45-8360-08df4ecb7a91
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF00000205.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7217

sysmon_disable_interrupts() masks all interrupts, then clears masked_temp
under irq_lock and cancels the unmask worker. A worker that runs between
the mask write and the locked section still sees the old masked_temp and
can re-enable an alarm through IER. If that alarm fires, the handler
queues the worker again after cancel_delayed_work_sync() has returned.
On unbind this action runs before devm releases the IRQ, so the queued
work can run after the devm-allocated iio_dev that embeds it has been
freed.

Mask all interrupts and clear masked_temp in the same irq_lock section,
and only then cancel the worker. A worker that runs afterwards has
nothing to unmask, and a handler finds every source masked and returns
IRQ_NONE without queueing work. Make sysmon_unmask_temp() return early
when nothing is masked, so that the worker does not touch IER once
teardown has cleared masked_temp.

Fixes: c7f7eb10638f ("iio: adc: versal-sysmon: add threshold event support")
Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
---
Changes in v2:
- Drop disable_irq() and the stored IRQ number. Mask all interrupts and
  clear masked_temp under irq_lock before cancelling the worker (Jonathan)
- Return early from sysmon_unmask_temp() when nothing is masked (Jonathan)
- Drop Prasanna's Reviewed-by, as the fix has changed

 drivers/iio/adc/versal-sysmon-core.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/versal-sysmon-core.c b/drivers/iio/adc/versal-sysmon-core.c
index 1b55d343982e..a7ff65075d7d 100644
--- a/drivers/iio/adc/versal-sysmon-core.c
+++ b/drivers/iio/adc/versal-sysmon-core.c
@@ -712,6 +712,9 @@ static void sysmon_unmask_temp(struct sysmon *sysmon, unsigned int isr)
 	unsigned int status;
 	u32 ier;
 
+	if (!sysmon->masked_temp)
+		return;
+
 	status = isr & SYSMON_TEMP_INTR_MASK;
 
 	ier = ~status & sysmon->masked_temp;
@@ -781,10 +784,10 @@ static void sysmon_disable_interrupts(void *data)
 {
 	struct sysmon *sysmon = data;
 
-	regmap_write(sysmon->regmap, SYSMON_IDR, SYSMON_INTR_ALL_MASK);
-
-	scoped_guard(spinlock_irq, &sysmon->irq_lock)
+	scoped_guard(spinlock_irq, &sysmon->irq_lock) {
+		regmap_write(sysmon->regmap, SYSMON_IDR, SYSMON_INTR_ALL_MASK);
 		sysmon->masked_temp = 0;
+	}
 
 	cancel_delayed_work_sync(&sysmon->sysmon_unmask_work);
 }
-- 
2.44.4

