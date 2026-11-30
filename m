Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060305;
	b=MqxWWAXtsMFNBvfM2kAk8gMFfzODCCnr/q08Q7bqHmN7v+GqpYgmtUi241yacYCl5M2m
	 3Y+mDrYaMfa8lx8hb3r5k9QK0ECUio+yj7mcYos10apI7rMz1NTKpSpo/XrEg9aNAPJrz
	 P2Xjm7UUMiraeogr+7HxjQAVGduH5P9zcQZMcE7Cb99ZDWQkI0RRI9YI+cjJviD9cmyl4
	 Utxw7KyPPAEnZg34kBwTADM5shsbAsqHHciNkYPNhyo7Ym2h+Py/MUrrYkR0o9YVzJf/y
	 iLuNciJK+rFPLLjJTVB6gu53A4GMtXvaorO9erhgXXvM5pAeGHrpK1YJpgEJHQFkflA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060305;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:From:Date:Subject:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AEaDgyEbNv+CsuFW14ABqbStBef6Q05QMcDvSeD2Aw8=;
	b=pRvuI5nsXrQ7qo8YCfLBlCl63nztW6rBUBz+KeZcfkueizstbsN1bz//26yvGZnP77tx
	 ULhYzypcgPbiIeqSEXlW9Egxk0RvW9WzWSnhsrON1VgWuhsjRJnb9diqylxsIB31tt2IV
	 Rb8+qxpgx/w4zXfIje7s/p5ppfEi/pYJmNOt5W2Q6Vrnf3PWF7E5+K1RzzXOjVFQm4i13
	 AegHapSNMWjp+9dgIq5lzMoeaA2b2p2I5Bnqhbj4BhbuyKVhnQ1bY2YxpPFctPw66vmDZ
	 /J+c3zOUK1IsIrQhPQ5lvW+LqRdj19SsO+40Ri2MvvPWd5GXeai+fAJGU10taYK3CBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=h3ypE7YN;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FSsuUYcl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607C1606A320;
	Mon, 30 Nov 2026 17:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607C1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=h3ypE7YN;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=FSsuUYcl
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkd081969612;
	Mon, 30 Nov 2026 12:38:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=AEaDgyEbNv+CsuFW14ABqbStBef6Q05QMcDvSeD2Aw8=; b=h3ypE7Y
	Nx1DiJ6IRhwgiAaKpm1YIACRbjNkKhl/LUxDoow9hDRfG5SL3MmIE8I9ISv8OQE/
	AsADOB5iVrI5pFVjAR2kNW6FHg6zEl91DbNhQBASv/+9kDArMrVFoM0SflqhDfF5
	ormlyiaiwfBUX28V/OTupO53G2Tx5Xq8v9ayb22LaIeABzmHYi356DRhfJVTGquh
	du+/0Seb94Yjo8UlNEy/jR4y+HjderJ033kgUra4dT/HQ6bq+GYILIJ6vonrg/rM
	Bp3cd7jEueqSrDEG4RQJgW+TAd+9SNp7SU6QBsJST+4Ppka7oiTmBBPcO7pTBp78
	b+LxVD6AMlDqV+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=AEaDg
	yEbNv+CsuFW14ABqbStBef6Q05QMcDvSeD2Aw8=; b=FSsuUYclsjMVc1uj7Fa46
	7n3mbchmytwfVrK4v3sJs1pbMOOEsclYOEiR3GjS11uiRsbPzyPR7bmq9H1f8zdp
	UDvygZCiv7GhSYmZ0e9Od1o7yY7XTIjCmduLsjkuKcm+j6SPB6IMM8eOiZ7rGt24
	WZzHPL+FY0Ch10TGP7U2gvFbmca3WS4K2ZaCHB03SYVSfFRdYwNZRtRB6s++b5Qo
	HnAXfeyyAmLV6zFBAP1lUKz+h4LyL/YEG25ozp0LIUtbB1YuMHLgp/lkuHkrN/We
	vkS1X0lzJJTN9ddjE6TcQWpb9yG2Rd1aV5v3BBtqSEn9HgbAEeLRAgb6HNwHWV6o
	Q==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013028.outbound.protection.outlook.com [40.93.201.28])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j7vr72j11-6
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 12:38:00 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ICJ9RV0w880dAeWaQZBRdTQujXMpEQsG/lIv0MwVbdY+Io7mDa+cwYh5T5Cmzy/uXtbiHwZBzJcaFSqnhDLal/byC32CVu0THnLLbJ/sx5JY4nr21fE+ejKcUhoN/onDEboJPcpjr8Kthw4sr2pA9/j1H/af/iGn+vvnSzGwWfrrny9+jrNu+wneDqpCXgaiV9kOhokjAND9Q+3ywe78U8N6C0XPm0m5MZfJy9dG96LCMIT8UHTwHeNywEGZTTG86+PIpwC5tnWue0hmz9VM3kfzJMr5cjg7xnHzOgPDE22GrO/v4Hy2kEof8kXoiUh7oMeBEHFUqdbN0BvyfhZvlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AEaDgyEbNv+CsuFW14ABqbStBef6Q05QMcDvSeD2Aw8=;
 b=wfIIOGDv7evcynsM+XbACVi+INimTkSLaWgEV4x5exe0OmblaFl9oiMlK4Q5Ji21triWhFDTgr3rAwtD2XcILpT+WsU/alP0rsWrdftXv3cIaGCytExLJGevXcd0mOHpCFNO6dW+5Dq+YLvtVUVcndoJ4+griE6V958HzM9YbSeRvLV0ewWhbwFi+vIaXiETVRf6mZnuVYbFhFZN5heKaasHQDpU6i0NznJXBZWvXe9ZhiS4Ag5i4hMEPwE39GwTCh0xdGhc0wGRlXZRPilMMT4mQiPfU0RcNOWAKB7lDsIE99mBeHmLu65QDPPmafU5mbmW8Gwyu3yJgRdwnbWMWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by FT1PR03MB055788.namprd03.prod.outlook.com (2603:10b6:170:29::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 17:37:57 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:37:57 +0000
From: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>
Date: Mon, 30 Nov 2026 17:37:09 +0000
Subject: [PATCH 11/16] iio: frequency: ad9523: use read_label() for channel
 names
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-iio-ad9523-fw-v1-11-9aee15b7a7a2@analog.com>
References: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
In-Reply-To: <20261130-iio-ad9523-fw-v1-0-9aee15b7a7a2@analog.com>
To: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        linux@analog.com
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060224; l=2279;
 i=nuno.sa@analog.com; s=20231116; h=from:subject:message-id;
 bh=HJ6SglobFWCH+Ab99De7RhXscw0/AfA/K1got2YkBaQ=;
 b=C8F1E3OsEwPtDKqSqpJG1SM679sxbwp09/NxdZQXDWNbs9WrIKMeEYMJZZS2bm3/ko9vv3A7B
 JsZ5JQESxXjC9OHjeC4tgzLHrPV1WmIVlsVXie0IAsGARPqpvCqqpmI
X-Developer-Key: i=nuno.sa@analog.com; a=ed25519;
 pk=3NQwYA013OUYZsmDFBf8rmyyr5iQlxV/9H4/Df83o1E=
X-ClientProxiedBy: MA2P292CA0025.ESPP292.PROD.OUTLOOK.COM (2603:10a6:250::9)
 To SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|FT1PR03MB055788:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c6945ff-3bf7-453b-9990-08df4f08aba3
X-LD-Processed: eaa689b4-8f87-40e0-9c6f-7228de4d754a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
 AE2vQGA8hPoDOOsEwbVV4Ms1aLbF63gOaZT+a4iCo+yD4DmNOgUVFcXDQLID5S6qHilSsvHHk1fS9NEecYmGX6wvv/6unUOBks5nIiLWjKnHZYWMctrg90j4kwPnS6tcMj8bYicwvbUJkCR+FrDoYoN9fULhdKWZRYR3pzY0XseiQwFTJwmoaO4foWKpgJ2FQeoWp9uWkLVE98EcWAI1WAbWpjT5XhvP3slihkwLCsRZmg9+3w0HR5CFauu4o3gv/YTL2Q7OKTxr7gM1mwChOmnTtmX3y9LOn0Ph8MfGjFDMVKPxbs8LiCgBHsvK5D8SDSIa2Dr+y9hz3CPT1tt3CTAamEGAuoKbE2iAGOj2RLTgZLs4uU0t0Y2tJq7iByhpTX6QyXoe/1Sg0lj6QarPpyaXTGtF7PhtPqxfyOf99NWwEDK6yGfDPCH2aqrHeyNFpZ/NQ1GcwdHAHuDiPz4lGjxCgTl8/5IXPauq3VYol1aROBzN7nypxhPxUuaLV0MwhsTY6P75VRD1rrY6htk7QvIpqSIgs5KrfTdHUcGfAOBbT2PrMY+bgKhSQgHkuzs3mYJh/d1Lj6xnE99/RrfeCik8VqZ/8ACsjNjj7ts031pimOmH0GoSEpvSzKB9sQuJPbjKLi5Mxl62nH77wEgZSo3sYViSb0AGMBYCQHcMsMs=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?TjFXc1cyWXB4blIrb3lSa3U0Zk50WHpGMnMwdVF1UzRmTFVPVC9mbVJVV1hS?=
 =?utf-8?B?RnVsclVCSkZqUzRvK28ydDlHMzhwSjFjVXZJSHhPTmxwMDZTYTJoOFlhcmla?=
 =?utf-8?B?cjlsWjRxcEZPalFWc1hZK1lVSUsvY3BVL0lqWnU4OWtTalNPKy93QndMcjZU?=
 =?utf-8?B?ckJsS1BmZVNTRWYxWXc0SnFWYUw5ZTNKcUlXd043d1FrRlhicm9ubjZWNk1P?=
 =?utf-8?B?Qzk4T3ZZQkpkK1NyYUdLeTZuVzV0S21ySlhGSEVhZkdkWUtJSzRtcFVBNjZs?=
 =?utf-8?B?ekZnVHRkN1BXckZSOUs3RjY1Tkk2clFWejlDZzk1eGpGcEtOME9rSlpFN0No?=
 =?utf-8?B?M3JzSlF5MytpZ3lMdXFrd0FWUWtNa0F6SVUxdGpwMUpjUXBSWjJoNGVhRzNu?=
 =?utf-8?B?S05VYTRqY09OVVAzcldoc2lqemZLSnB3K2FiZG1Vd3F1dnBmMFloOUFCeS9m?=
 =?utf-8?B?dnNOYXJNOStnaTl3dWM2QzhrRjZiWis3blN6TDkxeDVsMU9FRktkUFBTclFk?=
 =?utf-8?B?ZERoWWxUUStvbUVDMnNhYjFKZlFCWDZ0UUhUemhKMWt6Q2l0TFhKeWdvNW1k?=
 =?utf-8?B?djNEaC9pTjUydHNvU3doNjRVQTUvZFkvZGFKaTBOSGt3SHd6NjRvejZxcTVL?=
 =?utf-8?B?Nk5JUkxMTWV1S1V3UGFWaFdKZXIwV0hnN1Q0amFDczB6RjZkNDBERktiVFZv?=
 =?utf-8?B?ak5JaG5KZ2JwcGR0Z1VVRmNvQzVYQUtLd1ljK05vZVZuYnBseG1CSFB5ODlP?=
 =?utf-8?B?ZEM5bWp0cHo3VE9mOXFna01wOU14NGRQNmV3Wi84a2k1c01zaUpFZ3BqUFlw?=
 =?utf-8?B?MGZ1S1dyTWI0bjNkOHp2M3daQ1hSWERBOUNhc2tkS1dDZ3dvVlF3ZG9EVDlm?=
 =?utf-8?B?U2ZoOXY2NVl0VzhDU05oODM1RTlYckZya1g3eUQzelVNdEJqWGdDbm9DNm1Q?=
 =?utf-8?B?SUgzSmJKTG5lVWFzUnNrODFZc29LNFJsT29OQTZlZXh5a0hHOVkrUXE3VFMr?=
 =?utf-8?B?czNMUjFYa2V5b2ZqRGs4U1hIS0hPb09zaGJCVnNvdU9RMlBPTHpiMWc2dnRh?=
 =?utf-8?B?OXRYTTBRWHJqQXUrNXMyN1g3Mzh1WGNrR1IvNlY5NUJEcFdRazM5ODBGL0t5?=
 =?utf-8?B?RFhMUXJsOE1Cd3ZYQW1DSGhBNGVBbHVqOVJyRWRPbFJOanVrbkUvOU5MQXdF?=
 =?utf-8?B?WTRrekZqWWJuMFlpVWFNL09TTXBSajJYMlppWlZPL3grUHNLSENnQWpxS0xx?=
 =?utf-8?B?SVdtZWU5MHdEWk9QZ1lLNk5LTTk2UE9POEpxWWQ2b2RUcTZmTHl1N1NVdHg4?=
 =?utf-8?B?L09kQlRidmdVVG82ejY0UHp3MCtMbndmS2NVRnRIYVpiT1U0TlZLR050QnRJ?=
 =?utf-8?B?eWt2OUtRSW1DZUZiZTZBQnVROThld0JBeTF4Y1l6ZGRtZWllSEdydURnVVRx?=
 =?utf-8?B?ZUJWdC8yeFBrL1pQbU51TGFnQXV6NEpyemNvbXBwNGpHdDNpTHlNaDBxaENX?=
 =?utf-8?B?WDM3dmlFZkMwMnU0QkNRN21qc1JOYko3OCtDNmVJUVRZUWpXR0xULzF2V2Ro?=
 =?utf-8?B?MENJa25yNFJjVDc0NThtMkRhQXAvbGhQbWx0T3RmLy9EK3F4SzlPd25sK0ZC?=
 =?utf-8?B?OGNJK0xjK0Q3VTgvRDVBTUNITUQxbGdTOWZzSklpMDYydlg0SnNYM292RXlq?=
 =?utf-8?B?UU0vWEYxMTJnUDU1Q0VhS3hJS09BdU1jNUhiU3JHZkVmRVdiOVNvSzRiTlJB?=
 =?utf-8?B?cTh3d3pEOGFWTkdsVjlZL0lJeEovQWRrMmY1S1hvM295eWcwMzhSdCt5UmFx?=
 =?utf-8?B?RVIxUjZMekpyYWVUcFg1U1dnMTlSdGIwT3dQR2V5MzJhbTY5aW9pLy9weFcr?=
 =?utf-8?B?bEw5ZHdSMzdnY281RnJSVmxiNzJEMlNwVGJtZ0VBcGMzVXJPZFpoZXpDeEJl?=
 =?utf-8?B?YlBiWEViNVRRYWpaRHNxcVEydGt6VDlsY1BhSVRVSi93WWduLzE5eWRTVW44?=
 =?utf-8?B?ME1aTGNYSW5HRzRMeWNXRkw4T3FZK1RJalhNNS9FNklYSUF3a3d3N24wQ0FC?=
 =?utf-8?B?OEhNS3g1YjdObG10MkkzaGhXNGVvazdlbDRhWllWcElxUFdoRjFvUmpRUk9S?=
 =?utf-8?B?YWtGVXplbXlKV0cvTGVqTUxrdXBDZnJwQXQ5SXAvWHk1MjIxQk14QTh0ZjV2?=
 =?utf-8?B?NnNJc1BzQTRBdDAvZzRDc2xPeUN1MmVZd1Nnb0ltdGNnTnBtTEdNek5ENXlp?=
 =?utf-8?B?Y3RiQTQ3bWQ5RThVTXc1VmFSMVJEc0NQdFp4YnI5QzBEVEdDVitXL1hkcjFC?=
 =?utf-8?B?MEJob0gxUmxPQzk5Q0J2RmMrUzFOaGhCZEJpUU5WZXNINWR1Uko1UT09?=
X-Exchange-RoutingPolicyChecked:
	mVCtGwxu6wE3SSbiskTC13a76DcxqZOBFl7zs29kRQ+Cca4Kk/e7pWmCE1ZkLNBO6MnygghT4SgKrBOaUiDSYbcJjI/14NN4xI9Wumy2M26jlyk+bxvBXKUGFyGrGBWMsWl2w/dtuWH8wYtj7MKkpJKAjm++duyC3uRluGUxOSnej/95l2RxNYaTx1PI/gTcA9WeKBjow3xkhqJ6tIydkn4yzKKC1yB+mxiU46SSYtxqoGAcQpOnAcHn5zzccs7oBJkjt7PmnBJP2L5MpaFp/vpg39qnoyJIsMkt84ptf48+zAfoeexGRSv8A3DG7tA70NFqCLXUsO/+qTgGovUJug==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c6945ff-3bf7-453b-9990-08df4f08aba3
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:37:56.9620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: axLGI4JtiBaAq64Lt+GiDBNcq4DITMtCDDYFlL7Ifz5HOpr1jSLNIGk1V54T1BCgx4j1UatCCLuuHiyVredi3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB055788
X-Proofpoint-GUID: 33knxUxOnzwr1lY4NyAO_18AAzX5n2O3
X-Authority-Analysis: v=2.4 cv=GvbXaU1C c=1 sm=1 tr=0 ts=6b0db479 cx=c_pps
 a=6NHOJSrb2DrgGhcKreW8mw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=gAnH3GRIAAAA:8 a=SdC2vBNBQt3qShdCGKMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX0zOZNMZ+0lll
 XOwr7PNYpj75+Ojq6HJna8tRx0UCeD1Urpp0Y8iIt3VaRL3nusYSakyaVENsxVwF0FVD7kRd/Kh
 FJ3FsAmNBHglcZDmQNH6zBUMzejeIn3bWSWMMkeBp+5tmNzYsFwWc1ADglCYeF4xU0yStqCFd6E
 6BV1mw0/dAlYuljaE/S+35GQk1HWE4mBzOWM25EkrbQ0y6pr2Wwy5mdl/pT/kZ2hQhCerFygK8J
 NnnmIoCtTorAYb5tXhqXmExqWBWk+sQw+wSjnZjwfoXEb2IYjqDQ9RpB0eYCO36kXFWN/ipqWb2
 vvgqafThuluKVDcs1rAwIpE5bnlh9EI1bKe11XhsMpAKBdcqDh/7XIKehcEUAk9GyMknYA3hz0A
 nPSiHURiBbXQ9tatDtqIRv2iKw8FN5L5Z3Cpf20Rwoc1pho6ISIawUWU0OU66Cc7b1+li2gA1fn
 O8c1V60FcwNbM7njwOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MCBTYWx0ZWRfX4JgGrsUzXXRk
 EIsoO5m7y8b0K6smcSBJcZBzlC4Sf3fNa12+x6Vz8o656oZKqQ3DTxMSYq05Hfn0tV1a0k1InkT
 SyE9S8UfD0hHztMmy7u/jPgA4q1kICs99PFr5s7LyuZIV2soaMuX
X-Proofpoint-ORIG-GUID: 33knxUxOnzwr1lY4NyAO_18AAzX5n2O3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0 adultscore=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300070

The optional channel name is passed in as extend_name, which ends up in
the name of every sysfs attribute of the channel, like
out_altvoltage1_DAC_CLK_frequency. Using extend_name for this is
discouraged, and it does not fit names coming from firmware.

Expose the name through the channel label instead, so the attributes
keep their standard names. This changes the attribute names of named
channels, but the name can only be given through platform data, which
has no users.

Signed-off-by: Nuno Sá <nuno.sa@analog.com>
---
 drivers/iio/frequency/ad9523.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/frequency/ad9523.c b/drivers/iio/frequency/ad9523.c
index 66083af2be4e..dbf29797130b 100644
--- a/drivers/iio/frequency/ad9523.c
+++ b/drivers/iio/frequency/ad9523.c
@@ -392,6 +392,7 @@ struct ad9523_state {
 	unsigned long		vco_freq;
 	unsigned long		vco_out_freq[AD9523_NUM_CLK_SRC];
 	unsigned char		vco_out_map[AD9523_NUM_CHAN];
+	const char		*labels[AD9523_NUM_CHAN];
 
 	/*
 	 * Lock for accessing device registers. Some operations require
@@ -860,9 +861,21 @@ static int ad9523_reg_access(struct iio_dev *indio_dev,
 	return ret;
 }
 
+static int ad9523_read_label(struct iio_dev *indio_dev,
+			     struct iio_chan_spec const *chan, char *label)
+{
+	struct ad9523_state *st = iio_priv(indio_dev);
+
+	if (!st->labels[chan->channel])
+		return -ENOENT;
+
+	return sysfs_emit(label, "%s\n", st->labels[chan->channel]);
+}
+
 static const struct iio_info ad9523_info = {
 	.read_raw = &ad9523_read_raw,
 	.write_raw = &ad9523_write_raw,
+	.read_label = &ad9523_read_label,
 	.debugfs_reg_access = &ad9523_reg_access,
 	.attrs = &ad9523_attribute_group,
 };
@@ -1009,8 +1022,9 @@ static int ad9523_setup(struct iio_dev *indio_dev)
 			st->ad9523_channels[i].output = 1;
 			st->ad9523_channels[i].indexed = 1;
 			st->ad9523_channels[i].channel = chan->channel_num;
-			st->ad9523_channels[i].extend_name =
-				chan->extended_name;
+			if (chan->extended_name[0])
+				st->labels[chan->channel_num] =
+					chan->extended_name;
 			st->ad9523_channels[i].info_mask_separate =
 				BIT(IIO_CHAN_INFO_RAW) |
 				BIT(IIO_CHAN_INFO_PHASE) |

-- 
2.56.0

