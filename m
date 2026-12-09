Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818716;
	b=bBEmRoBPAozgB6LHnMfglYxNptJDGl2/x5zGNHldDZtDX69YWhVENFrvv0yUPhqpdCAm
	 kJAPfDYPJrzGOqrDUZUyDM9VVobsiYbHoIyPpuhn7dXp7k6/fBdrKsW4LXd9YzEPpmQFj
	 l1LLnbSbSaROsdXnDY7yTO1w4qTNdQ5VOlAQ3s4Bly7ij4yBGacKe57dr25efwdmvEOQK
	 sXQweDB6h2pYVLj6hriaZwKs0a1xw1KcxLmrAoTs1oHGaIOHvBXLTRg0bWhil5I8fjYQb
	 DA/DlHctO9GkqAivD1q0CqgQ1HynZsoyiYwNnYqHC2ktpp7R2PwpupGf0YqSiPcN4kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818716;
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
	bh=tpAQ01HFq5mVhwvAFtY3DZTThK4yjW/aV9XMEZ/MAm0=;
	b=iTtA4idSmPuWkYo9qQi+k5HQs0UJlF++t42To2o9eTeQyzzbtdX2MVahZtMKf9bQ9cVJ
	 zpH+CNy0KeDmwRCroe6mDKI6xH8wtJecvUrk3iQzGHIGFBs3HG4Y+t+gxTAWbTZZxa6Ws
	 ETsOfoqsUQAmoYTm26+sEEI9FMQr02h0+PPt97HdeT09YCkgyo91UAMjLaBl+EOEzO3IY
	 zrI1qxXMxuhBK8Ff4WcTsxgJtQbRGQvFhggo/dN0ESaGXTotB37AXCsQMulzLBT6cB6nX
	 OvSKxmFiOdi1m5hRzRsVNjQMjSUMJ4HkAGhGwL5LemUsxNiptgA219wvVRRrBeagZWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WYW2AJz8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.39
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011039.outbound.protection.outlook.com [40.107.74.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88085606A32F;
	Wed,  9 Dec 2026 12:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88085606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=WYW2AJz8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bOSO7BurHdJxQniP8r1Zq/Vxo9WgCTjU300X4MP5YAgIxc3QmuFidQasYACk6Kvt1eAOr9QWiPR9KzylS1VR+bLY9EImXG+Pjfv4FiJdWx14/bNaWHIOVbZtttujV/hpZDUsWc+nr6ZkRfqZU+a3Lljwbv4klV1fsJNyaP32brUTKBnq6GWVhvsw8GTLgVnbkx1uQb0VnfuyMlqEtAfO39X6ayRftdItFevIvrnepxkRpvbYsnvvs3TgB6zqHe6Wooarn94SpHmzVImHsxVPf726Im/dYPH8NV37iS/TFhuwxQpkms77BykjF32tLgXvNGOvY34N491qdTz+lXHdVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tpAQ01HFq5mVhwvAFtY3DZTThK4yjW/aV9XMEZ/MAm0=;
 b=S5bcSImhLjkZQjJUfG2ESFOWaESmqw583z1I1X7efPZ8kVU4uV6j0cBoxO2raHrst2OkAlizAOKc6QXyu0meh4CZ0gsCK1ViVMx7dfMIM0rGWjVXT+OpnTdaXCrRoQpVOLTTgt9GokANaIHdL8P3ncWrGevIJk01peCSvQ9NVC/bMYy+4uz+l5jUECoKuVybHOOCHF8rq8TSrdpY+MsFxyKhWnuDzQzYIFXlKL4/nf0unVNtXrsBFesANoJQCbZl5KIRzNyoKuqUbP6EG3DuGXXopFMsYZHpzVFltsDsCjT7ZvdSiJlgFPV1+O7qIAyB0EirauhPga4Gmek3ezNTMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=bp.renesas.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tpAQ01HFq5mVhwvAFtY3DZTThK4yjW/aV9XMEZ/MAm0=;
 b=WYW2AJz8xDswHfv4ugr7xeS+NNgkSGpVKc/vBqLci+U5vll3jwC/oxsjluvD8BF3YYR/daBfEGM42q7bEwMi9rRKNOtC9QpfEMJ5Sl1CBzB3AysfxLlPbEutluMU7pZeRtWloZT9N7AoekDq0T/YSjg2VMAQQ4w2q8n1ovUVBVA=
Received: from TY4P286CA0065.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:371::7)
 by OS3PR01MB9397.jpnprd01.prod.outlook.com (2603:1096:604:1cd::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 9 Dec
 2026 12:18:30 +0000
Received: from TY1PEPF00046B4C.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371:cafe::4f) by TY4P286CA0065.outlook.office365.com
 (2603:1096:405:371::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 12:18:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4C.mail.protection.outlook.com (10.167.253.36) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 12:18:30 +0000
Received: from ramesh-linux-pc.Home (nld-5cg3293vpd.diasemi.com [10.24.0.184])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id B25E83000225;
	Wed,  9 Dec 2026 21:18:28 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Cc: William Breathitt Gray <wbg@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	linux-iio@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v4 04/15] counter: rz-mtu3-cnt: read enable value from cache
