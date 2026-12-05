Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480983;
	b=fKLT+UWqKVAWis30jNhhNdTZ9+yjY0i1ZFhGld8lYR9k30SybNGnN2cV8WJiVFTdPvQv
	 XhI1GwGK6R/6NZVTAguAI9jHYj8aNpIXqkwGrEbBoosDP9TX8Gf2V0re74Cn8pQKazrmP
	 klTVaGz+P/COaA5N//my/tlRBVgHQAz3KPZL9aXWsWCxjCDDrvpA+T+lrJgY0AN7WqQF2
	 0BDYiOjI2jYFNUfb9/odYtYyhkeIHIAInBqFohopcqhgNCLMemHzymnIunLylZ+dJGmFs
	 dNkf5iMs/mcFlDviVVT7quM3VMp85mx6M2NzKzoSwVejKGFuJ7+Gnaq8q8glR7B8A8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480983;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=bKv16Q2QkrvcZGe8U8PjPqTnnf/hXfvNIHNdUDgo4Qs=;
	b=fB8vn9ZuATZ7Xp+snLTXguw6GFLumfCotsCFDMAa0RBsOjvTNtkRYIoOqbJGtWd00lf1
	 5tvMFvSqK8SEhPnkhftWDEFK4uGG053gUFEjRRZYlKCbmkR3Uh1cvhJBUh4P9iHlnC0Pz
	 VOz5+H7orlsTlGfK7yIYRZgAi8QPFW6PSLWJVYpBHfwMomKGgkHRKv0ZsGONAeA76GEEE
	 cGfkq2ote0gDL7edXi6NxpA/YSqZB6Y00f1/JEzimshTkktQ8QUXXvAkXLMnRotxEj0it
	 ZvKZ2fRR7uWWpIj9kBw2Wvx3tV7hxWrq3e8B7CAtdSYiTYZnfvYP1MCdheHFGOVJNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gmB3c4JW;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00436606A322
	for <linux-iio@vger.kernel.org>; Sat,  5 Dec 2026 14:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00436606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gmB3c4JW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=bKv16Q2QkrvcZGe8U8PjPqTnnf/hXfvNIHNdUDgo4Qs=; b=g
	mB3c4JWrBky8Sml7ddEbA0NNSWXKlFcZM1eTIJKhum0kbuUBnaEC9S0anJ7j3aWA
	EB4BeZ8fX1KBhHHhrKAqgplU3Gic8Q5a19oLjTfuHfSzW5+2cZpW3cxN1Osq0E/z
	RLMiuNBXJwKVRufwLDRmO77DLtR6V4Sv4UMQERALGU=
Date: Sat, 5 Dec 2026 22:28:56 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Jonathan Cameron" <jic23@kernel.org>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
	giorgitchankvetadze1997@gmail.com, dakr@kernel.org,
	u.kleine-koenig@baylibre.com, kees+treewide@kernel.org,
	gg@slimlogic.co.uk, balajitk@ti.com, oleksandr.kozaruk@ti.com,
	linux-iio@vger.kernel.org
Subject: Re: [PATCH v5 1/3] iio: adc: twl6030-gpadc: use
 devm_add_action_or_reset() to disable IRQ
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <20261205003208.4cda38fe@jic23-hlaptop>
References: <20261204171539.2120579-1-fuwh1120@163.com>
 <20261204171539.2120579-2-fuwh1120@163.com>
 <20261205003208.4cda38fe@jic23-hlaptop>
X-NTES-SC: AL_Qu2SBPiTv0Eo4CCaYOkfmUwSj+s8WsO0vf4i245fO5B+jAzpygMZcVZ6N2fJ0+WeOiazmyCdeR9jz8Z2RJZ9Y5kuZURfdR5kohuoeAUELZZNIw==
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
Message-ID: <2dab39ad.2e8f.1a2469ba861.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:fSgvCgDXf02oHxRr1MN8AA--.552W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QjRcWsUH6jSRwAA3Y
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMi0wNSAwODozMjowOCwgIkpvbmF0aGFuIENhbWVyb24iIDxqaWMyM0Br
ZXJuZWwub3JnPiB3cm90ZToKPgo+VW5mb3J0dW5hdGVseSB3aXRob3V0IHRoYXQgdGhlIERldmVs
b3BlciBDZXJ0aWZpY2F0ZSBvZiBPcmlnaW4KPmRvZXNuJ3QgYXBwbHkgYW5kIEkgY2FuJ3QgYXBw
bHkgaXQhIDooCj4KPlNvIHBsZWFzZSBzZW5kIGEgdjYgd2l0aCB0aGF0IGZpeGVkIHVwIGFuZCBB
bmR5J3MgdGFnLgoKUmVhbGx5IHNvcnJ5IGZvciB0aGlzISBJIHdpbGwgc2VuZCBhIHY2Lg==
