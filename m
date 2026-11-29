Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795935842;
	b=plNEngr598/tCnedbOdXMrdQU5QOqncsAZDeLagAw0vnmQD/mAUVUW46q7McOlFO4Pe6
	 vj0/FKkwqeap1KHPawYUM+Lea9Q1joYXjqDyrEJNhl+BSmwngOXs5f23ietx5raTY3hQD
	 LzC2pu0sc/0D1l6J+Ir9dCcw1Q4TeWplQfTM07tZMwS1LOY/N6oW5It4b6O2E0EdskOvl
	 RNvwM0SSKX5di96VkJv9BjbHsnfDgn8/0eFraUxmUfozh1gb15X8n3YPEn3iWB1tBTXWJ
	 +IuMnP2wLyc5cifOBQbbW0HOA48cMsaGWwSqjdSnmUdZDcWQxtqIG0JtYr2hz1fD2ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795935842;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=W5O1TmWoAdZqiB6uMjr0FL2lYEOo8PtBpwQ6uYZ78LE=;
	b=aPYICZbSjwPw4kjMShQFA8Ys4xo78Wj2cWs6AZsqp6JIlIb0sL9FD83ju0GI2ckpJLq5
	 YogrCgScXIcPAzQf2TOFqsO24cfcTx2L9Nv9yK88vZ+wC0x412hzezqKzSZWTfZa3m3Tt
	 saH6v8sEEcEPHOAMphUdXrOwCL0R/xUwaJxbYabBL9eZWh0lLTrYW2l6Op9dbGSQoTvGD
	 myw4jJP3HHCGq1yJYtlWRwxawfpAR3dbNHYTrEyvKsVfHYwyfMk7ZjaqfJ1alnOxuQozI
	 p5P/pg+c5U4FyuNYukOLi/Qqaeck5PsAN70xk1GOxRLIVNEefi/R0OkWdR58Jhdscdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k9IyIsp6;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B05606A323;
	Sun, 29 Nov 2026 07:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3B05606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k9IyIsp6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=W5O1TmWoAdZqiB6uMjr0FL2lYEOo8PtBpwQ6uYZ78LE=; b=k
	9IyIsp63lmUPrI33EkOE1sLtSE0cqVNWpThWNW2bL3zbEV0clR8GEnYPqNp4O5in
	QxvFhWExAT8r795kKTmdYklxypeZLrGXteLO3pxBFKdP9WzT3nuoV+fuDsQThA/0
	/Mfbc5gp8l3qaB5u8hy1QG/N0TDncOTdHRhSgCrXI0=
Received: from fuwh1120$163.com ( [240e:604:311:b4ab:bafe:7d1e:6033:4442] )
 by ajax-webmail-wmsvr-40-105 (Coremail) ; Sun, 29 Nov 2026 15:03:25 +0800
 (CST)
Date: Sun, 29 Nov 2026 15:03:25 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Jonathan Cameron" <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org, "Andreas Kemnade" <andreas@kemnade.info>,
	"David Lechner" <dlechner@baylibre.com>,
	=?GBK?Q?Nuno_S=A8=A2?= <nuno.sa@analog.com>,
	"Andy Shevchenko" <andy@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] iio: adc: twl6030-gpadc: use
 devm_add_action_or_reset() to disable IRQ
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <20261128233649.74d80578@jic23-hlaptop>
References: <20261123035331.1871875-1-fuwh1120@163.com>
 <20261123035331.1871875-2-fuwh1120@163.com>
 <20261128233649.74d80578@jic23-hlaptop>
X-NTES-SC: AL_Qu2SB/WYukAr4yiRYukfmUwSj+s8WsO0vf4i245fO5B+jC/p9C8xZH5FI0bk0uaGASaCsRi5dhdN99xme618WLkOqf3NUBzEKTqCbAJDzVKUWQ==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <2afbebcd.e91.1a2261da1d7.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:aSgvCgD3l+E+zgtrkMV1AA--.319W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7h5gAGsLzj4SJQAA33
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMS0yOSAwNzozNjo0OSwgIkpvbmF0aGFuIENhbWVyb24iIDxqaWMyM0Br
ZXJuZWwub3JnPiB3cm90ZToKPgo+VGhpcyBkb2Vzbid0IHN0YXRlIGFueXdoZXJlIHdoYXQgaXMg
YmVpbmcgZml4ZWQuCj5JIHdhbnQgdG8gc2VlIGRldGFpbHMgb24gdGhlIGNhdXNlIGFuZCBpbXBh
Y3Qgb2YgdGhlIGJ1Zy4KPgoKSSBmb3VuZCB0aGlzIGJ5IGNvZGUgaW5zcGVjdGlvbi4gSWYgcHJv
YmUgZmFpbHMgYWZ0ZXIgZW5hYmxpbmcgdGhlIGludGVycnVwdCwKaXQgcmVtYWlucyB1bm1hc2tl
ZCBhZnRlciB0aGUgSVJRIGhhbmRsZXIgaXMgcmVsZWFzZWQuIAoKSWYgZnVydGhlciBjb252ZXJz
aW9ucyBhcmUgdHJpZ2dlcmVkLCB0aGlzIGNvdWxkIGNhdXNlIHVubmVjZXNzYXJ5CmludGVycnVw
dHMgYW5kIENQVSB3YWtldXBzLiBCdXQgSSBoYXZlbid0IHZlcmlmaWVkIHRoaXMuCgpUaGFua3Ms
Cldhbmh1aQ==
