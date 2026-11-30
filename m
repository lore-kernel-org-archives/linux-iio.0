Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796033996;
	b=GVCOOYq98zQinzsUwTI1+VePpNVubOzJ/TKUDNXV32aUumRgqG+meQO7q17NLxzLRdD0
	 1UnBcDiwAOm8mX4YoZvRk+NFMpzBUlnmY2sVSvem6LYq35oukJ+ru2OTiFuha3UfxDw0B
	 ItkZpQdaniZuwCqV75hkxYtA8+ngwwo4cjBUlabTustZGAkGHiXz5cGVP7P0m9zH+gkkO
	 MjYDrIBfKFQKmV7MWggjTic7ZPYQGWLXOIRQEqhjXvaAvdrlvr9Y8+9hMnkXvv+dpfrj3
	 SkZjpO8MrEYoVYZooG2lrVfRpzmWi4vSIxCRR5p7ZccdocqYFn+P2qJ2ywF7EFAGClA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033996;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=RHfObZhNQlX57nuDNNjSPy7eDNC/mGcm1Uof+7kZswk=;
	b=P8TkoUNvO+88zpt2BXc4BsKkZQiz+j7LNLVdoy8IDK8W/iifspz5IO+m83ryUiUcxhuz
	 Q/JKYfqp9Cfb5cEoG9PdRhO5Dzi0DWX0/kmjAyifwxDz8mzQYBBKyDHeYxgvWsiQmUR0a
	 H01xnWJ4d2I1einXWCxl8cLVdoFoH/r08k+x6DlLvBhumjRD0O3VkRTTows1Tm6hBL/4q
	 hlN3QyXLA8B2P54YgPotrbuq2S73dk+X0NzKVt9wRsDF6xwfOo+pkt9qp+xzbB5vWSn2y
	 PJ4JY0laykWzoIbxYWSPQ6dGsHqM8zrfsVY7qDzWfCYqIimCqXl906KbNC3B4sQX26A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M4PJpqhW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.8
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013008.outbound.protection.outlook.com [40.107.201.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E43606A31C;
	Mon, 30 Nov 2026 10:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E43606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M4PJpqhW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FL/Pf3F8EqQ99/osyiV7T6eF/HqmIMBpNf77qgVT1ckrtjlEFcRbMnlqF02I4jhqDN9yuhXLv2aSuJ+6aXEvCxn8nUlal/66YwRz20Lm881Lye/GgpHKXcSr4vCMvYp2CSRXO673CgyIw/WDDTEnCwbK2565DKqrLfZiwjJ6rMiOaBlqcxEip8zrXzSYxBqGIelDZ2p1ZYZZ14Dyu3iQh11iRbIknPrKy+ZsbbyGlM0XbapD1GrKr/CPI6nU6wwKIBVVHkDIubgWt6lqEeBFtFGP3mBvnkmEmfvxcO/gF26nRCEOve3wuXwIRXOn4iFUkp4siFjoKCQf/VM9Kk+l4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RHfObZhNQlX57nuDNNjSPy7eDNC/mGcm1Uof+7kZswk=;
 b=lQeqRthyIw5S84jc5rEg1QLxyeS3KtKp/wHX+i7fBJVqwBRfsukcM72JIefetVdsf3w6da2vsc4sfHf5FIQsw6EkWLLnMeYy/Zh61KaTDrizX1O6hHRrZIBhZljJA5miTfTuw+8T45dVSAdEEV/0l/AE01Tgsid/HTgBvbKYBV9wjS6498GUX2Va/jgEKDyeTvTXVQ+a0MnwcA5JOMqhEMIrbnuab+G310VaHx3mV/rJsPRgE2SbzW8z0WXstP4VHTL1iskRDunlWHo9Xzn7/pCLcsNDeVrRTPH2r1PgIr2jdlfPAUzxvFa6maSwdY+sM58SANp1kppQ05RpN+SzpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RHfObZhNQlX57nuDNNjSPy7eDNC/mGcm1Uof+7kZswk=;
 b=M4PJpqhWO0k5BMwHDn446zSSRLGYgQeyHtOU3y4IRd0zZoX9piKZIlMdfE0RB0yo7HxPhMzHmYsFxG0nRhWKk1rYajDGR/UJfnCVjVqkRLFOgvAkkRga8UPrJZdpCla8gBrjXB/4aiD6g0edXHnIs44aRaoReXe3iFbVFEdxAkM=
Received: from MW4PR04CA0355.namprd04.prod.outlook.com (2603:10b6:303:8a::30)
 by DS0PR12MB9059.namprd12.prod.outlook.com (2603:10b6:8:c5::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 10:19:52 +0000
Received: from SJ1PEPF00002323.namprd03.prod.outlook.com
 (2603:10b6:303:8a:cafe::44) by MW4PR04CA0355.outlook.office365.com
 (2603:10b6:303:8a::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:19:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ1PEPF00002323.mail.protection.outlook.com (10.167.242.85) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:19:51 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:19:49 -0600
Received: from xhdakumarma40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 04:19:46 -0600
From: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: <linux-iio@vger.kernel.org>, David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Michal Simek <michal.simek@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>, Prasanna Kumar T S M
	<ptsm@linux.microsoft.com>, <linux-kernel@vger.kernel.org>, <git@amd.com>,
	<amitrkcian2002@gmail.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>
Subject: [PATCH v2 0/3] iio: adc: versal-sysmon: Fix interrupt teardown and hysteresis, update maintainers
Date: Mon, 30 Nov 2026 15:49:34 +0530
Message-ID: <20261130101937.1022383-1-amit.kumar-mahapatra@amd.com>
X-Mailer: git-send-email 2.44.4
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
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002323:EE_|DS0PR12MB9059:EE_
X-MS-Office365-Filtering-Correlation-Id: 26c01728-cc60-44d5-da30-08df4ecb7839
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261009221227099003|261009223027099003|18002099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	yVMUtUGvH2VAC9hqonF7hLRN5sImOVzdhwACtYeJYYLYLEA/3+qyihVSV0wDOpCZCHuPe7G8EDX9D1A0IkTGgCPDzvsAr4RBA68DSgmW8C/hgvHzGwcbTaxV5tvWn3kwF1VqFFdkodgr900PaGyKB5LO/mHfTbeTunXeRnReN7ZQ8Sm3Cj5LPS+ruyq1f4x20a+baO62U8ZzOdDrA+QNNEtfuu07dr8mZ+lRjiqrnKRAXLmJfvxHXphJvZPT625d8Lc6vTkQwp/+QU5WgM5RrL+ycjQBP44diN2jhVddXJHiyqk0Q0kkq4lYYIHPYWRNdpDgq5eTdl82SSRBxDdJg/NDTK1bal/lvOTgjRzbK6zsyyOIatvHqjktpQlZL5VayZrOF8ZBS/QA0bcUJswAMtM6dd5YVlVD/4ZwpuxwRKSiyuMKNhGo+FlhNS6LdfiM95d3lidoPUAFMJFvOtoV5vlC7BjuwjPCZAj/DK4L2TC1jHuRaw1RmdnrmgIZs0pwSN11AHCe5HgPwz41o4V2mw7unYT+Wx1aWp4ULDLmxolJzc371KqaudlOJNuHATzCPWGayyxUDlmuevpSNsHIVbRIzYya9rtdIlOifv8wlgqq6KqjwkWRDu9gJ+p98RiU6QHpYnGG/pVTB+1/uK9CTBrGyLpUlELv/T2+43RsPR0=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261009221227099003)(261009223027099003)(18002099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZTfR3GPIEXE7n0gLyQ2AJs9HXMpxhoHRc9V0enjLq+5TQauNVFo4VLgfeg4qxdJFDkLxIzLeRmf5NQbW7OyncQqzhUl9I+zzjevt554doz7l0n1lBhphZyoRYXUCZuWb0UbgBX5XyZgTJkOsyVexyObs5HiPpKKbLLAiuxoW9pHdE1RX9LtPYCPBila8VuglZEPZvVIYcSEfyqk8ZBuJSKGKPMaKXyNQaGRJVH/SpD4xsuV2q0YafTbVqakdmFVKFJp2ioj+hHK2wdf/CZOqCZrIq/U/nzIk3j7D9/f0l7naa9pcmZB2D4ovmVlqHKKb5GvPuuybxqzhKFj2mFZAF89uq5YEU7QUO4lFB4SeDrRavCEwfN3RYacUVkAQUCjTI6B168eOmXvZEF++FX+89igf+kU25kfkk/rWK07c3L2Z9BW5AZ1MGSPvIB6gkATV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:19:51.1003
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 26c01728-cc60-44d5-da30-08df4ecb7839
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002323.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9059

This patch series:
- Fixes a race between the interrupt teardown and the interrupt handler
- Validates the temperature hysteresis written by userspace and read
  from hardware at probe
- Updates the Versal SysMon maintainers: removes Salih Erim, who is no
  longer with AMD, and adds myself

Changes in v2:
- 1/3: Mask all interrupts and clear masked_temp under irq_lock before
  cancelling the worker, instead of using disable_irq() (Jonathan)
- 2/3: Explain where the probe-time thresholds come from (Andy)
- 3/3: Collect Acked-by from Michal and Sai
- Drop "disable interrupts on shutdown": no concrete failure without it,
  as the next kernel's probe masks all interrupts before requesting the
  IRQ (Jonathan)
- Drop "add over-temperature alarm events" while the userspace interface
  is still under discussion on the v1 thread
- Drop "arm64: versal-net: Add SysMon and thermal zone", sent separately
  to go through Michal's tree

v1: https://lore.kernel.org/all/20261102122112.1723130-1-amit.kumar-mahapatra@amd.com/

Amit Kumar Mahapatra (3):
  iio: adc: versal-sysmon: fix race in interrupt teardown
  iio: adc: versal-sysmon: validate temperature hysteresis
  MAINTAINERS: update Versal SysMon maintainers

 MAINTAINERS                          |  2 +-
 drivers/iio/adc/versal-sysmon-core.c | 19 +++++++++++--------
 drivers/iio/adc/versal-sysmon.h      |  4 ++++
 3 files changed, 16 insertions(+), 9 deletions(-)


base-commit: 92c9d64c0cf749c8369403a32630562f0e855a6c
-- 
2.44.4

