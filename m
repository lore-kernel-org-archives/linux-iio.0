Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797933579;
	b=ZpXWKKjnVyToauJssls1PbreRkmBQWkrsTBtv4PkwgN50MijMewRznlcF9LKUgCiDaEJ
	 vs+e2Ue6vDBQn9zUn0K+xaT42xwIOVY2IrT5kQA4p129aRWrXreeuvLyRWN0Ttl9La6vb
	 28NHOS/s1B6owGiztnYMc2Vlvzi1+LyijEBl5db8jvKUlR/EkHdUOLpqmzRYlUfUl+Cw9
	 gMtZnu1SQJTWrz1tbSL0bgpGkuGkxNTkGquwlTzKYqnvwKgC0RHgQ2T46S5RpZODZgsxn
	 KJODgdp3Z+odi9O8oah/iOprn0+l+6M5PhEV/NhaPW+91nAj555z4BhlA6sbxCnv1TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933579;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=JZp3fKtJ7Ia8UxEjjacrl5NaU4ZUCbeSMuCfoMuBvh8=;
	b=xJmbEFF1zZ3zk827uTZVl0nMsDZmrRaqyzmJrgLa162JFT9gJI+4unDItnifCUK8r6Ba
	 N53URfg3OY6dt6VtfVYVJ3fwbgM9xSawZAQBVtHyyS+zm1pfPaJyAChgMUn79ak/s+lCj
	 iuf6m3hgbcgIw1Un1RS9spOuGZupuRJ7Ad21BkXWuGQStUN+1k6TeoazXQYWPCczVEh52
	 Hzo2Bs4Uh84JD7uPCtZ75QKF3m4yN0JGvYgc4zNiU4jGnyt+iNbluDDP4B1GRhy/ffj7I
	 64PDVcmQyj5awsm3owZGAE572WUollFiDULoEV4SArpwn25gDFshAhI1wVXXeiVISmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=IX1l4G7Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.22
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011022.outbound.protection.outlook.com [52.101.65.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E609606A687
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 09:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E609606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=IX1l4G7Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GeAluLYmBj3spKd0ly+u915I7yySAwYUo5p80HHXhRHBZDTqdCHEiokqh3VpIoUs6iy+wYe+20KDq17+ccWNC4Aya1gMY8fwqEV2d5GvogIKVNxklBOqVE6jHumTa0eeoBQdLvWiXFCMIp8w1J9OfyG6OcHRoauhxiI3Xlk7adPJlDhEq0FywzJIu+QhAZVVGvPoFZ55tilb/cED2TnY5uBzsxe9Mmj8J4zZ1RKSjGgOdXoOds9q+NrTp28TOkNgc9sjXfPvJUIftEkXqtVaaH0QVX+cshEPer+Wb2N252352rt9A0b3rFKG7ocaecGbTiuULcJfwMmHzyIpxkDSgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JZp3fKtJ7Ia8UxEjjacrl5NaU4ZUCbeSMuCfoMuBvh8=;
 b=CTr3kIfQg+ikTM9eEEazL+Us4yQdE19y9HiNPkaGywjlVdvValNRkZWomCxic4gxPL4KKImGMFIHiQiq9YXwAgE55fVS+Hx2ORC1BeXYQS34/P3d73wI5dmNsqJGaUUri/s+0Ne9ICspCyGSccH7DNeoujEjgrsHh/cnn3vSICRVz5jlgMMq3ToVRfWgsXYhMOR6nxmn+ffkkFJe+FbKCVzyrQI0WKWPj+6O8G8vXkU/1cIW36m2czfuD8yjQHmMttFj7xJKd0enKZ4SDfuhrgvY+G/QzdrowTZepel57M7/EKTwyLhglCcK+szEQUe1UuY++XMqjM2eOb0F3fy3lQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.205) smtp.rcpttodomain=intel.com smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JZp3fKtJ7Ia8UxEjjacrl5NaU4ZUCbeSMuCfoMuBvh8=;
 b=IX1l4G7YKRvPAp+a876qh6YfyVWT1WqAgRWt9gG94TVpEtFqwOAy7cyl55rj0iahzVCEgH6jYXNEZ2Jncppvp3E8/YyV+ssWvk9nFtw+oEnmwmrhQ7J375OMvhiCZHv7C53dmCaPorV0r64MYbmGmkJh5NkL+PEzFzCK4GbkEoee70UxtHNMK4+8utB67YUE0MuYTgPDaqfXSfjj7+dflwFzrIo6h1JVh7bVFKpxyklJ13GMNonQM3ItEC/Tu1hr4xdWUH7PYg9//NFk2DpN5oflTfKC7qsDtMUJIKXMC/maLhCFaPyZRhmHa0ovL1Nc3xEQ3ZadXuALVMphDybANQ==
Received: from ZR0P278CA0121.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:20::18)
 by DU4PR10MB342396.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:5d4::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 09:59:35 +0000
