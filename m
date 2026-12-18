Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797616490;
	b=lTPqx2bzmPYJkHltw+SPHojy5EBleb2tFaq7tMfW+nVYA2Wq1Z4uTHxBmiOY3WSrnsTC
	 i5qcl+HoReko1BScPF5JHbJlrxA3DB4Tvnr11tIWFgAoq0X/K+SCFPUhEwEwZ2XZFsPfT
	 5HSteOFBnD0rwzT+U5AUC4R2Oj9dWPCNTMVNRPo1yE4D6MKwX4kHal+MHK4l3MNZkFi3L
	 ktZ4HX2Q9cPIqijjXF87ktChxWv3+83BeA43N0riVZc/TxAmFqP9MS3mwwIIPSWLB+tcF
	 AEAgPD3uJdVvm+cdwrynpUoWVCf9acbRjgsOZOhA8jPQmkoLoCC/Yzgq5dfhiCaVoyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616490;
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
	bh=cMp9u5AUe6EnFc8vAEPecc8/bhVaMolEiWE21M1ZRDQ=;
	b=S2uHaO2RIfwKkgG6owH8YIYOEuZpVZZuBrFIybHsGBEhD2kVTGZ0vQfH4gCJydhnPxap
	 21hler/dM1agXO69ojrWFmWu0PBVkcujhD/kOUPrMGlEPW1+YZf59EJkDtaY0kiih1n9o
	 JXs2Y3hNJDtn4SoJmAGzP3a9YLwRLbC4eEv3lMzdvVwKKD9V2CY50s/zqtQ/gaHPTzI5B
	 JacR5kT/1UQCzhUCssKcUUoC958vK43u+d4fEqoaUrZmXsgOBzRJzs+l1poTvNmXOMinK
	 BKDohmCXkcv9WinyA3REXGL1rB1/+XjVEv78aYfBKcWvgl6VSTbPEfqTydU4BDvsIYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pDpr4x8k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.50
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011050.outbound.protection.outlook.com [40.107.74.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06C0606A32D;
	Fri, 18 Dec 2026 17:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pDpr4x8k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wmjhMTZFu27PqUEr55KIyseKTMm3xpwFWANjN0glf3yFVQPxtW+OEj9BFMT6DMwGXp207BWSk/hQcOoCASZznm/X68IBdgcKc55oBKPPzqzuZ6y9kfk0BpPPnYnacGJsreomeXK+68Ia4CgiTSTAlySao58CNO7A+kP2E+qQm5DD3raJinXLigaY7ygyNINkUWDOKMVyVwt0aPvowgTiyEP/naI5tOz2pn3OywB/mSeH/Mtr+X5jK/l8OInomBYsakdg4u1QiKTC9ixzaKKlNKN8lwfDcSOMNw7rvO4cTQlsyCI/V3sOtDRcwVXy4FyJ5g7KaTsLkev84okSaFD91Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cMp9u5AUe6EnFc8vAEPecc8/bhVaMolEiWE21M1ZRDQ=;
 b=JCvshDvGF3Qs/JlytnXG02EtXDOlw5YPkv1mngdFWMyq2n6Ft5f9gFBvL2rOB+C0hPGYdfl3BimisFBIqFM2xu16b0qLEeSAGU+FB2Sibo8ke00/L8LKznK+4u0PqcosM+uqcx0nfWIsh2xJ4aoodJwoSwLAzGxdFCmVlDKyOfg4BJ1watmNWcSVBBZ+1ZS+4i//HheATmhF+xaSwGlYfI0Pw8+mDh3tKldUJJruQr/6VDdi9Rbuv2AyjvIsL2ZJEYczQ1A+KQDD9uTJzroPOUKxI+HJFO0k7xw2YLJetIua6Q2YthIaTnmkcowHiXI+UmEGvxuAVZYbjW8qTQo8Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cMp9u5AUe6EnFc8vAEPecc8/bhVaMolEiWE21M1ZRDQ=;
 b=pDpr4x8kLtDRilLVLabRjyWCFdJOTGxLbaxZ1aFxcasiYu9GWolqnlU/BMv6D5nP0SG2u5hizCUgRWgtZa1M/EBd7JPE4YAQsEU9G2BGFp0bi50UNqxEzggjtMat7VEbdKDK47MXpLJ0DtoOX+IZ64QSqJoSIGjuhO52msJgMR0=
Received: from OS7PR01CA0010.jpnprd01.prod.outlook.com (2603:1096:604:251::13)
 by TYWPR01MB8364.jpnprd01.prod.outlook.com (2603:1096:400:177::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 17:54:45 +0000
Received: from OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:251:cafe::92) by OS7PR01CA0010.outlook.office365.com
 (2603:1096:604:251::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 17:54:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay005p.adwin.renesas.com; pr=E
Received: from ejcrelay005p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D20E.mail.protection.outlook.com (10.167.240.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 17:54:45 +0000
Received: from ramesh-linux-pc.Home (unknown [10.24.8.149])
	by ejcrelay005p.adwin.renesas.com (Postfix) with ESMTP id AEC95300028C;
	Sat, 19 Dec 2026 02:54:40 +0900 (JST)
From: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: cosmin-gabriel.tanislav.xa@renesas.com,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	biju.das.jz@bp.renesas.com,
	daniel.lezcano@kernel.org,
	tglx@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	magnus.damm@gmail.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Subject: Re: [PATCH 4/4] arm64: dts: renesas: r9a08g046l48-smarc: Enable MTU3a on PMOD
Date: Fri, 18 Dec 2026 17:54:39 +0000
Message-ID: <20261218175439.113285-1-ramesh.shanmugasundaram.vt@renesas.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <1b8366eb-b241-4c53-a72a-a0cf6bbee2f7@app.fastmail.com>
References: <20261216143034.135345-1-ramesh.shanmugasundaram.vt@renesas.com> <20261216143034.135345-5-ramesh.shanmugasundaram.vt@renesas.com> <1b8366eb-b241-4c53-a72a-a0cf6bbee2f7@app.fastmail.com>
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
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D20E:EE_|TYWPR01MB8364:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 49e165cd-56ad-4b90-978d-08df5d30003d
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261026121527099003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	OwfLHK/JIeNbG1JgtTKfqXaKiDaZKgWO5MuxO6Ckz8BPgH3N4Lm6g9n1p1DmoQI3jBM6cTB/HqmtS0FNk/DbRq1eeE/zNC6XVXWZIyk33xU/3pzqmrIFfEBthffyrpMBx9qTZtsv6fL2itNc+cZG815fWAv7krRvG3cFNR9GYu5pX+Pdod4IvyFBzOkz694owEpcnV7yoGlAXTi3Gtk+W6HxzkrkY792fjOl+cxyNU/wom8VQuWDRAoE3loyTkATljFXHhId4OfSe2KtI3UQ3zT7E2nKyT0hK8L0RwtdUOxwUsVfQHXsGfqmLlc+WcRFDYZBu55oIr9MkyknPiMVQWp0lb0DWs1APZmqqSWF+o4hxbR4mPO4HPO+kxbAqH4ZgQpHhZ1hvj+v6x4WCtRHtbfJbRxJmTCOqxo+F82pzrN3XRlzIeCUImk6fxV+/UQdSVgjD8V9rHGd2G3+wEnW8+61OYh5yJ33Qp2Bmf+gML8jSI/PX+/Wi2WoVlIWZzzi5R3sAKmFBa05OS+UEJHDlhVI34qFYaAVvGNoOa4cIw/iFfeEmkrT4rEK0uQb3LynPRqNtB8bUWN+12/bhgxurKPdRQjfXDYbRx1jSS4OKSdTaFPBctMwaFtHwpbndEaEr6cPI6sYdOu6sspzoy7cGifijUD+Ng8szrWxxWunfpq8IPwBy/PXGETASdmQlQ3Iv0NtIotMZ74jdYL3I4JDXw==
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay005p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261026121527099003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vbpLVjexsn364pYmwlvmvfQuPIBFPRp0+TsuzNURQFq++ajLbVNMlRsDBg6UmxwzCm2BgMJF5tCrXKZB9+TDCHJ6lVI1TlOY66yh0LdvUH8IQv0eJAsC4dXYCgO5njD4tj6/qsVLvojwkwFr429wrfmHwKRaAHotIFqYsVgNl0H8LG5PiKf2ks1c3f2G8J93ZgUpI3dl9ZWJwb6VCqLjT2/ToIE5BqF2+S8lFjecjUlQ6Sa/juG8n9QTgA4qHQlIdSJ5cBrkGyGBQ/7r/KsRC7xPyt5Yamr74lgxGPNHOi4LF7VqXRNU61myO1TVS3p5heSPS1A86kuS4SVOfKim36cITMNPFtbAxwgQ/Q9eyyKNL5m0oD6nT/PnychHTmY/5ZdAz8hixN6dtfydhlwRtWbD4gC6LHKZ1MsGG2F/AwfM7LFkKS6b5okiarIateP6
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 17:54:45.3111
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49e165cd-56ad-4b90-978d-08df5d30003d
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay005p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D20E.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB8364

Hi Geert,

Thanks for the review.

On Fri, Dec 18, 2026 at 05:55:59PM +0100, Geert Uytterhoeven wrote:
>> + *  - GPIO8 (PK0): MTU4_IOC_A, PWM output
>> + *  - GPIO13 (P84): MTU_CLK_C, counter external clock input
>> + *  - GPIO10 (P85): MTU_CLK_D, counter external clock input
>> + */
>> +#define PMOD_MTU3		0
>> +
>> +#if (PMOD_MTU3 && (SW_SD2_EN || SW_DPI_EN || SW_GPIO8_CAN0_STB))
>> +#error "PMOD_MTU3 requires SW_SD2_EN=0, SW_DPI_EN=0, and SW_GPIO8_CAN0_STB=0"
>> +#endif
>
> GPIO13 routing needs SW_GPIO_PMOD, too.

You are right. SW_GPIO_PMOD (SW_M2_DIS[4]) enables the level shifter
for GPIO8, GPIO9, GPIO12 and GPIO13 on PMOD1, so GPIO8 (the PWM output)
needs it too.

In v2 I will add an SW_GPIO_PMOD macro, set to 1 by default, require
it in this check, and document it in renesas-smarc2.dtsi next to the
other Carrier-II switch macros.

Thanks,
Ramesh
