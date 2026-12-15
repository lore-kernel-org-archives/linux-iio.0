Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350195;
	b=d9Y50qxja3q/yhp4Sz2hYvzDOg1OwdBz1FPRtABVPh24FiA24DUpBqhMPwxSstALYjyn
	 xNKGvpB9BZ8pwPknuvNqRF/B7Or2oeNzsAWbYLs8N/vtnAkmbon0ujspF9JMiLYZ6/Hrk
	 YJWELU2t4wtFv7ChDeZxhNMjSwRRV32kym9kFYyXa5whEh+AavkpP9onk0xd6fdpErhZa
	 j7OySDbob2fYzz/JkFlB/VsAIT2d/LQSM0O5xy9GmjssGS+kir8VmQ/fOwiOVZYdmhZwn
	 OgCy5SJn5w2AsImdhiUsPxSr2oUSSOQmJKvtYAEwran8aPfhUAPk/9r0t0+9Y9bHZNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350195;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EWuy+v3sg/7UjXMD/L8gbUExxQ0S1wCzkHzYfXH6PtQ=;
	b=aFaP5ovDfHq2HsVynh+JqVOQFhQQ9pZJF0m9+LDrBAYiJQwLscCZ5MQ9qBIgU+H7Tm7v
	 UIxigFFicjSiFVQguI16enr0IlhBZVZbPZu/bLbQp82ycFbYYkjoFhIWCRCrqp4PDVt09
	 Dg9Cbkd1x1zYPcFXUka1t5/ALaVIm3XN6t590U00eed5WhPr2Af98tMbxUzAVheyM2Nv/
	 BOAM4RDc41BPlq3Alnns56BWjW+xiuGVFY1mZMBdzCQ7kwBNPOc3wK9GBRUQhRd5mdke6
	 qtwLSxOrdIgVFFXsrL92soC7utKpHFTpfXmf6B2zp+hqQ9v2ZE4/0px4AFchDRPttiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=sOGly4P5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.34
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011034.outbound.protection.outlook.com [52.101.125.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C7E606A31D;
	Tue, 15 Dec 2026 15:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C7E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=sOGly4P5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FaWb/g5foffwWepuTRrbBhoawZOLbxT49lIbVbReeLlgbidFkBUd24hsXizS+N1IF5f6mXOzInYNTJ2yx0Kvhenlcaky0kxHqhB6lrcaci9a9++D4sK8M5H8IJCbpzK/PYAJX5OgH1jxpKDJIZY50U22mNKBr+UUp+3ne+4po9CtmZGxwN/xOtThj0bXphPz5YkHbkMMxO59DwBU+xm0LZznuVfopKskZ4ORWLQoSR2H2g3eXLva26QH2YT0AcLyc6hN+MKJ1WRPMH9OTITfFztTq7lLkUMks9GQ3lrdFX39ICLfFdEZI7Cd6dcLhqISzHA9EQd4QIHYC6yk0/GVFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EWuy+v3sg/7UjXMD/L8gbUExxQ0S1wCzkHzYfXH6PtQ=;
 b=gtrtiI3YbF/c3suOOqrAKtSI8UXsq9I5XDpBReRGgoughWkFsh7yxrcJBaZTvceVHBfYixT7WiHq+VdnFmSIDj4OhvAKScevlK27zSwz8Kjvm2b69ImSwZVAUz/Mk94LK5m435DnYl9NLgt5+3ymYv2hKlD1ClaqMKHXognBsnp1SKkaaYWljVe457QpBTRTDis9xCRLsh0NzLP6W5SSnURpaV5KLOkqmy0oLQ3qcioMoxq9UhPjk6q82dXdi/Sikopt+WubVxyk8KJT3qZAigd6sq73E4JQmGCEHz7o3enZEyJuNmVaseCjtH1diY99tVUsoMJtsruHfbEISLETTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EWuy+v3sg/7UjXMD/L8gbUExxQ0S1wCzkHzYfXH6PtQ=;
 b=sOGly4P5VxowemE5uNXsuNt7jOy6zBSe/CbjoIlLVBdtp0w85fAK/50ZiTthSKJG6Uz1I0g88Tu4YztmHWUTeWo//Z9DVRFp8Vs9hYxF+VfF/7UBkwWAM6v0o4U0o6ouuMd9huA8cML40+Ruj4LmlgdYoaWeC4jxFSUsxXhPEkM=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TY4PR01MB13958.jpnprd01.prod.outlook.com (2603:1096:405:20c::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 15:56:30 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 15:56:30 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, William
 Breathitt Gray <wbg@kernel.org>
CC: "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>
Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Topic: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime PM
 handling
Thread-Index: AQHdjJ8uUka3oHIyA0+sBPHHFDF29LdeLvUggAALaACAAACGcIAABDoAgAABHFA=
Date: Tue, 15 Dec 2026 15:56:30 +0000
Message-ID:
 <TYYPR01MB6603964C7D44522DEFD8F471865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261215141655.768327-1-cosmin-gabriel.tanislav.xa@renesas.com>
 <20261215141655.768327-9-cosmin-gabriel.tanislav.xa@renesas.com>
 <TYYPR01MB660348BDDB8484C28B92B93A865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <OS3PR01MB8667098DB7B679AECC993A55855F2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
 <TYYPR01MB66038D7460877F2241762003865F2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
 <OS3PR01MB8667F9C7216B2E64DF8FCFFE855F2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
In-Reply-To:
 <OS3PR01MB8667F9C7216B2E64DF8FCFFE855F2@OS3PR01MB8667.jpnprd01.prod.outlook.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TY4PR01MB13958:EE_
x-ms-office365-filtering-correlation-id: e35dabb3-fd69-4878-3c84-08df5ac3fc47
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|38070700021|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|261022075727099003|261028144727099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 SN53xdtQ0NuKDSXB43SXkrZbMMfOBKpLuJDLcJaY/gIDVJiV+73OnOshAtX/XN8HnUeBXRBXgHHaoE8JYqWxO2aWF8PbJ2WKeZz20CfTQbS/a7puBk4txJipcfxxMd+UJ9F6l/pVcbZBjHU9nffjQ5rSxUg0ZcCVoiK6I3oPtYSAxyCqc4IJFnLPQ2NeLNnxa0MLm6z33ObZAUEctsvODv0P2cGuS5JztP9dYAqwQ2geec0uKCiKa0WH2+UnyovsRV72xBmZ7n2eYfhBYgJrBYBtHq/Zm+QOhuGdzVrFWK6zZJBS89iCB+Z3OQOgN7VRvsU4WZI9/a21yaa0F9W6HOUrsmYr07q/69AKW7FSgsWaWx6Kp2TI/Yw/ebZPGXCZ1qtUJenT0hcLPZd8lMWtTkhJiBP93QTCfyxFmtbCPU0aJh2TYML79RQ/SdHn7+e+kw0NY+v3BQmiLzNcBdHN0T2xuuRY9V041GQLe21Aui5Ik8GnD+6jdD+WkBS3nGATzyZOchdzeYl8SkYPBGIh7spLcx6OTBbfO/Vq8EBcXDJW/mFw+u8X+KZI8Fi4Zw4KeU/29E36pdPjmdX4QgEOU4g8F1TZchI2FeWzIQrc5lC+VQu5xRIwe7iE0YuUdcm0/GYJvtICEDCHnJKQIrIaexlWeWI/0Mpvxg/VWK13yvP+x4lTPR6uAZvfOZNQFi9zUg5PfROSvsfhpMacS+9/upCSRcsS1kJeLnSd3ozmrz4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022075727099003)(261028144727099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?v+HwT9plCITicgACP7gR/vAoXzfOTDRfPIT6uA4JDsQrvJE/d+1spGBiEdZt?=
 =?us-ascii?Q?fcmGmy8hFi+c1+EEFCToCSOz/gqwjOkS4+r+lg48N1wOIz27yRkT7Ohhfue/?=
 =?us-ascii?Q?LHuluadFy1bMxcmxwJ3/I9YjLV2h6w7nbZ920bDSOzJkuizkiIPxvUF0EWoT?=
 =?us-ascii?Q?jUUfZSOj6dsftjcw+TikJUBENecX4OER6TA/RoUABwrT6bVh7CUYYWSXq+SL?=
 =?us-ascii?Q?G0LrDf3V+UfU3ABKZrlTfKrgsALD70eGSbcjpjLvoFdv0AZNRwt7jlICUTXB?=
 =?us-ascii?Q?yQ3hTxxwKHo0hWJozG8ffz8duR5VRtp4pXVigBHNJyCzmo9QxXKANvVxf+Bq?=
 =?us-ascii?Q?0JHB+sHX7YMm/aX4bY5AbhnMYhkT0d7IlhNhoSak9o4z7U/FCYgDrotcq5Tk?=
 =?us-ascii?Q?FHeQS0aN4/Mnl2uLzaM/zLKUvvE/g9QbdDxWLEEwl1S+l8rbwGlXsjxvPoMs?=
 =?us-ascii?Q?uV+IA+2TBfTZN0zr8pENEt1aLYIztBwmFyDj1mYcCDdJg7Pw4QIqUPmzJlfu?=
 =?us-ascii?Q?MQs6sVNo9olbn2Ep8lTEkSItaizMD6+J9FRhs+zkN/Osh09pc8XVTzNpEF6V?=
 =?us-ascii?Q?LO0OdWdgC6hNiWXZwY+Hh9WaHk1FzXsAUBzJHBbE0gLbpcqhYQ9QV0Kr58sY?=
 =?us-ascii?Q?YQiWxTos/K/zIRxYskq9DUKLJ+MA/qV7TiUKFYGdm6Mo3LqaIdwZzvnrnW3x?=
 =?us-ascii?Q?gZFRyWhTzpoWlhILlxEoNchiXiFZIUjIqfSMZQcALXuUnJmMjWks1yv5PrCv?=
 =?us-ascii?Q?dphqRUSLBB6kpni6Vpj8HMbSGxUIIcapUFvvIbiiDYnTE8JHKbDWJm0suu9L?=
 =?us-ascii?Q?F57i0b4dneLo3+GNb9t4mPnwNf1BUf03bdPF3IX7pHeMTbnb9mpoUqaW9nB3?=
 =?us-ascii?Q?T2tsRVt4VPIYvSlMgaUyQBfL8Dpkd12w/2qfuiLwL8JwKPMu/aHeY4+J/v2+?=
 =?us-ascii?Q?Coid5VFMtRoCFOpygZ0wChcdcyq8HCEUaPKvYFheROvVDlmZbsudcgY+9XCC?=
 =?us-ascii?Q?5ebc5DT6/bCqJQ41uFFAMht0t7LZXiEXgNsNQF8YaxcW8zC84RrdRsIpunKC?=
 =?us-ascii?Q?eMxEfACUWfB/3ZLHKfTUMvm9/Os4GcxJr5rfj2CTUn2LNZaC5hfnOYAnwFCM?=
 =?us-ascii?Q?bFkfJCTN6r6NbApt+UWRJCA8rX//CzeRvpmrXor+6c9Fga6PLpgOZPvg1Y7/?=
 =?us-ascii?Q?wDiai1+AxQZBgxHBSDDcsxqHC28etiqTjJDp1Ua2ZVvOnOg18vRpS0rnAJP5?=
 =?us-ascii?Q?MhMxJLoIQN+9nL/1PnSjh57Cx7VTXFEFunhFdYwllLiHwWHf1bl5V/1cnpyP?=
 =?us-ascii?Q?9b23ccxmeBYji5DijUe+r2yy+2boe5gue4aVM1+AZCd3wzbvoF/vc+ZfCiup?=
 =?us-ascii?Q?R5K0v3cD57Pibo1axj4vqYgpbSLSr20G1iXNfUmt6ShmRREkrHJCiZRo+GWc?=
 =?us-ascii?Q?n4dOk8nJ4AaqdnFktjRisy81qeklMGtZSGZbCOA6iyfgG68FAGDfMWED+iDO?=
 =?us-ascii?Q?dSkMPGloPIwW0fjVk17m5ZFeBYJWDOVtHpXx84+isRIHZmfDf7w0lTpG3osF?=
 =?us-ascii?Q?W9Uq7Y+/Ha7qubG96b0iCNbUIo+14W2k/coPhJiCiLrPbv74YVfNUSJOX35+?=
 =?us-ascii?Q?azTI0RYe22PkzwTULG0aLk6BItTchgyI2GMmGBD6CW535YiXwp4btCc3vM31?=
 =?us-ascii?Q?RaUdbKSBaVytP/QWwA5h1oiVR9RUNE87N2vJBpJsTgWUx//20v2VtVIyFf2q?=
 =?us-ascii?Q?A/aNDFS0gg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e35dabb3-fd69-4878-3c84-08df5ac3fc47
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 15:56:30.7388
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VMhPY/poqQeNCW0RHfUtSBHDpp0ZX2RSWQZGpvmro7aEE7kRDD0B6oFAh5d0NrSRQHHI6bYnscpET+eBGPWPyf7ZU/mbK31Pf0lt3szssqU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB13958



> -----Original Message-----
> From: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> Sent: 15 December 2026 15:52
> To: Biju Das <biju.das.jz@bp.renesas.com>; William Breathitt Gray <wbg@ke=
rnel.org>
> Cc: linux-iio@vger.kernel.org; linux-kernel@vger.kernel.org; linux-renesa=
s-soc@vger.kernel.org
> Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual runtime=
 PM handling
>=20
> > -----Original Message-----
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> > Sent: Tuesday, December 15, 2026 5:45 PM
> > To: Cosmin-Gabriel Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>;
> > William Breathitt Gray <wbg@kernel.org>
> > Cc: linux-iio@vger.kernel.org; linux-kernel@vger.kernel.org;
> > linux-renesas-soc@vger.kernel.org
> > Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual
> > runtime PM handling
> >
> > Hi Cosmin,
> >
> > > -----Original Message-----
> > > From: Cosmin-Gabriel Tanislav
> > > <cosmin-gabriel.tanislav.xa@renesas.com>
> > > Sent: 15 December 2026 15:35
> > > Subject: RE: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual
> > > runtime PM handling
> > >
> > > > From: Biju Das <biju.das.jz@bp.renesas.com>
> > > > Sent: Tuesday, December 15, 2026 5:03 PM
> > > >
> > > > Hi Cosmin,
> > > >
> > >
> > > Hi Biju, thank you for the review.
> > >
> > > > > -----Original Message-----
> > > > > From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
> > > > > Sent: 15 December 2026 14:17
> > > > > Subject: [PATCH v6 08/19] counter: rz-mtu3-cnt: remove manual
> > > > > runtime PM handling
> > > > >
> > > > > The clock is already managed by the CPG power domain attached to
> > > > > the parent device for all supported SoCs.
> > > > >
> > > > > When runtime PM is enabled on the parent device,
> > > > > __device_attach() temporarily resumes the parent for the
> > > > > duration of the child's probe and drops the runtime PM reference
> > > > > afterwards. Runtime PM usage by the child device also
> > > keeps the parent device active.
> > > > >
> > > > > As a result, explicit runtime PM handling in the counter driver i=
s not necessary. Remove
> it.
> > > > >
> > > > > Signed-off-by: Cosmin Tanislav
> > > > > <cosmin-gabriel.tanislav.xa@renesas.com>
> > > > > Reviewed-by: Biju Das <biju.das.jz@bp.renesas.com>
> > > > > ---
> > > > >
> > > > > V6:
> > > > >  * no changes
> > > > >
> > > > > V5:
> > > > >  * adapt to the new unbind patch
> > > > >
> > > > > V4:
> > > > >  * collect Reviewed-by from Biju Das
> > > > >
> > > > > V3:
> > > > >  * no changes
> > > > >
> > > > > V2:
> > > > >  * remove struct rz_mtu3_cnt::clk documentation
> > > > >  * remove clk.h include
> > > > >
> > > > >  drivers/counter/rz-mtu3-cnt.c | 46
> > > > > +++--------------------------------
> > > > >  1 file changed, 4 insertions(+), 42 deletions(-)
> > > > >
> > > > > diff --git a/drivers/counter/rz-mtu3-cnt.c
> > > > > b/drivers/counter/rz-mtu3-cnt.c index
> > > > > 5df777a38a72..2a5e3bf6ceb9 100644
> > > > > --- a/drivers/counter/rz-mtu3-cnt.c
> > > > > +++ b/drivers/counter/rz-mtu3-cnt.c
> > > > > @@ -6,7 +6,6 @@
> > > > >   */
> > > > >
> > > > >  #include <linux/bitfield.h>
> > > > > -#include <linux/clk.h>
> > > > >  #include <linux/counter.h>
> > > > >  #include <linux/mfd/rz-mtu3.h>
> > > > >  #include <linux/module.h>
> > > > > @@ -76,7 +75,6 @@
> > > > >  /**
> > > > >   * struct rz_mtu3_cnt - MTU3 counter private data
> > > > >   *
> > > > > - * @clk: MTU3 module clock
> > > > >   * @lock: Lock to prevent concurrent access for ceiling and coun=
t
> > > > >   * @ch: HW channels for the counters
> > > > >   * @count_is_enabled: Enabled state of Counter value channel @@ =
-84,7 +82,6 @@
> > > > >   * @mtu_32bit_max: Cache for 32-bit counters
> > > > >   */
> > > > >  struct rz_mtu3_cnt {
> > > > > -	struct clk *clk;
> > > > >  	struct mutex lock;
> > > > >  	struct rz_mtu3_channel *ch;
> > > > >  	bool count_is_enabled[RZ_MTU3_MAX_LOGICAL_CNTR_CHANNELS];
> > > > > @@ -859,34 +856,11 @@ static struct counter_comp rz_mtu3_device_e=
xt[] =3D {
> > > > >  				 rz_mtu3_ext_input_phase_clock_select_enum),
> > > > >  };
> > > > >
> > > > > -static int rz_mtu3_cnt_pm_runtime_suspend(struct device *dev) -{
> > > > > -	struct clk *const clk =3D dev_get_drvdata(dev);
> > > > > -
> > > > > -	clk_disable_unprepare(clk);
> > > > > -
> > > > > -	return 0;
> > > > > -}
> > > > > -
> > > > > -static int rz_mtu3_cnt_pm_runtime_resume(struct device *dev) -{
> > > > > -	struct clk *const clk =3D dev_get_drvdata(dev);
> > > > > -
> > > > > -	clk_prepare_enable(clk);
> > > >
> > > > This never check return value, so any register access during
> > > > Failure will lead to external abort.
> > > >
> > > > So
> > > >
> > > > Fixes: 0be8907359df ("counter: Add Renesas RZ/G2L MTU3a counter
> > > > driver")
> > > >
> > >
> > > This is a commit which we really do not want to reach stable because
> > > it depends on the runtime PM behavior being enabled in the MFD
> > > driver and will silently break the driver if applied without the MFD =
driver changes, see
> 3570928befa8 ("mfd: rz-mtu3: Enable runtime PM") in next-20261214.
> > >
> > > I left Fixes: out intentionally to avoid it being picked up by stable=
.
> > >
> > > > After this patch, still the driver is still using
> > > > pm_runtime_get_sync() up to next fixes tag in patch#19.
> > > > If this API fails, any register access will lead to kernel crash.
> > > >
> > > > Not sure, Maybe move patch#19 to here so that all the fixes patches=
 together??
> > > >
> > >
> > > If we move pm_runtime_resume_and_get() conversion earlier, we will
> > > have to adjust it to cover all the runtime PM calls. Then the
> > > following patches will remove all these additional converted runtime =
PM calls when
> implementing caching.
> > >
> > > It is less diff churn to only convert it after we've implemented
> > > caching which removes most of the runtime PM calls.
> > >
> > > It is too much code to change for a theoretical failure point.
> > >
> > > Runtime PM calls for our SoCs end up in the CPG power domain.
> > >
> > > For RZ/T2H, the PM domain implementation cannot fail.
> > >
> > > For RZ/G2L-based SoCs, it can only fail if
> > > rzg2l_mod_clock_endisable_helper()'s CLK_MON read doesn't see the clo=
ck enabled.
> > >
> > > If that happens, then there's something wrong with our clock
> > > implementation and it would affect other drivers too.
> > >
> > > Either way, until commit 80dc3ff40fb7 ("PM: clk: Report clock enable
> > > failures from
> > > pm_clk_resume()") in linux-next, runtime PM clock errors weren't even=
 reported to the caller.
> > >
> > > So this does not need any backporting realistically.
> > >
> > > Let me know if this addresses your concerns.
> >
> > Normally fixes tag should be in the starting of series. In this series =
it is at the last.
> > How patch#19 can be backported to stable? That is the reason for sugges=
tion.
> >
>=20
> The Fixes: tag on patch 19 was added in V4 at your request. It only docum=
ents where the unchecked
> pm_runtime_get_sync() calls come from, there is no Cc: stable, and, as ex=
plained above, there is
> no reason to backport it.
>=20
> If a new version of the series is needed, I can drop it then if you want.

No need I guess, William can remove it while applying.

Cheers,
Biju

