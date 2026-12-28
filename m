Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798482029;
	b=1jGVvarwRXBK4Z4hThPvGvNGvXrMuSfJqBc9qZ6Tb7BNa6T7j2xA1XWNWX2qc4ZBU35S
	 abnfFjkeVjS2wS6F/MEk0FGHDxDEJ/YnbSWEvq3yDBdbqt4PO1mCtaPrTabu7B5Y+103Z
	 tT57qvFFpQL2B431eAnTy+vQF4Cq4DF3CucEEAxOQoW86k8jcee7pWt9PHP1dqo/0xPrl
	 pQal3YMYvjm69ZHUOQtQtiKyjgY4bYNpjcekXh/V9tn+qycX/+i2ToHlSPkQQJh4iXRcQ
	 RaJY+YsUEK086oW3DZzOB3g1hY9DQKtmbM+MpUF1poWytcwnarLHOUQgwP3iJImWcvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482029;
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
	bh=gErvv+LeYMLKfirHL9D80XZWVXasFZq72uBD5Y6/rq4=;
	b=BJqt2GZ8a9wSpDCgSvqtmrujliiyU2KnM0D4pOTBKnBe3DBKp/+iXRxUo+OAAh/vI7Q6
	 5xExbfB5Hnq/M1XS7f2lFKagaqItG3E4rkQGdW2wRZ9rX0gFc+y96OwcgZBsj4rAg7SQl
	 cALXfjpsCFyYFsYXfO1kZRi0sunGd1XNsS+4xkFFM3JcprHB1lxtZ2UrYQfTD+1UzANMf
	 Gwx8hlfkz9/ku+ZtyJilaLnBuFuBQJFVIbAqg4bl1vBjMK7vXAjNVPQ/bzGqqjkbr13xO
	 eeWdvmyAvgB7QGGNb1N5dT+MyrBY1ihUrifgm+pRqfuKBDhKO5hPPbciogQTNqjzwcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=de.bosch.com;
	spf=pass smtp.mailfrom=de.bosch.com;
	dkim=pass header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=NwxZO9Gb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.26
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012026.outbound.protection.outlook.com [52.101.66.26])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DC7606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 18:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84DC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=de.bosch.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=de.bosch.com header.i=@de.bosch.com header.a=rsa-sha256 header.s=selector2 header.b=NwxZO9Gb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sgQJVdwsUkDUyViBemBJ0h/wNWkp5k5w+zf7vHLCPrO75h3TEi0OXi5yW9VYg6BhqTXBz1pzuKmho6xddaUtve8eoExItu/bQYoKs+xVfpUvTY7hqghVrOt9ezOd8kqImcgWxmTZfk349uCoRjQoybowqPhIX8Do5vJviEHeGkj4oZGCiSSMmTYCq71u92b/0Q/vvbqUXZrxbXz2Y4khA1Ssid0Ivla9i5O3gXPb4uudwdvWYFKE7gOhDD7Kja4br6CKx3JySzrFT+fv/hmppCfNUKrz2uD6c74+ufUhrEdpd5V4b0hJdwi8MgxXiN3Sh1FIEz1Jv8H8zLxIflyuRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gErvv+LeYMLKfirHL9D80XZWVXasFZq72uBD5Y6/rq4=;
 b=k671L0MvNnp4e8f3fzV9TwnbZg8OrAgKXAASjVywpkevFZoTjnl5Ti+RD+WZN91QgebkK8WJ2nW9WfB0Z6Ey8EqfelIroLu2JxlqUkqqZPcLm07j0v9xo7C8ZQ77dxn22RFLcIyBMrX7iRSelLaISz2p/QDquMOXpwnxxi2nIsSn2S4oEloGHw+bc14hO28HxQsjzSTloaUKvP7gBdnjpnCNVjyymu9xvPWgdXagUotXFeVMZv/1vsOwmawrscKDr+k/c7/Sjhkh5tXj9bc2lDIOfY1SQAqR3J6VliV0JAAqxfVIn1O6q4ByPfihkTPn1LVrO80wYG3Nfr5vsi2qSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 139.15.153.206) smtp.rcpttodomain=kernel.org smtp.mailfrom=de.bosch.com;
 dmarc=pass (p=reject sp=none pct=100) action=none header.from=de.bosch.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=de.bosch.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gErvv+LeYMLKfirHL9D80XZWVXasFZq72uBD5Y6/rq4=;
 b=NwxZO9GbSz0Z2Yzm6qaXyV6XOZYjOHcBMEN1WUq7cPVBXZrxxG7rs3DAPRMewNtIS4PqCl+E6nzVZCUo9y1c05MqjBetf2RJlsjWy8W3/OFn8Rzq+QwiNwFsabm9Bl5badFAuguLTJYfiIg3wBajFq4fFG2UKsemK2Nr/Zp7+8ZWguSt5sk+2uIlqCR89zsi19XjytXa84qSz2EN5B3jFiIKB91NHYzROIpIHerCUHu24sF4su+TudcXxGTgMahUEnYgbdLESS5oGQmjOCtYQgD5qYtPpcWY4UXYkBWdFq+2DYZwEJ1k12WGKnAx26vTHfpZPIlLZkJ3h8/F/Wrzlg==
Received: from MI2PEPF00000B7C.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::40f)
 by PA3PR10MB9312.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:4d5::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 28 Dec
 2026 18:20:25 +0000
Received: from MI3PEPF0000848D.eurprd03.prod.outlook.com (2603:10a6:298:1::54)
 by MI2PEPF00000B7C.outlook.office365.com (2603:10a6:298:1::40f) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.755.14 via Frontend Transport; Mon, 28 Dec 2026 18:20:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 139.15.153.206) smtp.mailfrom=de.bosch.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=de.bosch.com;
