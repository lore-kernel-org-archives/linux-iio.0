Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797344291;
	b=Vy8r6dNytXOp1aqpM1llbo7xn5dSr5MaosUJFeVyLExf3H+cLHdpAmwSQpWA4nl6Cf32
	 BoOfHHl8i/ZNj26LMwgRDm8SkNi+qGxqpJrC+GKjfWQLN4ezXTvrGdGhZmLluaj1Hrtsr
	 w8R7Jh4fj4D8uqFmaJZd3DDwo/csMLd4FF3G2xEneiuui75cvYSEZKKljCL3S3BGhmvkn
	 kElj8i0UFJxzJZIhff6Yi5LReLAFcje+JjqE4s1s74KmkrKGFW7Ot/9JSeQufFLSw54ew
	 Ajr7K1Y0ZYOLd1bVuYKkMsNM6CrGZROoa6LD6K6o5vQTMHGhdyLzrjzGBaWeqXOtbBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344291;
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
	bh=BeH6/zgE2jImsNpsjQ7FJWtTP6pUAjnBfzVrwFAF5bc=;
	b=fcEfgp+uVzkvlKYAvOnkYRCj6JWDB0h3lob3o8sh3XdVdoDGottftIMmQdlfRtzIi+RN
	 AHyTyXd+YmQFx77N8Z+hkHTiAPFbwlw6FMYLl8/uHzpAf6XwW1MGLmM9bHyJYPN736riT
	 YUwGU92G9yKdlWXIYJc5Sc+n5xQFVfbcyd92eHEh3dpBVWnJSC9IXVNM4BN3/h6JtQ4lt
	 fZ7lTr7NqgVTJ+zd62Ey7YNYqQ02pjouRnCEIU/FXZkMkovOsmaOrfXxXOx05DjYy/DFf
	 DlIv1QbF5aFSrjg+o8Ado3ACxsCjrsPA+VUWS09oDg6WZJH1+9lnv+hTZ5wFwUavC+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=e6v9cjRE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.43
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011043.outbound.protection.outlook.com [52.101.125.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74738606A31D;
	Tue, 15 Dec 2026 14:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74738606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=e6v9cjRE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UR/5SAGRzk9IsscCXNov6RRhbirS+R92pjcxRuH/7q7d42VEJadApGy+wt9dOKIoHwSSLqsUXD+1aWseRr/2fNu5HEzC9YjI+iN+qqRgTXp/76Yp/7eSxBmeFBXM9vAdhBjFIJpuAq0q8PuzoMXzw5tFP1po9kbnoHgJoCr6LALbgIVezb5IxHHhd04kqgg9eJtbhDOQG9ug7OlGtfw7WXfRy+XnAsdmKFmlo1CNYSVnjpJY5GjZrGANOx+FXNw/7tARrNsoJ/hws4B9T5rwhEhDlvPc7MdZkH2VRFjSD6wY5qIhheM5Zeywjz9DZSZ++j93zQMLtsq4jsAZaoEIxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BeH6/zgE2jImsNpsjQ7FJWtTP6pUAjnBfzVrwFAF5bc=;
 b=yxx4G+IriZR8/9v83ZODrcTQpf421MtrzsWsX+yrCEel1EM3ylKhgLSGt+cXSamVTF03TbO2z4zjYukTyPhXkbIrk268E0eMkfICjXa3Xl1y1bnMV1ut3aHZW/aU6zZdRwAFmev8NOSdPayC5Zk1J3rxmx76FI+JAMnKuy0NpxF2sKzIubrdrATXugNAWcHqVrohTeZHJwuPqPCzn7T7Oujd3qD/XQGvDH20S6gstmtIuksgOL0UyHN00djS7rzD3AvWVAnnJe9UyWAnBMiaLqJ1uEO9yIIPPjDfI9lCpmGne7+i25wMCCoH75kksPrCRKKbY0YHsK6Y/7RR2Eis7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BeH6/zgE2jImsNpsjQ7FJWtTP6pUAjnBfzVrwFAF5bc=;
 b=e6v9cjRE57pNx8DM4jJiBGudwXbULXzz9e5eV+DbX5r23gxzh5i/DGOAE6G3OjBA59wde7jxiaj8jIff22VYcRUe/3P49yd1xHnlB8cSg7Jln2Ot/+1W+ozXPZVqi8GnFhiEyykuluuwn4qI6xU0yU/wrBjfHM4wplP+i7RK3Yo=
Received: from TYCP286CA0024.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:263::14)
 by OS9PR01MB17415.jpnprd01.prod.outlook.com (2603:1096:604:44e::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 14:18:06 +0000
Received: from TY1PEPF0000BAD7.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:263:cafe::30) by TYCP286CA0024.outlook.office365.com
 (2603:1096:400:263::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 14:18:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF0000BAD7.mail.protection.outlook.com (10.167.240.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:18:06 +0000
Received: from demon-pc.adwin.renesas.com (unknown [10.226.93.56])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 8754130002B7;
	Tue, 15 Dec 2026 23:18:04 +0900 (JST)
From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
To: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Subject: [PATCH v6 00/19] MTU3 counter fixes and improvements
Date: Tue, 15 Dec 2026 16:16:36 +0200
Message-ID: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF0000BAD7:EE_|OS9PR01MB17415:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e39680d6-0786-4d47-fd25-08df5ab63d21
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|23010399003|82310400026|261021123027099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261026140227099003|261026121527099003|6133799003|261022105027099003|11063799006|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	d+N50xpDtKJ9ib44Tm56xKxrruPgbc0x0YC1v5RWO3jmbB3dJEG3vbTf++OYkdK54gIX01w3jE5yfzmNnrANXOSHGMg8BiKhdHoC9aOms3R8pTI/Mambyjax+EWhoTwTZo2eL0mtw6C7ujezEKurEHftL7OxKhMU1xPCrQikMb0rnNziGvz+0tamE433OVBGw7PqTRNPY7Xx4ZlX/1zW81nQKR1Tpt9uvdg9TrRkPRT2l7A/n2wgyftv9CDbXvgpa5cKKX4MAYmisGANqI7vTi06petq1b1XxNpzBuyG+aaoAlxJC1jLhzOMhrH0eRrNIZltXwKAXiK38WwN90JSn2U8w0Zq2rwv87UBsrXvGeP8FSRVJGIToUg7XPBsNrkYxJ8ndbeZ6VjZ+XUyZY8yfIq0hv5ncPOTnzeQQ0q34ULR+59QL6aiReUHr6oTlsUsTks9bBU7FTZbtvPA6buaWEuYxWi4+DbM+7f7PJzfTepydx58zNP5frxpdgPQmPlZr1IWaHWQ4fknkv33MRf7FuGV6MmE1A4BdwbOoB6qVU4duG2x3textb1o0XDGEga+INnM2TtJ0Er+1dVRh4kTIR3TpTx357ERaSKGBohN3wu/MnT2q4rwaYU51QcdmccBJfwYGvNTv8Dr4bJ4M0TUKiEI5qmroz2Dp2GWF1ymcLNlRJ0NJlrZXgLCIzgSEZzBfsJ9b2nvOJQTawIgNlpy0w==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(23010399003)(82310400026)(261021123027099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261026140227099003)(261026121527099003)(6133799003)(261022105027099003)(11063799006)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8hhaA/Zl9e28lwqICHZskFQa2kgD6UxbyCy6pMjM5212oEir1JK3ms0HTP3MvCw7XSW76T4O8pEhonxAEblinTsy0/ENXK5mWpXKSnIwhkULibRpdhRxkNB5Q2TG8h7MZQ00wNpHrQcWLklgX04R+NKsYzQflBDUCjtoHACfIa6cGJCKgRHYH96IX8aBC69p9Sz9An5A0Z1OkDkOOqAmKNZDhYd3y4UwZtphM4A9ebfjFnJySX86TfLX/YJeoLBnnVoUQ1EJrkfFYW4SIC2RV0wyzUE8JvuHaXtXuBeJAwappD2HYVaivhStNCojhj7dzd+7OGKuPe83tVBHQ76kqUhyLSRongAfSDa/iT8vlib8RZXAhuIMOLkBZ5z99iNEsC0eUu3WOV49uKx7SUgepiXQngiPjVtSYc7+E3dyLZ/axGAxFNy1le3y2L3vWQny
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:18:06.5574
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e39680d6-0786-4d47-fd25-08df5ab63d21
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF0000BAD7.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB17415

This series does some code quality improvements to the MTU3 counter
subdriver, while also fixing bugs and adding caching support so that
registers are not touched when the counter is disabled, as there is no
request API.

V6:
 * collect Reviewed-by tags from Biju Das
 * describe the abort in "read enable value from cache", add Fixes and
   stable tags, and move it to the front of the series
 * add stable tags to "disable channel before releasing" and "disable
   enabled counts on unbind"
 * add "resume device before reading TMDR3" patch
 * add "avoid writing TCR and TMDR1 while counting" patch
 * add "count rising edges in pulse-direction mode" patch
 * cache the TCR2.PCB value in "cache function values"
 * remove unused RZ_MTU3_TMDR1_PH_CNT_MODE_MASK macro
 * move cascade_counts_enable_component_id documentation to the obsolete
   ABI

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

Cosmin Tanislav (17):
  counter: rz-mtu3-cnt: read enable value from cache
  counter: rz-mtu3-cnt: resume device before reading TMDR3
  counter: rz-mtu3-cnt: disable channel before releasing
  counter: rz-mtu3-cnt: disable enabled counts on unbind
  counter: rz-mtu3-cnt: do not assign struct rz_mtu3_channel::dev
  counter: rz-mtu3-cnt: remove manual runtime PM handling
  counter: rz-mtu3-cnt: use device-managed pm_runtime_enable()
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

Ramesh Shanmugasundaram (2):
  counter: rz-mtu3-cnt: avoid writing TCR and TMDR1 while counting
  counter: rz-mtu3-cnt: count rising edges in pulse-direction mode

 Documentation/ABI/obsolete/sysfs-bus-counter |  18 +
 Documentation/ABI/testing/sysfs-bus-counter  |   9 -
 MAINTAINERS                                  |   1 +
 drivers/counter/rz-mtu3-cnt.c                | 559 ++++++++-----------
 4 files changed, 263 insertions(+), 324 deletions(-)
 create mode 100644 Documentation/ABI/obsolete/sysfs-bus-counter

-- 
2.56.1