Received: from ZR1PEPF0000E45F.eurprd04.prod.outlook.com
 (2603:10a6:910:20:cafe::55) by ZR0P278CA0121.outlook.office365.com
 (2603:10a6:910:20::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 09:59:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.205) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.205 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.205; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.205) by
 ZR1PEPF0000E45F.mail.protection.outlook.com (10.167.241.55) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 09:59:35 +0000
Received: from RNGMBX3002.de.bosch.com (10.124.11.207) by eop.bosch-org.com
 (139.15.153.205) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 10:59:16 +0100
Received: from SI-C-011FT.fritz.box (10.142.205.55) by smtp.app.bosch.com
 (10.124.11.207) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 10:59:16 +0100
From: "Ponomariov Pavel (XC-CP/ESD2)" <Pavel.Ponomariov@de.bosch.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
CC: Jonathan Cameron <jic23@kernel.org>, David Lechner
	<dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, <linux-iio@vger.kernel.org>
Subject: [PATCH v4] iio: light: apds9960: Use modern guard wrappers for
Date: Tue, 22 Dec 2026 10:58:45 +0100
Message-ID: <20261222095846.3850094-1-Pavel.Ponomariov@de.bosch.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayXCPKF9z2KroBWf@ashevche-desk.local>
References: <ayXCPKF9z2KroBWf@ashevche-desk.local>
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
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E45F:EE_|DU4PR10MB342396:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a294395-e842-480e-9417-08df60124892
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|18002099003|22082099003|10067099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	yjucds8R7nNqyS1AZTlOD/nsc3GgcuvoOPDu8KfJCK7X1hUh4ZAW/CM/L0cegb1+LHVxD6dO26Djq0Gs/UAcvJx3tUERngJcln5W3WJDr4g1mDKSWVpIAciGbPUDTwnU+qSiTPQ+jPMX8vKS5zUjuCTJqOpcFntRDn+5I9+4VfunVaFo/uxvFdvg7vfBQCmoceLPlYNSUsoHtjQ4LGQBPdyp2IX9gJp5u/p8y+kJL+dM34Xkf8vzt8ju/3lvtqHaxUVndG+Cpd3HTZoqq8B3Gq50b8jm50kjiv3iRFG9KULt1y0urb6wRatSWalqX4QWpPv8/1iTYI4HAznKCgXtqxnC1AtB7iHI8uf4zqldC0uz3+MFtE1EBijzrvNYtk1QLhUzPmQqOnyRnKrrTbRg5hkX0ETDH7W76hPO1L2BJlbWExKqv/GHW7to/W3/4zm6A2SDKECHYzNjXzCSvoFqE+Np3aP7CLIhOOIL58IYwEbg4Jg/MCaehCP7ycR3vsnJuBISXwPuoP7FNojEQuFeII0Go1h0VJNW9GR4l7zSsViENyayDcR0x96vyH6HG5lXYmkpJiuyzHxJTFR9diAq+GG9F6vmP6tP0/BIn8eO+CcpWrxR+WQ7pBm4AcPZtGaHDcs0wxU7apMhYwlnJ2VyobC7IZX5LuojFYGn6MFXxFeMzg2PcY8TDyzcXFA26fRbvrnazpCccmOckzfe5t0QfQ==
X-Forefront-Antispam-Report:
	CIP:139.15.153.205;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(261022075727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XNN4S5E0g8a4RCumDwjAXu+8SNYvyzCTYQkainN9P0g0jXhxUYf8ASM4A8iC4AwreAD6xDY1IDAbPZvTVpsHBYZNbtccNNHJl+fJfWM0vRSnFvCez5s6OoyGfxJVCYk63RvWIAesGrhemXHd+/wi8BfTpz+1l0l9van//n+JZ+E7XYPR8S2nAJ22GmtFzBRwKI2rQ9ii0wUmeKOJnKR9xm0o+5Yhrl5gy5Spe/5PiVNhF5holF55mcZgKXpPAO8LtsZmRNIMcQOBxS9hubdXSJ2NWZp36/RGQxo7bE3cBRfRnxz/MCvOMmntKYza69s73T24k2DqPUPqPmkFMu93CxkKsrGQX3ZZe88xpNsCUDqgCvz5otUInk+qFlMrMJj5VSPKso68qnPW9cRevHvXQaFSFTClE5q+1le1ndK4tPdqJS1Ljqap9GfdZ4uAcqYc
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 09:59:35.2360
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a294395-e842-480e-9417-08df60124892
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.205];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E45F.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR10MB342396

Hi Andy,

Thanks for your review.

Yes, before submission, I've compiled the code (on x86 and ARM) and
tested this module on BBB with physical sensor connected to it.
Next time I'll explicitly state what compiler and platform I was
using for testing.

Best regards,

Pavel
