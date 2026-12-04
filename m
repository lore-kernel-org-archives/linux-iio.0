Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357422;
	b=ugimVuC6F6rTMuxu8t/OUOimLkB+4qSTheGihOQOmH/eDDWm9YOZnSkPoV/Eq9uM5Stk
	 l2HEgITl35qPW/rPwC6JUH8iW6pImzD3wxWmzf0rrFjk6sMHicP/AfGqhsdtBnEtfu7KK
	 ynu5TDHFOTYJ31QWLkXLvgPB4VRTnuyKQQ515utLk9vh3rTyX8y5guaWMjgdXANgRnetn
	 KIAOZc5I4zu1C9sICRjjDAHjlXR1r7WoPxrAQBLc7+QnukokmebCRL7trlT7R0p2B0k6w
	 3tNOYfAT8gpDMvjddd4KmtdRR4jZymbji5mM2KQbzIUk99J89d32iLn0g5xCpcfCYXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357422;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MH9Y7z6DS8T6fSQ0BjGP8iI2PRNcuae3F0yyGwU2lNI=;
	b=hF1bW8wxlgM6qzHhP3rThnJYijUYM5+KRIo+NS9MDCQhwDByd4rv7tSUAc2keU25vUuV
	 vm9WYZixwef22xq5ygvEdIE5VcQUzYHH1MQeGhSWhuMFgkMvHb97JAAb0QLMqHjVEFukp
	 WLwKDNaUzASaMojVe1FPFD2gpGPLFRII+pQTsyzDbcax3KYPcnjNBbBDmyAxQn0D92tAN
	 DMbX+lpNG4AJWkBxIdYGg9ZfoTi8Lfip+4VTnugVyOrNSsBD9eiotDd/Vo46nrvINT1nP
	 jC3wjpeDjA1J16ImqrVlSt5dVLNWjP0LgfFX9HEoXC3nrmJV/5lvyWBYlZyltCpO0qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ti1pqNDK;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=t3pMw5Wt;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0823606A32F;
	Fri,  4 Dec 2026 04:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0823606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ti1pqNDK;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=t3pMw5Wt
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40itNq1192257;
	Thu, 3 Dec 2026 23:10:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=MH9Y7z6DS8T6fSQ0BjGP8iI2PRNcuae3F0yyGwU2lNI=; b=ti1pqND
	KFZsO2scz5cTIH7z1Wq1JQIL07gzDS7oDopEuAg32VlUxGlVqmoUNmYlCjwPjF10
	rNQ49Jai5ZeMCp5cXv7i/uZENHPMH6LeQW8qAcjdXdRAxZrswDBrdfxY+CFym7YZ
	jw88rzuxgQ6VBQJr7b/Oy5DtR+9ZAIki5HoKo6bap+WAxyxq/3ONXG0EA3eaVYEg
	XkpRbYojamUDKgzeDyG8Ao0/I90Y9RKELLlfrlCUSKV1tabCxATsIoJrt25atArg
	DvtYJUffF7CkQe/yYwnxLGlYkqSARYUaSnFsVDoyhlttHp/tpIOGVOTdyticRT/T
	QuUMfm+qrthtv1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=MH9Y7
	z6DS8T6fSQ0BjGP8iI2PRNcuae3F0yyGwU2lNI=; b=t3pMw5WtNkBAIRvzNDtjQ
	3k26814ImReIFbTf8SH1ilirpr5LRpZ6ZIZ+CJcAVXYpFK12eCqV+AL7TpW48IrI
	XjKacmgeb5RFgeyhsOJGuV1C2Hp2SREFtODq9zWsaZnxdPOBoD98oISEF4IZ4+Uj
	2KVOe/ZD+gZD2EQuIwvxU/IUICWqnqyg27Wo7TUuZMEYRzR8vesZKp0WL93+JXpT
	XYBIOcgPIFe4HZom2IYCFH7cEpJDoIn0CeqgsIRjELOgxL+VD75A776IsUImOgyc
	F7mU1bUgjbXLdNKBsAqGkRZjx35bnsh7yY5mFDe+2B6aJ9HW98IrbokgvnFEiaO4
	w==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jbg3kskvg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 23:10:15 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B44AEM0044933
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 23:10:14 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 23:08:18 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 23:08:18 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 23:08:18 -0500
Received: from JGERONI2-L01.ad.analog.com ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B4485C4023394;
	Thu, 3 Dec 2026 23:08:08 -0500
