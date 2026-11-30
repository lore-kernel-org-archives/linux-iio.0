Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034025;
	b=Eh5JK5NQT2xqqsVECr7g/VGW938RyhiyvJoEfLX/5Jh15yMNMMyZO1RR49PCsQ6tP/Zo
	 qR0SgDTSgvKKCQZvAVwOncN/OIZu37LobaVHK4+z379pndSI7Y4uEZKqgazFJgbBkfhIw
	 SUBdHGa58Ec7bw5QnGCP8whx2VfJLF4RtbCmEkzxwZ1NYQS4pa83fodVeRc2VXZHfobDN
	 zZY5tbSN9Nqay4NybMRp2vKEmQttDb7efcmMXI306CLyn2Y41w8Xj9uk4V5xEL16PYipX
	 YJhPoFuBxuMuetmsOsZloSFrhJjAEmjIcvYMR0eGqZ9zXT+9042DrVYw3NEYbr/C89A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034025;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=WvmQg+MQnkUIh9gwKkfdYJEoE/N0/Q8CZX0wjkrK2Gc=;
	b=vjL7so2xdH7D16oBHNDiaIsUdIJWDDQkFBu0c9m/Q7pZgdGagSe/37KKy59XsEF9zlMC
	 SRx6mis1OkLyWT0cGAclKrwuElquJtcrx2dUk5bi4T9tshKi/RGnROgL11wT7TdVmRQOs
	 E/DsT4MFLF+AKBttcIxUOufXQmk5ji6x7D48dsjB372VOIk/Sda7PjI08Ttx3CLa84igQ
	 YN885uWscdbsuPYjN3pC2Q9jyhh3o8z/FqNnGmF2KHjEanLyBWoksLZXsBPd4w26Tgqww
	 kekfFq9HRgwrkpSjVYQKlqPXUBnVCmvWatNLouP1xdKmF5ccRgluBRhxrgm2zkHmjMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=maZJaRuw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.31
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012031.outbound.protection.outlook.com [40.107.209.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57FF606A68D;
	Mon, 30 Nov 2026 10:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57FF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=maZJaRuw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yq+6538wPzvWBhaaPfXicTenkNCKTw2r2qdSRDvO4HlM/QAVUmOi4hqBwpDBG8mo1Hc6mSU/pVmzg0A6tV7F+xL8WBRFLkIj1VO8m9VG5bZfi8yaqbyRSAzOn2qTqe9mn0ss6hp6VoTUZyVYbQvXaT+l8/iEnw2M4K74y3gRKETBrP2RuhUM5B4G/I6Rg3duMgk29du982kylHrWuT42tNkyz3yPYhNMYe+/w4cEirjEJDe2AoTk3bJZDVaF1N6HI6zCADnamiqcwIJZsrMIGY2EURmesG26Zyk6dYUzPmzZdW32lIfNGsyXS5CO2ceGajPcOYQS3lD/Y6KQVrZE2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WvmQg+MQnkUIh9gwKkfdYJEoE/N0/Q8CZX0wjkrK2Gc=;
 b=uqjPTnSw3WWyb1cCUu1LmDYfrUmY6cqJow/3dwY0JPf/D1xmg/wvRWxuxcFsCnj5JEuzAdbY1dBE9xyx1+divO3FlIOMOrCEElZ3T3mdzj9Y4GbOMbxUhiOhgOfpZBNACQMSkUviUmx094JD97zto1yeXozb/s3yehzgaT4V+tSb2ALvNb/58FoG4AsIisgnKH9pHLEdyK2zVntHKJkv1lqkEpjMs11KDAc7vh4OS9zU2MoKMj1InNFsMunpbf1032gRQEBkJFtbHSH6ZFquIzHTtA7JBkzKtLvfl4T+MjX0FsDsvxm/yxaQ8AmK20MIXk2Gu5f+LBZNGMLsudwdPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WvmQg+MQnkUIh9gwKkfdYJEoE/N0/Q8CZX0wjkrK2Gc=;
 b=maZJaRuw3hSx3fkc+AnDdar+A0rQKoZ4mZVg+q/O/un1TJJH4K4tx/pc8z+lvicKpCkfvt8Y+ae6eFHasr/a2giXlTjhT0Q46UPMZWC6lKf0v6e1OO/RsFxFhNVW75K3RiSJVmjCaVSgzzYP1WrYwcKwiWCqIhjkD0Nd2+pZcUU=
Received: from SJ2P221CA0003.NAMP221.PROD.OUTLOOK.COM (2603:10b6:a03:5db::10)
 by DS7PR12MB6045.namprd12.prod.outlook.com (2603:10b6:8:86::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:20:13 +0000
Received: from SJ5PEPF00000207.namprd05.prod.outlook.com
 (2603:10b6:a03:5db:cafe::3a) by SJ2P221CA0003.outlook.office365.com
 (2603:10b6:a03:5db::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:20:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ5PEPF00000207.mail.protection.outlook.com (10.167.244.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:20:13 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:20:01 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:20:00 -0600
Received: from xhdakumarma40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 04:19:57 -0600
From: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: <linux-iio@vger.kernel.org>, David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko
	<andy@kernel.org>, Michal Simek <michal.simek@amd.com>, Sai Krishna Potthuri
	<sai.krishna.potthuri@amd.com>, Prasanna Kumar T S M
	<ptsm@linux.microsoft.com>, <linux-kernel@vger.kernel.org>, <git@amd.com>,
	<amitrkcian2002@gmail.com>, Amit Kumar Mahapatra
	<amit.kumar-mahapatra@amd.com>
Subject: [PATCH v2 3/3] MAINTAINERS: update Versal SysMon maintainers
Date: Mon, 30 Nov 2026 15:49:37 +0530
Message-ID: <20261130101937.1022383-4-amit.kumar-mahapatra@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF00000207:EE_|DS7PR12MB6045:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f65f181-5769-4ab9-d74f-08df4ecb8560
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|23010399003|1800799024|82310400026|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	bJltSr233hsoPqrUWquHcgfdAjeU61Wwa/ae2YFPFuFVgxabB60fi3B8algGbh0u3coZ3j3RBybNs5gkxH6DNVbOVPx2FeP94QvnV0aZkp4bqwLG7jL78ajg1uLyK98l+CsXPfIIhJidd6mXV4xxD4l7eWPf7j88hPMKse1bjnoaSEB+SMYrmrI8D9J5fWmaGfj3TzWkiMcQT9+sTVQbl3DK3sssr3SRrBoAittzyDFvU/eNYZ83jEPirr5sj1EBqd+Q/RAsFkmdeFDrRK8QiBEaMcjSeNLd4yaTll6HOD/B+DZ5MBYZO0U+OUyAWHmtOZHG3cCb9Vreqas0GDUsB6Qomfw5TS+xO6q3xxYtJ32I3Ypr/kaY5q4rhcwhbcT1p9vVmX7HYrPDVeBU9W0jbgr/836elXGOLilHOSmTJiZXrMZJoDubsSetEvYWFQqWx52fa12oQZmV0x0eXfYyg1wWkmNYP55Dd2wIIgO/dekze6uyur5qf4fMEF7Mv7oHv01Ybwkewt8WZAwxc51smfLde0C5UEUudRwBKYymfPMCz7Js+vmz3lhyA3WYsD65jpEWkAVk5ycc3P1Kd45GnRsmT2Rx8wIA0OyZuPgn/MM0VvBfwnAb33ampRtjWaU6cpEDvq2yB6GcBsqANquAqXFm3jLwtC65u2OjYBp8vqL0OLB+z6W9RImt/J4JQw37DmN/F5G6gUBDoNs2yrj03g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(23010399003)(1800799024)(82310400026)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PGRoVvfz1uqL3BKq8iO6HtJpUztQjLzV88LH3kHbxWxqIyXYS3SRAaLWR6ZXy1z7zdPl3ppg8TirfY+/2VLlf9UvzfsTXhHL8LlZUzaEW9kwG0JXGHodiBjxI9U9NU2pjSOoIbDxBzUTSQJNl39f20rcW8t6MDp4dc26HaAq2fDOb1LQuDZBiLRzaTsq41x43BsF1YVRaDqIixM9NL4777gQQ5CiQhGuNtPctuPjdcDxOOH+iITyfFXjImgihd1w9cwEu2oY/EAWs9mhkAJqgSTn8N47yEyOJk0wSDKBYAW0Z6L9dQgHXuFcryuNGO0xib9lIYksGlpGZcJtUdAOr1g5YS4/5DsKNhZgvZ62bA+/lmlwH6A6eA2OZyrrpKJLzVlWB9KpKntvGF1pe2m2Svp8cBUh/Qf/IxvzzAdg/AIl3Z7QoqVkVDVEKva+BnrD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:20:13.1662
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f65f181-5769-4ab9-d74f-08df4ecb8560
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF00000207.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6045

Replace Salih Erim with myself as a maintainer of the Versal SysMon
driver.

Acked-by: Michal Simek <michal.simek@amd.com>
Acked-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
---
Changes in v2:
- Collect Acked-by from Michal and Sai

 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 02015eaec312..a8f8d936fa12 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30800,8 +30800,8 @@ F:	drivers/edac/versalnet_edac.c
 F:	include/linux/cdx/edac_cdx_pcol.h
 
 XILINX VERSAL SYSMON DRIVER
-M:	Salih Erim <salih.erim@amd.com>
 M:	Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
+M:	Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
 L:	linux-iio@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/iio/adc/xlnx,versal-sysmon.yaml
-- 
2.44.4