Received-SPF: Pass (protection.outlook.com: domain of de.bosch.com designates
 139.15.153.206 as permitted sender) receiver=protection.outlook.com;
 client-ip=139.15.153.206; helo=eop.bosch-org.com; pr=C
Received: from eop.bosch-org.com (139.15.153.206) by
 MI3PEPF0000848D.mail.protection.outlook.com (10.167.240.148) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Mon, 28 Dec 2026 18:20:25 +0000
Received: from RNGMBX3003.de.bosch.com (10.124.11.208) by eop.bosch-org.com
 (139.15.153.206) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 19:20:25 +0100
Received: from SI-C-011FT.fritz.box (10.141.134.111) by smtp.app.bosch.com
 (10.124.11.208) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 28 Dec
 2026 19:20:24 +0100
From: Ponomariov Pavel <Pavel.Ponomariov@de.bosch.com>
To: <jic23@kernel.org>
CC: <Pavel.Ponomariov@de.bosch.com>, <andy@kernel.org>, <crofts@kernel.org>,
	<dlechner@baylibre.com>, <linux-iio@vger.kernel.org>, <nuno.sa@analog.com>
Subject: Re: [PATCH v6] iio: light: apds9960: Use modern guard wrappers for locking
Date: Mon, 28 Dec 2026 19:19:54 +0100
Message-ID: <20261228181954.3514214-1-Pavel.Ponomariov@de.bosch.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228131729.42ae4528@jic23-hlaptop>
References: <20261228131729.42ae4528@jic23-hlaptop>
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
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848D:EE_|PA3PR10MB9312:EE_
X-MS-Office365-Filtering-Correlation-Id: 9cfeea7c-8658-4fa1-c1f2-08df650f3e5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|23010399003|1800799024|36860700016|261223233116899003|11063799006|261022113327099003|56012099006|261026121527099003|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pprnjt4KpjLQ4pwyQjbrmBgO6yC4oBC/UvsqD0z2OwL0if/mWNtjORu3INsKlNNTZR/QwmxS6MDYTekBHeT+2evT2EQCQUz17oqX0eVnaqzpd1QVG9j4jwjdwyperd6KtDU5Og6GIXP2uTowFsekbgISxFLDZvrNF3eK5bMyO4npllSn0uW3X1bf4BWxJgpx8OcIORUEmSNQdx5oObO6RPSIdmKudjB+rwd+N760Hh9DnNLQiUPZ6qsPvYoiLdrZMSVB20bG/h+uw8pvAO2TFKsc5bCkq8QX+UrbqZrMu8wJh2ssRakZ8HTVU21318cXs+Ew8sgYUtU5DmUvD0IPilEiChLjFgp1zLJcTuq1cLWBBrJ5NVz/UKt9FpzuCxYfbblmVLObqkE/9efBQgr75Fb6utBmcGTiO6oT+b66m6vadbjNvgcalu0WiQNFJch0uuS27P3yeT3tvJIPX954wsPt//FhYbRq54DMEhEml/NWaj+abJVavTcaPM62CnTXeYtP3aq/Fq/2xno/RkrFMpvhBmzcwQd1eLxQIJzaeo7b/QwdWs9LUsyBffcevpPIFKmaMW9Mzh9hH8EFnEpSO0ty4Rahk5mV5yMjLjIiRAuSjBLZ97JKg2sUyULwpuNHcf6M12rMsLgprUIha84JJyvQtKOz8whzYlsHtukCxwJY5w+5oKbJQaY/1GePLq1Uog7CCQTgn33D6oaHDXUgLQ==
X-Forefront-Antispam-Report:
	CIP:139.15.153.206;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:eop.bosch-org.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(23010399003)(1800799024)(36860700016)(261223233116899003)(11063799006)(261022113327099003)(56012099006)(261026121527099003)(22082099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	54mZ1Ls/zLKhDjhO7Q7Cvxl1CEnzNizeTfVYWdWVEkaJf9wqVJRC+SH/c7YzEE7ho48PTsp/ouElE22H0HpCD+FJbXOQasLbHAqqgue67/mUv7pqvYNW9AtUGFpIY9Co/fRQrBZpW37ln0YRvQTzkAQnY6zZBiZBM1UzLIjQ9jiFWUuSufbRe+RRMgq/7GjMYzXOwK5FySccTfUHBMWkRJ6rDZffMHMFN+x6cZFH1Lj3peHfcWdeHep/gbvTDoF9zt7Hjpq3icWYaU+NNvXbY1Yx/Ho84sc0PnQFa4SZSggUjAxAJXYfP7kwHc8x7wMfwY+ANfebIlTpgyaK48Sql75U8SrcA4S9BR2/iOQ/dV2HB1Nd9HJzqWHoC6TMItsaBwv9sttt6m6cc1vBHTzLl91ID8bB+VUAQHTy7OoqPwDBb2GTeJvulBLCSzOSUFPJ
X-OriginatorOrg: de.bosch.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 18:20:25.4383
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cfeea7c-8658-4fa1-c1f2-08df650f3e5e
X-MS-Exchange-CrossTenant-Id: 0ae51e19-07c8-4e4b-bb6d-648ee58410f4
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=0ae51e19-07c8-4e4b-bb6d-648ee58410f4;Ip=[139.15.153.206];Helo=[eop.bosch-org.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848D.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA3PR10MB9312

Hello Jonathan,

Thanks for the comments.

I've fixed my git user name and removed my department
id from it (XC-CP/ESD2 - is corporate department name). Should I just resign
and resend the same patch with different version number
or should I do smth. in addition to that ? I just want to simplify re-review
as much as I can.

Kind regards,
Pavel Ponomariov