From: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
To: <jic23@kernel.org>
CC: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>,
        <krzk+dt@kernel.org>, <dlechner@baylibre.com>, <nuno.sa@analog.com>,
        <Michael.Hennerich@analog.com>, <andy@kernel.org>, <robh@kernel.org>,
        <conor+dt@kernel.org>, <joshua.crofts1@gmail.com>
Subject: Re: [PATCH v7 2/2] iio: temperature: add support for Analog Devices MAX30210
Date: Fri, 4 Dec 2026 12:07:57 +0800
Message-ID: <20261204040757.1505-1-johnerasmusmari.geronimo@analog.com>
X-Mailer: git-send-email 2.44.0.windows.1
In-Reply-To: <20261129011657.7f1a7f9b@jic23-hlaptop>
References: <20261129011657.7f1a7f9b@jic23-hlaptop>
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
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: Sbhe_PVWuDPUZFg1gaWVZqdC-rjyyGct
X-Authority-Analysis: v=2.4 cv=bpzZl0ai c=1 sm=1 tr=0 ts=6b123d27 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=c92rfblmAAAA:8 a=gAnH3GRIAAAA:8 a=VwQbUJbxAAAA:8
 a=4QwvyLuxlwPsNoNGc_gA:9 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: Sbhe_PVWuDPUZFg1gaWVZqdC-rjyyGct
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfX9GkRiQJc5ne2
 IYho2Tx/hVYYgm2OMgtv41dGrrKLU2Rd6Dl4coN6sETR3QGF0JrPXpQn3Qo8efx/+0CrY3kDLQ3
 5CaFiPAQpNxWeqB0wesoFcbcB6DG057d2eM9frZ2IaH+cRLfu6QVGnTbyZftaSud0wSQRPeA01J
 lF9EOWdecaMMOOpIf8jeJhPJjhhOfjyvpASsQv5jClD/983lxGzBX/hfm7b6hzLio5lPDLhkErV
 mEeiUpJ+xRPnUVOzSw86n99xavF22Fu3pzwmm1Mqo4L0oM0xtbv6DOt6aKPvDDkq42jyO5UerlV
 GPTtVktw4WKr3NT/i2X3jp0dnz9JsKDaxDbCaWRs9kQ8pOw/+DAtZ/iRaqDW5KYqMcbk/PZ7y5F
 ptfwQCULmKpfS50tsWs+uHGN5a8QPPVmbElaL/ORkRnaiR4TStbXy/5nE/7GGJ8y8Jtk0G6QZJS
 YHS0klFboRvRCpO/Y5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfXwLNlILsxTCz/
 XwPgHa2AvkuNqR/jf0/1K2mcCDbAwQYuwCtoqZyzF/Mfk+JstZMfYlvCVE3zcELclG/uKuyxSB3
 +7BNoQoRImSoRxjEBQsuPDLuiXzrE/4Nv0S5V0u7y7fe5yj/72Ck
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040016

On Sun, 29 Nov 2026 01:16:57 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> Sashiko has a bit of feedback. If it is wrong then just reply here
> to say why.  I didn't try to figure out if it is or not.
> https://sashiko.dev/#/patchset/20261125025425.1176-1-johnerasmusmari.geronimo%40analog.com

Hi Jonathan,

Thanks for the review. Sashiko is right, I could reproduce it on the
hardware: STATUS latches a flag whether or not its source is enabled in
INT_EN, and a stale A_FULL even survives the FIFO flush.

It is a bit milder than the report says. Unmasking a source does not
raise an interrupt by itself, the stale flag is serviced together with
the next real interrupt. So the worst cases are one spurious threshold
event right after arming an event, or one FIFO read of a full
watermark from a nearly empty FIFO, which logs "Invalid data" and skips
the invalid samples. Nothing is corrupted or lost.

The fix is ready and tested on the board: read STATUS under the lock
before a source is enabled, so stale flags are dropped and a pending
flag of an enabled source is still pushed. It is a small functional
change, so I would not respin the series only for it. If you are happy
to apply v7 I will send it as a follow-up patch, and if anything else
needs a respin it goes into v8.

> The only thing I noted isn't a reason for a new spin, so just
> look at that if the sashiko comments mean we need v8 (or some
> other feedback comes in).
>
> > +	scoped_guard(mutex, &st->lock)
> > +		err = max30210_autoconv_put(st);
>
> If you are rolling again for any reason, perhaps just use a guard() here.

Will do, together with the above.

Thanks,
John Erasmus
