Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162653;
	b=zDUDsFGwPZqCYumkpJuSQJlCtNLakYvIyIjE/3FoK4cjSUKNRapWUd6jHaQDd++lQMpt
	 03GuRo729VfKJygeaopgYF19nOlLBZBvQlu4yXPJh+nm7MwI4+p+rY6eSVnFGOOQ4MdaN
	 tkVnGPLN/NxJSn0DQBnCKdWdAfvZnEtv4A8VHfzoMGDV+vVgZeybEmyRGZjfObLI++4B6
	 woDK8Bg80z7+PWlEn3m6mSGEsWlatRxYKPfMcvYZx46ouu4/JAxg8EI/HGO5Ff0OGQUI8
	 u5XwDUdRw4nsvAj19sEUCHgQxiMfcrRgMar1M6QAr2Eumv6DdyBPqtjRXMqtGQ2J0eQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162653;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	bh=Ieg5+bzmZXb4i5wyqI0yIh7thGPphjnRnCBVaskjlaw=;
	b=DAp9r5zOrww0+bZuqINHiNcggmhzCUd/MQmCJfs/Sx22smTTG5T2UuzSBOmnUuRMwzcA
	 dkaOxbsXYwhsQm7WOveAyeNNcMqZs0q6qYVu3yfKcrWISUM0oqYEYphJfJSRY3LowUpyn
	 6w/HcfakgbHevSztKt1gG2GbPg+XoCJ2ZfWAEJNySyuTY5hqhNLiRLnQTvjbS1Oswp1y8
	 i7xbbcXUrWYLJlFLrEBsvZRZE/oh2SuNJPmwrFSVQ4KrlPTlBStUM/VLFHUDfv76UN/cF
	 Xugy8eDm0yTfejV493q7NPmwwid55bbCOMxdAeiUuKrWiH39Xj0HA2osCYueMJQdFLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BxSUVZMQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.2
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011002.outbound.protection.outlook.com [40.107.74.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B2B606A322;
	Tue,  1 Dec 2026 22:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B2B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=BxSUVZMQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vPsegffKGTilGUxFbC6vpLvDB/2FYyTF6klKklLaXrPBMT2ygCDZg1JIcVNX3NeJoSgGtEGMG12mnVvKpvrMbIvi+viUUXK+ajOb6ghimd8DobmNj90Haw1U6sJCxhlCnsFuCrohN3UFLn/nMeMHZ0KGBpzvuQ0WlS3ARtjaVgYnX3AlzNBr61o3l/b9YHxJfJjNM46dOFsxks9uWdggqTWbX0foZZc+Ayh6wqsDGv2Caf34jpPM0Dv4cLf9MwEykKiGW5VCOVUYDmuclpebbPOMrY+PuLEcCzLaUnMGR/VwIXGW5ZIFrDIJhxtdR5rd4uopwvdhv6UtaavpdPiDeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ieg5+bzmZXb4i5wyqI0yIh7thGPphjnRnCBVaskjlaw=;
 b=Q9yUNBYsSKbU5Mbw0HauSZUcy/Rr5lhl0D+wNhiATihFZbHV0TOmYvrw5DP/40v1hcyoqgwqBA4orI05JWwLojE6Iv8y1fEN5fk0RLaql1yDF5eQIR+vGJgjckOVwLzh3u2RkmHEtfIbiIjSqj0R3/j7dkaLPjZvABDscMiAi7FdCjx/4EqT+J126PiUk4KadUSGg69A0KAQbn3Crf3JZx8nIO+fAb/H85nrOCEqK9y93OeWa+nOGtZA70oysBO9xE0fXqgGoeF1zi/tQBFKy4MbiZgcMYgsy5EG6UhKMp/quWVuIfixSDOsCiqmMGScRXNO4EEGtfb9mu5RUi5Fpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ieg5+bzmZXb4i5wyqI0yIh7thGPphjnRnCBVaskjlaw=;
 b=BxSUVZMQbpPfwqQSMYeHMqrPBEbJBdjne+COyjfgddpPcuTNI3Rcs2awbA6bTFM572AV2ze94VcdN0jEsPHQf/9Id2EFvdCtqr3xziykuVWF52ORQCGjraiEqDG94T02OtyDFU0tVjTcWFbb3aO1qI6kXvOtOp6EKhvC2B9tPeE=
Received: from TYCP286CA0374.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:79::9) by
 OS9PR01MB712771.jpnprd01.prod.outlook.com (2603:1096:604:50e::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 22:04:06 +0000
Received: from TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:79:cafe::3c) by TYCP286CA0374.outlook.office365.com
 (2603:1096:405:79::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 22:04:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005022.mail.protection.outlook.com (10.167.240.7) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 22:04:06 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.33])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id A8D093000274;
	Wed,  2 Dec 2026 07:04:04 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v4 00/15] MTU3 counter fixes and improvements
