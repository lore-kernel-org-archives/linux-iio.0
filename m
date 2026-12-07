Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609841;
	b=Q2/o6f/fQJIKiO43ZrpMwA/6oWg3E6bFire9gLkTs493/a6S6FnDuWQUYjQjZD88zELW
	 EhWCCLrhAkReL93D9SLktjG5dUGub0/BYTeqAtFeY/+O0XfSlPAhJuPTUgEW3XWP+Dkgh
	 ialObx1m5J7cUas+yweYe7umcsx4qPOa5tk/FbrovArDNmm4UADywwoaUuPzWuwXzpryc
	 nIEK4UB16Ysc4IZtsY7DwUnpxyDCpFCRX4iOdZ6rYpwmP4yVy4wn5UaOLi57468EVVtme
	 0qfCsywJwWN9KxbfWqmYZFRGRYsRCFyVIrZTrKpwuuO/Y1Azvdill9fXtq8VKF9YIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609841;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=HSOcwtCvwlgR1ISQaIe8+O2KHlFuelFg3HMohSTWqwE=;
	b=oetLW1laa1Z4QXs8Xck64Avc8I9Fj60J8pyp9kfkxI+B+OG8Einy0TXkSDktY07qoCac
	 qziATyOqNEpWFtU5hIaWYTvVjRm+1JvC8p7nPFyr3aaAA7QWv9t0oKZLSyRag9dwor3Oi
	 dFolHdD4zE8klCeEwFIIGbId8iAEVfl5hgWEENCrpM1FwpinaOCyrUJppPKkfGWKaEFPD
	 10H2663oHGoV/ZUQklS/aOXZgOqguN7iztP1CSTIGAN87U0nDEXj/U/rZ6aWSOy81cCWW
	 TTtBrtXx+u2lajw2r4Cnuoh1wpeXS62JzlI5ndEHrO52V5dUtwZdXp2f/RXAxoamwqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WPLOe34S;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47BB606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 02:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WPLOe34S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=HSOcwtCvwlgR1ISQaIe8+O2KHlFuelFg3HMohSTWqwE=; b=W
	PLOe34SYdKg5bxZyX2YvglUkf5aEwQCU/Bcklr0d3wJJANoiONoIJfuSyjS5pMX6
	Ewrp0sgrKsFx12tw/l7bMztmk8101rws/j/PIAX16GBZ/ShTA2/bD2j7FMQz9WuN
	5HSzyGrwM8U09pOsf3pVHak1RTilUGDs46ngakBIDs=
Received: from fuwh1120$163.com ( [240e:604:311:b4ab:902d:8f61:4de4:8024] )
 by ajax-webmail-wmsvr-40-144 (Coremail) ; Mon, 7 Dec 2026 10:16:42 +0800
 (CST)
Date: Mon, 7 Dec 2026 10:16:42 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Jonathan Cameron" <jic23@kernel.org>
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
	giorgitchankvetadze1997@gmail.com, dakr@kernel.org,
	u.kleine-koenig@baylibre.com, kees+treewide@kernel.org,
	gg@slimlogic.co.uk, balajitk@ti.com, oleksandr.kozaruk@ti.com,
	linux-iio@vger.kernel.org,
	"Andy Shevchenko" <andriy.shevchenko@intel.com>
Subject: Re:Re: [PATCH v6 3/3] iio: adc: twl6030-gpadc: delete redundant
 dev_err() messages in probe
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <20261207001030.69c6bb00@jic23-hlaptop>
References: <20261205143623.2692915-1-fuwh1120@163.com>
 <20261205143623.2692915-4-fuwh1120@163.com>
 <20261207001030.69c6bb00@jic23-hlaptop>
X-NTES-SC: AL_Qu2SBPqbtkAr5CSZZOkfmUwSj+s8WsO0vf4i245fO5B+jC3r6CUveUNTGlLR2fCLLiK0iQK1eRxqzst6V6hAZbotmQYEGQ6jueQTfYJKBuYIaw==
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
Message-ID: <2a74861f.1ddb.1a24e4a00b4.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:kCgvCgD3X_oLFxZrEW59AA--.1159W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7gsox2sWFwtOhwAA3i
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpLAoKQXQgMjAyNi0xMi0wNyAwODoxMDozMCwgIkpvbmF0aGFuIENhbWVyb24iIDxqaWMyM0Br
ZXJuZWwub3JnPiB3cm90ZToKPgo+SSBkaWRuJ3Qgc2VlIHdoeSB5b3UgZG9uJ3QgaGF2ZSBKb3No
dWEncyB0YWcgb24gdGhpcyBvbmUgYW5kIGI0Cj5waWNrZWQgdXAgZnJvbSB2My4KPgoKT2gsIEkg
dGhvdWdodCBJIGNvdWxkIG9ubHkgYWRkIGEgUmV2aWV3ZWQtYnkgdGFnIGlmIHRoZSByZXZpZXdl
ciBzYWlkCnNvbWV0aGluZyBsaWtlICJmZWVsIGZyZWUgdG8gYWRkIG15IFJldmlld2VkLWJ5LiIg
SSdsbCBtYWtlIHN1cmUgdG8gYWRkClJldmlld2VkLWJ5IHRhZ3Mgd2hlbiBhcHByb3ByaWF0ZSBn
b2luZyBmb3J3YXJkLiBUaGFua3MgZm9yIHRoZSBndWlkYW5jZSEKCkJlc3QgUmVnYXJkcywKV2Fu
aHVpIEZ1
