Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796817653;
	b=DACaUmrEvw7dCqAXCYFd1FECIkyQPCPP/PRFM1dgmbyyUoS5220lXtawqCa8HK+QET+J
	 0ZUPNkoNr9UUdKw1cw9Kap3g890I9oa6uGbcoJaBWFpGtVDGF+h8j/Rtdcn2klKVkQEgU
	 6WXGg7WVwrvgjrqZ4YqEHIURzayu5Wj5UQGdjG4T7q8KaoRkFgoUuqC0YoXgVFIyAqa6u
	 VWasj7h7bkRIULP6FQvuPbM2uU99ZeMFq3DzJoiXO/7JQX+DH6nHP0XG4Oj1K0H3SoCQn
	 dkmATz/pOE5h4H5zu8ZgHaGwuoGFg4ExxE7uGaGXzoVy4XdTz1HZ6FtqYQrqMgrerZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817653;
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
	bh=Qs3yGfLGYqNpN6WiypPtD/ZnpPvjQNKoSxGkfqphyOs=;
	b=NPM2R0+7TXE6O0EIQv7fBldlNIkzL1K0lnvBpyxJZ8+tf2eO2GeFSD7WK9S6oaReEWCD
	 cK4HZE+Eei+y8Gm45BZBJKrxmQ+m3ZMCtdp8sCqbmSGgsgHjBuy5TI5dcD6n19nOOwbnz
	 mHeTjLpRM4kIZ8Spu4OxQnCpIOSDEJU1DKapvQlsXTI/zgn+gJxxlkxbQ48Sp24wFRJtz
	 LURnnyML1AATNfN7vqNmmejVNoY0MbPQ5M97Ag5IAeLFr4q71BM5RjXoxy/G23qUeCpwi
	 9t/Kln360OhLXCpuAmVCEyenilcWLV56oItmSPdaZBxPAUrUlIwxgJF79Bi8PTWcduw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EpE21Dd0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.30
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010030.outbound.protection.outlook.com [52.101.229.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE62606A31D;
	Wed,  9 Dec 2026 12:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=EpE21Dd0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qnMfzX14a1c0t/VL83xJ8LpepsOXNFd7mFOIpbjNb9APRmBP0zKrs/La6jhVsW+7J4qIJV/fr3BFnxg180lZYiHAOX4zGy6POaSpVK7P7Gg+OYteszDbNTDdOqJs6bEPm6PD257lLoceffalvhSRu/ANlSHIQ0n3EXIMcWFNTNkmhJW1xy8QvgIk2TYcHR0yloORBTtjSXnOwQ71MrHkx+cGLuI5/ujzwkJgC3ajQkArEqLv1gkoQC7FGYC5UaYGV1ONTnkUYUvdbIqnM/n6ihpCZ9/HjlP/JvbJSFE8uGQ0J5pCyqvR+F1pvew4PUTnsC2qblLiMR0Aj5UUjzgDrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qs3yGfLGYqNpN6WiypPtD/ZnpPvjQNKoSxGkfqphyOs=;
 b=fMVqGGKVOa2qBd+yURJj2CUey93YcTniio/me4b2/8yFpChLeI2pn/yVhcETo6beHgsSioDKgiI5ATsAGJAtaPd8C7+Ptu5UlSkmfglO74D0hktWlhjs7D8+1PPKULNQ3xbaqhzEJNYqUdfql16pnC+F5+9ipkBBn/VASxuHsOXVyuC7X1wctNp000DcJnDdp/I+t3QLAthhicp70J+enGnPPptR8U+e+9U+AlRMx745d3P0cpEFViWPekJFiMFt3cDKQRb/xgyHt34fUjmjCg6objZOGpHY/y7qmVqq/cXj9S91L+FzsdDw7AVp6xgsCJluJeGBKvZjwgL7Rmj8Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qs3yGfLGYqNpN6WiypPtD/ZnpPvjQNKoSxGkfqphyOs=;
 b=EpE21Dd06rVPORC+s82Yp+kZSoQsNITBIMBV1ALEk6EkoJF9OXyESZuV0f1oRwBqcaJfPxmeCT0pC83X9jRpcZGLisThxc5D921zXmzVpoBHbnoIZsks9oiR3fnyLrpCVLoWFsRUGR4fBxd4ropnKh+TbhCkyueFSkSEbypfZC4=
Received: from TYCP286CA0311.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:38b::6)
 by TYYPR01MB13187.jpnprd01.prod.outlook.com (2603:1096:405:168::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 12:00:46 +0000
Received: from TYO1EPF00005026.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:38b:cafe::66) by TYCP286CA0311.outlook.office365.com
 (2603:1096:400:38b::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 12:00:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 TYO1EPF00005026.mail.protection.outlook.com (10.167.240.23) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:00:46 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.6])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id DC0363000247;
	Wed,  9 Dec 2026 21:00:44 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v5 00/16] MTU3 counter fixes and improvements