Date: Wed,  2 Dec 2026 00:02:42 +0200
Message-ID: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com>
X-Mailer: git-send-email 2.56.1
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005022:EE_|OS9PR01MB712771:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e7bf6568-3110-481b-e5b6-08df4ff704bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|56012099006|261026121527099003|261022105027099003|261021121427099003|261026140227099003|10067099003|261028144727099003|261021123027099003|261102123227099003|261009223027099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	uTHVCnENTnUGTQqKnplnFRJQNmJQLICJRJfnA7iBRhBJ/XPOmK9BzY6d3ZNOhsYN0co83GS2Ui/jAWlOSRSKQuZEe5RSLcZnJdf5nB12+xfhonfbXtvs3GRcFYprKX+oDEDeMbIUskczSYTv7XDzrBlFcAvuEiErnIollXBtJNTusUu1t2BcewFu9rZ6Wn1mfpjGb+2L9sXIr7PtgIhHJs1LxRTyiAGt4OYppmMNtdsgBwwUzYcvJSLhOEirjtF+O3rlXEpr/+RzE4Ld0ESNKFJOZI7VNLdxu1ZuRXKmZAheu5bluAuv4cpyerrOCs0RvKpUTqWGDklZcxaI1phFxB/J2NJG9iEwD0SIZMJTLkhTZKVT8JrJ5xTGiKnOGm2C2R5XO9N1zXxVQnH/SNIVvzIl/iPO7r2jeffhra10Fxtb6Vwdss4W2s01ZjsNpfB2/xtIRUGPeGwvUG5do29Zz78mANv6EFFA58huWJPg6rBfdlg03bbkfG9ye9tiEfbSC+935Lhwf4xAj8+XpkdhDKruvpWdSMfD/BUUKcS7LS5QPi4GHhp5AFvgsnAqmIZ46rWQI0gM14xOaUODkjBkzrnMXSFdhpiOZml1fwojRB2ULMN/gTC20ajScMOG/slykeL7qQkoCKiEGBPjVO99kwxHohaIHbXYbYLEpo7nbOa82O17T7+3yMtcs8YCXyXRGVGdL2R+u+bvCzpNOv90Bw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(56012099006)(261026121527099003)(261022105027099003)(261021121427099003)(261026140227099003)(10067099003)(261028144727099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7s+kIPgK0Bhz69Ji85jUxeFg5IRkVYTf5zJUh+VKpaWZMEpwyFPbE0ThoV43ypzWhwoY75nvO8FkiTCsBP1u1g8dW10sEKIKUQ8boxZaXPFnmMquHm3+iC3GwM7bH4OqZsT0c7et6OFo1IRsWnrAOM0Isn108iYghIBBSP7Eq9KGkSkihBwwmDpXCPolPBLuvafzKcNeQF4GIolBf6SotEtCSe3XLbKY9M+UCf2cI+mVTwWFypu++qGUcsvNEfAkash/a+txRCSFaMYv/OpJit7BnRhTtN/kGg7pg7YhQiZmic3gi1+LB38hSYxZK+psttVL9+xFW9yjbXX+v8HZR/WYCMaldG0yWGaeMi4n8URokUzOq0Ykl43KTuvrqZesxiNH3Jw24tknaImjWgaz5WsHaX8PmKKi/e+3kzkN8BvJpwwbbG+Avmyzcrww/7Bw
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:04:06.4398
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e7bf6568-3110-481b-e5b6-08df4ff704bc
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005022.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB712771

This series does some code quality improvements to the MTU3 counter
subdriver, while also fixing bugs and adding caching support so that
registers are not touched when the counter is disabled, as there is no
request API.

V4:
 * collect Reviewed-by tags from Biju Das
 * add Fixes tag to "use pm_runtime_resume_and_get()"
 * initialize cached directions from hardware in probe
 * clear LWA when initializing 16-bit counts
 * rename "keep cascade_counts_enable in sync with usage" to "keep LWA
   in sync with usage", and explain the -EBUSY errors and the use of
   the counts without writing cascade_counts_enable
 * add "deprecate cascade_counts_enable" ABI documentation patch

V3:
 * drop superseded "put runtime PM on initialization error path" patch
 * adapt "drop conditional locks" patch to the contents of the accepted
   "put runtime PM ref if counter init fails" patch

V2:
 * remove clk.h include
 * remove struct rz_mtu3_cnt::clk documentation
 * fix struct rz_mtu3_cnt::ceiling documentation
 * add struct rz_mtu3_cnt::count documentation
 * add struct rz_mtu3_cnt::timer_mode documentation
 * add struct rz_mtu3_cnt::mtclkc_mtclkd documentation
 * add struct rz_mtu3_cnt::direction documentation
 * add struct rz_mtu3_cnt::cascade_counts_enable documentation
 * remove now-unused RZ_MTU3_MAX_HW_CNTR_CHANNELS macro
 * move rz_mtu3_set_lwa() call after rz_mtu3_disable()
 * mention the removed busy check
 * mask 16-bit counter value to preserve behavior

Cosmin Tanislav (15):
  counter: rz-mtu3-cnt: do not assign struct rz_mtu3_channel::dev
  counter: rz-mtu3-cnt: remove manual runtime PM handling
  counter: rz-mtu3-cnt: use device-managed pm_runtime_enable()
  counter: rz-mtu3-cnt: read enable value from cache
  counter: rz-mtu3-cnt: disable channel before releasing
  counter: rz-mtu3-cnt: unify ceiling values
  counter: rz-mtu3-cnt: cache ceiling values
  counter: rz-mtu3-cnt: cache count values
  counter: rz-mtu3-cnt: cache function values
  counter: rz-mtu3-cnt: cache external input phase clock value
  counter: rz-mtu3-cnt: cache direction values
  counter: rz-mtu3-cnt: keep LWA in sync with usage
  Documentation: ABI: sysfs-bus-counter: deprecate cascade_counts_enable
  counter: rz-mtu3-cnt: drop conditional locks
  counter: rz-mtu3-cnt: use pm_runtime_resume_and_get()

 Documentation/ABI/testing/sysfs-bus-counter |   5 +-
 drivers/counter/rz-mtu3-cnt.c               | 455 +++++++-------------
 2 files changed, 152 insertions(+), 308 deletions(-)

-- 
2.56.1