Date: Wed,  9 Dec 2026 12:18:27 +0000
Message-ID: <20261209121827.186819-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201220257.647022-5-cosmin-gabriel.tanislav.xa@renesas.com>
References: <20261201220257.647022-1-cosmin-gabriel.tanislav.xa@renesas.com> <20261201220257.647022-5-cosmin-gabriel.tanislav.xa@renesas.com>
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
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4C:EE_|OS3PR01MB9397:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: e864f03c-7afc-493d-9ee5-08df55ee896b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Be64u18/ygIBkuYuiV2cVbXqlpoRcFPZjKCvL9vEBnqVNAnLGjSzQUBZ7TqsY33ZDtdsA0rS0StyZW6s1NotHtDxYIzO0/1pw0UM2GXlK2dPhmEu/7M3ZjFsdgUvKJ/8xNgHNsKvUX170JDxIirX+F2umbjVeu9dPPqGqxFhhf27rL7bpj5B389vWOyMi7XWwGyYv+xo6hdJmi8YSAukL+FqRPVz23Sq+/1ya2Cw4uVJbWBrVyheT2lkjiHRk3XVgdB0Cl1fjWrD86C74+Yp1RzArcc5/y4hK5vyM9KBvhjwVTCyWYeGn3pAtBr1JRP76UwNBngjDXtQ/NOLz9V9o9jFYQS/Ii3iOPcBnd60QaP1XPdPJ7syP1McVPt1m2XyzkVMkTfAs3e/7Q3ZuzHh/BS4A33BUy1FILuVMg1kAZX1jJm6FlTleBPsKDtSQHfdaRnUMGgK6/3kkRrWo7tScPDHZoVCx/OZdSiA27yIZu5JHotNQ9fCrzFYeh2RDz5KQ70iEymM2+bVLQ43NRjNHHA0p7TXOiT8rd5fJrEHhP5FW76Gi2utcPeI1/T2m4IZElO+PnmkswzLVG+P1MvoqKtlSfQT/58yEO+sYlcFD3ee2aZhRIKNZArCfnKOg6TGbcVpqK6of/jZsc4fvXMr7orfzrOgthefkNDFEjTMlV1D5VJbnKqjuL9bricDoHngYHX5mk45CtxUeXlPxq4IXw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	qHukwqI0HbwFeDgfwLin65mlCW698HFQJGthhR6RO3GJOA7pNB8NPsJUXC1ogqAsbocz7eCpiStesJsdigYkSYQOSNqjMXBg0yJJ27uuuGgEfDeYnAWHvLQMdj+PSRxJ10ip3HY2VnZgCnQSDR+LbYw08uZL4120x+S0lqC0pceQkSh7IvDbgeNd1Ifjhm6YIv03sQhDTTTly2XoVeR3m7icZambFcyKpVfskFdGaZ2e0xUnb7ap3XcVDGCfa1n/VLI3eXWagTEcV0bJHADSNu51PmHuP2QyvVldGoT/jBPwF6iv5te0e8tmzbqsdGEy8LxurrMMpFA3bhEGWGsDzQvk7US+/W1UBYQxpG27KMzV/tmKF5R0qg5YrSWhtGKOQ75cu7qCx48kJWDhHgnN+Jc3NRYCB6Ao8HMMErBL/09Tx+KeSDlBmja5uJRk/7q/
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:18:30.5512
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e864f03c-7afc-493d-9ee5-08df55ee896b
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4C.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3PR01MB9397

Hi Cosmin,

On Wed, Dec 02, 2026 at 00:02:46 +0200, Cosmin Tanislav wrote:
> Reading the enable value when PWM is in use returns -EINVAL because of
> the checks inside rz_mtu3_lock_if_count_is_enabled(). Reading the enable
> value should not be an issue even if PWM on that specific MTU channel is
> enabled.

This patch also fixes a crash. Without it, reading a count's enable
attribute while no count and no PWM channel is enabled reads TSTRA with
no runtime PM reference held, and the read takes a synchronous external
abort. Seen on RZ/G3L SMARC EVK with a next-20261204 based kernel:

  # cat /sys/bus/counter/devices/counter*/count*/enable
  Internal error: synchronous external abort: 0000000096000010 [#1]  SMP
  pc : rz_mtu3_shared_reg_read+0x64/0x80
  lr : rz_mtu3_is_enabled+0x54/0xd0
  Call trace:
   rz_mtu3_shared_reg_read+0x64/0x80 (P)
   rz_mtu3_count_enable_read+0x78/0xe0
   counter_comp_u8_show+0xd4/0x100
   dev_attr_show+0x20/0x78
   sysfs_kf_seq_show+0xa4/0x12c
   kernfs_seq_show+0x2c/0x40
   seq_read_iter+0x100/0x470
   kernfs_fop_read_iter+0x150/0x1c4
   vfs_read+0x244/0x33c
   ksys_read+0x64/0x100

rz_mtu3_count_enable_read() reads TSTRA through rz_mtu3_is_enabled()
without pm_runtime_get_sync(). This patch removes that read by returning
the cached count_is_enabled[] value, so the abort cannot happen.

rz_mtu3_action_read() also reads TMDR3 after its helper calls
pm_runtime_put(). I didn't observe an abort on this path. Since the put
is asynchronous, the read can race with runtime suspend. Patch 10/15
removes that register read.

Could you mention the abort in the commit message and add

Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter driver")
Cc: stable@vger.kernel.org

so that the fix also reaches stable kernels? The patch applies to the
original driver on its own. The sashiko review of this patch asks for
the same Fixes tag.

Thanks,
Ramesh