Date: Wed,  9 Dec 2026 13:59:23 +0200
Message-ID: <20261209115939.3587933-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TYO1EPF00005026:EE_|TYYPR01MB13187:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: a1c141bc-c962-4bee-127c-08df55ec0f71
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|82310400026|10067099003|261102123227099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|11063799006|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info:
	q46xBOjOlUYk0746sIvimj/NCxTEnp9pZfWY4mpzdKVHCtIG5pBvMoy6aNW9beT+wNMYuAGp+Z8G9MAOjR2SYjGKtBxYUPuMzshIXS3uxx+TKJk0WSP7voZ8Y2VIdt6fc68EzNo5y15dl8ZjkaSeXGXMBkL35inpe28P1JBk8HQ9yfIzSCFTGi30jmKbIheLKXVj3+wMNpF4z07a9czQuZf+JDBsEKDOaGr/O+m5M6gr2mrewdF4d0f1YpZd6Gn91otgV1Wca4fFkvVLkoLychd7bBkVBT8ghIfM831GEVJW/omlaVuLLMI1J7YcdHmc9HClYEMOzwAovHIdqdpVTeJSn1PAEWEDmGy5l7ow+NaJMudNGfoI9BWFRNGJkdOne5l7tROBoiKkQuBOEUg+aZukzrLJaVzK2IRig2z4GvTdUWrxqOwmGYVEgAB7sfoYwUe3ZVc0TzmnxBUqXFkBNIUKji2hzMJ2PUxwUZOsXHdqJJHkOpS728Ky4kTp/5hPfmq6PkD6dnZT96Mo0gdRdOJQx2tBGpx+KYjgfMur8/Zv4lzw3FXf1muYDNcR6svvFp1YIbkstJXMHtBkJO/zq7BAjOb9ORFlPGw1aNyrM2J5T/rCcCuxzH9LMZNQiYTFjMK59SVVLWKSVZPOB1dwGIJKrLBptYhYRyxmHxx+3K6bQRCw22jct8bpDr1LWtQpaNk1YldWSJV1gy5aW9wedg==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(82310400026)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(6133799003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6KB/ibek7yocY5SqS8S3AtGIhP3ieNx+iw+aSPPxOctViX/GQVraGb/pt1GpRmmIdvlV49NFUpsy6SHVz188Dz5Qx/VIXNhBl+1Xi9xH6AWTp/jlDZwtfCaW/Dg56jrRMZUa0YcamQnKeAin3NmJBDGjlj4sjj5fT6YcK5ErykTWpBqZWvBUIjIV1fdopFXMlQ0HqnMVLlt6QxPznaO/HFyOoh0E9wdAEJtbuT5z7WgwC0RSFP/ROQIKXQg6RK7zTUrDsMWP5TX4KWVSzHlwQHCtOd2huo7pGL+ZHY/m/XUOnyDm2jO6Zo23pgNzNNAtPU2T1lmI736XudFDlul/2AkSmcyGvDqQKnZfkQZRhVjZC3V6Waq45Ye8hIPAEctyvWIfXyMzeaqdLqVR0kOgir/9lP/bCG52jTCTGXG0neUrbO58gptIAOEiewYmpM6x
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:00:46.9027
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a1c141bc-c962-4bee-127c-08df55ec0f71
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TYO1EPF00005026.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB13187

This series does some code quality improvements to the MTU3 counter
subdriver, while also fixing bugs and adding caching support so that
registers are not touched when the counter is disabled, as there is no
request API.

V5:
 * move "disable channel before releasing" to the front of the series
 * add "disable enabled counts on unbind" patch
 * enable runtime PM right after counter allocation
 * initialize cached PHCKSEL value from hardware in probe
 * hold a runtime PM reference while reading PHCKSEL and directions in
   probe
 * move cascade_counts_enable documentation to the obsolete ABI
 * use scoped_guard() in rz_mtu3_action_read()
 * include cleanup.h and mutex.h explicitly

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

Cosmin Tanislav (16):
  counter: rz-mtu3-cnt: disable channel before releasing
  counter: rz-mtu3-cnt: disable enabled counts on unbind
  counter: rz-mtu3-cnt: do not assign struct rz_mtu3_channel::dev
  counter: rz-mtu3-cnt: remove manual runtime PM handling
  counter: rz-mtu3-cnt: use device-managed pm_runtime_enable()
  counter: rz-mtu3-cnt: read enable value from cache
  counter: rz-mtu3-cnt: unify ceiling values
  counter: rz-mtu3-cnt: cache ceiling values
  counter: rz-mtu3-cnt: cache count values
  counter: rz-mtu3-cnt: cache function values
  counter: rz-mtu3-cnt: cache external input phase clock value
  counter: rz-mtu3-cnt: cache direction values
  counter: rz-mtu3-cnt: keep LWA in sync with usage
  Documentation: ABI: move cascade_counts_enable to obsolete
  counter: rz-mtu3-cnt: drop conditional locks
  counter: rz-mtu3-cnt: use pm_runtime_resume_and_get()

 Documentation/ABI/obsolete/sysfs-bus-counter |  10 +
 Documentation/ABI/testing/sysfs-bus-counter  |   8 -
 MAINTAINERS                                  |   1 +
 drivers/counter/rz-mtu3-cnt.c                | 496 +++++++------------
 4 files changed, 196 insertions(+), 319 deletions(-)
 create mode 100644 Documentation/ABI/obsolete/sysfs-bus-counter

-- 
2.56.1

