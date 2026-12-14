Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249043;
	b=gH87hTEvPy4M1pRO6SchrSeR3KjdRKJnXS/5fj0+grYVgd9yzPPMPqNclJpd1dMoHgM7
	 PAPdFmIQsfR5aj+C1tK3OokmCdXjTLIm+55EDsBO66Sk7H39+WkYx4PO/kTJwXtHNhzB5
	 Uon+BN5XenDBjKhZByVOeUF6vZKFyj1ype1kvauX9VRO4CPu57XGk1gI9rErljfquVd35
	 m6lp964ots5iBw2jXMAh7+bYNW95f3tq/1CIvRV3CdpCbr5D6nTD/Hz07giuqqvajiEeG
	 zhierSNjZ3QHNovZ1cPK4EP1A0KoDYW5odUfuSj20IxrYCyZNjQitAeK+KE3Dp1qaXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249043;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:X-Originating-IP:X-ClientProxiedBy:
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
	bh=WcUj0HmN4/a6QECQZOhw66GPDg4or2pJE291aAJq6sg=;
	b=CuqgmQ1x0PuAmFY0DyRJc4qWkQmBs4tkK6h9DzjstIMdTxjvzXNtpezrfESavwHWujxs
	 vhgiCGJd1cy5HmzMhMcsa7d/4UlQkB0SbTy+QEiW+4uBRQNNNwfAv9zZ3tmoeVrLTCSGY
	 qlylacmQ6bezpjbBBrkGewv6RzU3X2sJ5vvl3j9F1BB0Ui8Q8sVyIer5NW5J8qmFwjoGz
	 nvJxxDmlbYfKFh+WHoicphuin+kT+C85JNxpzLSg9kPnID8BNGAFz+jbxUOnMrE70JMIv
	 zi3uT9enhC5FKr36AcUVREbaIhqNS30z/PJa0aKCHlgKwvAjKnWC+UxnHoOfHROPypg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=rtX15Qia;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.17
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011017.outbound.protection.outlook.com [52.101.65.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138E5606A31D;
	Mon, 14 Dec 2026 11:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=rtX15Qia
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QrYrnYx5bWe+9YzhkSH3fTK+3FkgtklvHZ74tiJdI70rECXrXvgquu2yK/Lhp1+iK6Xxouyej5DSgCMSd5i0YHteLfm9FC8cRgA+MFR2+elI904txzoVxvqS84L0BySBkAQsHBUv9n3VuOrJ70W/aRKFbflD3BDeZqWNDDcsFXbZqxGd5uv6Bne8FcuuTEJA2IHecbh9Ov/8Rg3VtLS4dRFVdqI8buValF62yDo1GAKPUalRKR/VplLRRzBNfvkes6v3yTyukyJ+BYUHbDZC/jxNA00t+K5ucrQn4JPShPRtqiga0Jo2e0g/zVsPYibNcKGqfSnvldSX8TrEt+GkBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WcUj0HmN4/a6QECQZOhw66GPDg4or2pJE291aAJq6sg=;
 b=Pv5TdVYTN4cLIY14vJCd2MpdIvXfijq/c7SgZ8jwpQbPYG0ey+TzdncoNqCVfbNTvGo6x2krQqL1TjtRiWdz/tlGM7MJwXYXeTpwYmiI7dwQ2ZbO03/CVzer4w/7G/2cqfWWZv1IoV47lqlqPpKB2V7Ef7BskCsiw0bLet3vr5MyImlYe4udPqbhBJ8liRQH5EbVX0uY4R7xSsMK4djAT7HV9vuVBmCI84hBCXI1rpCISEekQi3xNzofqxjcipwH6mc7Czcl3Fcxa7yxUtcfXHbxE1Bo74/Y+T6Gnw0ELOlbOYWCUL4BfMK8ywIWGPjN2+sUXk4s2qcSaU29Bmzqzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WcUj0HmN4/a6QECQZOhw66GPDg4or2pJE291aAJq6sg=;
 b=rtX15Qiar1MYt0mcIRDxMHSZQqRA9irnAyUz9hNT2ii44ebM8d+4mRxrQ3dQ66hPUmYeSyxVzOKPOTBrBTCT9DlawsO/s/34AYI5+6HfooWuWRp7xDWWK1yPsYTj5jeyn4YQJ/SWLU+TalzjYjxH1stbA3E2qLA8Lt7YCtdI2C8=
Received: from DUZPR01CA0018.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:46b::6) by GV2PR02MB12460.eurprd02.prod.outlook.com
 (2603:10a6:150:36a::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 11:50:37 +0000
Received: from DB1PEPF000509FD.eurprd03.prod.outlook.com
 (2603:10a6:10:46b:cafe::2) by DUZPR01CA0018.outlook.office365.com
 (2603:10a6:10:46b::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:50:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 DB1PEPF000509FD.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 11:50:35 +0000
Received: from pc67007-2609 (10.4.0.13) by se-mail10w.axis.com (10.20.40.10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 14 Dec
 2026 12:50:34 +0100
From: Waqar Hameed <waqar.hameed@axis.com>
To: Jonathan Cameron <jic23@kernel.org>
CC: Arnav Kapoor <kapoorarnav43@gmail.com>, <kernel@axis.com>, David Lechner
	<dlechner@baylibre.com>, Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>, "Andy
 Shevchenko" <andy@kernel.org>, Andy Shevchenko <andriy.shevchenko@intel.com>,
	<linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] iio: proximity: d3323aa: reject negative threshold values
In-Reply-To: <20261212223136.24df5308@jic23-hlaptop>
References: <20261212214426.20708-1-kapoorarnav43@gmail.com>
	<20261212223136.24df5308@jic23-hlaptop>
Date: Mon, 14 Dec 2026 12:50:34 +0100
Message-ID: <pnd4icg13p1.a.out@axis.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: se-mail10w.axis.com (10.20.40.10) To se-mail10w.axis.com
 (10.20.40.10)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB1PEPF000509FD:EE_|GV2PR02MB12460:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c5331e6-3745-4347-4bd0-08df59d8771a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|18002099003|22082099003|10067099003|261021135927099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	sblU+DIsROcwXRJWOqL007DR9EZuODNh5jX9CSeHXIPGP1/E+a+muP9AjycpdDQAu/2FnukXQAquctLLj+xBrV+qrBtUlQ2xcXnK3mnNsVy77i2qUzZaWkmK3MbCDFF+hE7b9rVdyAgMuejCuex8e6yUptowQKMCTpDQ2s6cdqTvUCjqmFihk4wXs5eZE2VkQ1GtDqpqDPS9weWYiOO9ypbCMACxWA6YK8eXipl8P7CXcxbJer2J5o4zoY/6CT5KyK7ZqlIys6TKjBwl/L7TjQrhPzORVEUHCA+4lM4S7AU+QgptUEDGEQLNl19UDOOv91gNF9+GQzKe63KlWtxBnA2qJLVdQMy7h2YXPFSUgVF8RdOspex7bXcu2GonE36PnUVW+nDZd8nKxd084kDW6CrC2FRsxr13nXx91ueKzr6K+XqVSuVX0CT204eW5zUg+gDJoPZVdtm8ejZ3gvAcLl3KlDySzbsG7hleDwqEoYBf4QPpt/v3Dz9S7y2qlmz35LQpiiPh09aEG6WY4zlrsBliz785jwPZADGKV3vavzSV02JizPFOGCRaDp3VLQzIHJWfiZApKHwI1iN6WUg9VNflG0/eqo0XDs5fl3Kq1CNd1Mp5DVaBLoSqgPyF2o4AtV9iZ3RTdwa5FAViY5yiCB9odJ2M0xpcL+nWriw5OxTfBvCUgDygT/3ic4nh81Hg
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261021135927099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	A8N7n7Qo8E/OQsciqSH8UazQy66wvGOsoUFRPZl4sW95yK9tAOTBveRu9vN5VyVE37yu2A2EqLU11RUXxUHY5XY57R8LvpNhnLw3aQOKebTqGNjN9REluObgna+zHuMac+gYB8KO/vB4prVBQHuk1jMczi64QLXAKcf2nRc0rHzOEfwkW59A8oq7tNprV58DXWo6SLEx/mD6sfgFQNSKzTPhlpZSzChhoBeIiRhCnfrRMAqdWrqSgSTVXwrLg4nAu0e40n82zP9TOPcsNkDihPywbblhLM3acCxcVM5VYmjsJeeh9QnQ6bGLd0zFwXgfgICfiAA0Df6HrRV+5hBxGZysxNzLdG0KKHdRMXYrkTYXdopcqOnRmEG1p+jf1SsmlWAPbvN3Qm9O3emEdcdIT4SdXOgZ5i4NFP+wrMUNqjSH0uATXq6gIrO5VaCurC2K
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:50:35.5382
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c5331e6-3745-4347-4bd0-08df59d8771a
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB1PEPF000509FD.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR02MB12460

On Sat, Dec 12, 2026 at 22:31 +0000 Jonathan Cameron <jic23@kernel.org> wrote:

> On Sun, 13 Dec 2026 03:14:24 +0530
> Arnav Kapoor <kapoorarnav43@gmail.com> wrote:
>
>> d3323aa_set_threshold() only checks the upper bound of the threshold.
>> A negative value passes the check and is then converted to the u8
>> detect_thresh parameter of d3323aa_setup(), so writing -1 sets the
>> threshold to 255 and writing -200 sets it to 56. The conversion is the
>> same on 32-bit and 64-bit.
>> 
>> Return -EINVAL for negative values too.
>> 
>> Fixes: e3d455def515 ("iio: Add driver for Nicera D3-323-AA PIR sensor")
>> Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> I mostly think of these as improving on user friendliness rather than
> really fixing anything. 

Agree!

> With that in mind I'll take these what is currently the very slow
> route and apply the to the testing branch of iio.git which will get
> rebased on rc1 once available and ultimately go upstream in the 7.6 cycle.
>
> Applied like that.

Might therefore be a little too late for this, but for the record:

Reviewed-by: Waqar Hameed <waqar.hameed@axis.com>
