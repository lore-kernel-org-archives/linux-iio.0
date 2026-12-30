Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626269;
	b=Kuykh93gikEyI7GJ22x/kWa7MbbMbPG8Ywh8wWdMtJMaWfN602Y2JWxkbO+XI3XyEGZJ
	 sZOWMKZ/ce7HHJGzyiooO7+ZYlxFs1hp8WZe9wOKDvTotdZvGGM9/IWRcSAXtwypAXk6F
	 RBu6agFXFwdwD3vqrs9v/wYE3Z09/rYt8FXhl+3fpIJF//qNuhgygUdCA1wMqueLTgNsh
	 1tylEl4U5vNJH16YFuMDF5sqNzYlM9VqHXsjaQYW533jcT1ItUYouH48uxSrCz9MOW+Hj
	 QLLg+obAx0m6E7e7dJW1sLrJfqJ99RzkjL+GR2MvW79ITHLhG0CRUYc4dIbJNj8gTKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626269;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=RhIrH3Fn3EJWTFsFHLQK5zciMWStuy1FJRvF78kqMuQ=;
	b=R+pPgWlKtH8Mr7bxk/0jTWFHEbRxdEvlhl7aSMY/8wyePc+zmjgLPlS6sW9oV7BKUspL
	 Cx3qjvUVolYWd11tojXuDxzz2jucgiY29cyyE3HwZowCyUh761Hk4rG6u2Yy+8QbVp15D
	 UKRgjT8de188ogbo0m8y24Tbzc1XD/8Gz0SS55Fw4L07yZ5gu3NaYB+qtil+yHSaWutQQ
	 io+Du7Bw2ioqhwXeMOVZC+tT2mEg/KmLggDc7wxNwhsUjiFkBo/StnMt8Nsw261aUeANr
	 iNYTsNOARG7hgiBbvdT4lb1n9IBhLhoivE5Mz5jpaqf5dIBOzt8eTzQxl4PwwZGB56w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xqYy4Ogy;
	arc=none smtp.remote-ip=43.163.128.53
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D98606A686
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 10:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D98606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xqYy4Ogy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798626260; bh=RhIrH3Fn3EJWTFsFHLQK5zciMWStuy1FJRvF78kqMuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xqYy4Ogymplf+4IqXFLCBmjFVGv4CPPoQAUPlLtT+lYsJxGm1of2jJwhELUo9d0uv
	 V93hjb/FK2E8PgfARCXjeqNv+v3gfG8n6HfoVHPdJ44HWOtd691OvUOTMZNTmoALeD
	 UzBEckY6auxgC//DB6XkIlk6frZxl65MQtxIQ480=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 6129329F; Wed, 30 Dec 2026 18:24:18 +0800
X-QQ-mid: xmsmtpt1798626258txmsznhmu
Message-ID: <tencent_AF2532B8AB92E754FB961FAEBF037D520007@qq.com>
X-QQ-XMAILINFO: NT7dO8ok7FP28SPQM87fDO9E9jKFnSfQYdkufcjbX8vH8I6rrk0K0ZrQok85wn
	 QfUefoOvRhp0/Wd73YrNxPyJ/7Lyu8effIAyvU1fIn5aAZGYIy/Z75VEebMPEs9EajIFs99q4ZPm
	 C+sOLXExoaUtsV3K6BNjiNHpqFVuOAnaidZUtnFGgsq7mCqOndVD/aCyE07XULyjCtQENZWTcLRD
	 FM9qsS7C9uHs5Rz/hpHdCJEknfigurL6urklSC23Nm1/cKJSi5l0mndG19WLyp2NvMt8Vq6vOf7R
	 ktHT1HdMpIbVt76V+rdgiL1cKGUBySx/+mnGcawZHzpWCB+0ne4aZdMdAIoPzbgWCDkeszT3CjIs
	 ll32a9A2itlgnKElrVQ6p1+ZQBmAqr5JKmUA+sPW2JowhfiAXy1xXqXmi4fdW6p3DhbpimSZnj7k
	 Rlw5gmH5rv4hWMEF7UZ7ClWwfjTQU0Gv/OhYhjxnBxwcT40fjeBIVGqV5lPmzifNRDIRLhdCtfoS
	 JSWz7ZUzcBAJS/g9CZAqONyveITpm3xMbPc8P6JuIvy4ou6fEpeUugr7LXPdJgjCfK0He9G6+b5P
	 Xz0smc/mI+SUgZjZmBbU8icKq12G9RCZbq0zmFWLxr/T9D5ieAVr8UKcqhG53ZRmaGPntSpTslAd
	 B/YWeKEEXfdlsYqhi0Ae0u074EbFl5vjXeyOIZCO3mL4YVvKNWS9IaaRhDDvsQwgYurmbd0NQwA/
	 QAnf08iR08nidjXMkqT/OX7GRWed1kyK+Dk6aaKbxyrlP4Wmai8p6DiKnPsXLlA58jd5MRqy41QK
	 9tk3umnRH5dkJcoCv0sQs8hNyYGbnGkX/rIGt2KhEmebtUc2y3nDuHGzxbtZzAWGdIgIyL//vKlk
	 RHS8WNI61zSy2O2vRP0/Sa9safouEEOkGJPRxn+Is7QjBpqE9DsKk+K9ujNFgAabao7xS1SeuzI9
	 9Fvzevp8ZDSbyYPgE2RD7cY11mVpApSEHfASFjwHx7bkCU4196d3tCMNcj01CE5MnAqPi2yF78XW
	 DbA+zvWAM1xI1milPYSwhL6sB0x6GAATu77beUS/9a7X3ivoYQ3IS9LykM1p3BOsTmhLMcO0dsxK
	 6e5IgOTFhqM3ypBzfWoI+MJX28z75ME2FSKUyz
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Congqiang Gao <2653430692@qq.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: chemical: sgp40: fix whitespace issues
Date: Wed, 30 Dec 2026 18:24:19 +0800
X-OQ-MSGID: <179862625921.147202.512194202531931665@qq.com>
In-Reply-To: <azPABT4oBpiZrRh3@ashevche-desk.local>
References: <tencent_78EBF66094F45B49010EB3E42BD5BF858305@qq.com>
 <azPABT4oBpiZrRh3@ashevche-desk.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 29, 2026 at 04:13:25PM +0200, Andy Shevchenko wrote:
> While at it, put it into reversed xmas tree order.
> ...
> I have a mixing feeling about this. The code can be improved in other aspects,
> such as use of BIT() instead of plain (1 << ...) cases. So, gradually it may be
> moved towards better indentation while doing real improvements.
> ...
> I would make this a separate patch as it's not a leading indentation fix,
> and makes review a bit harder.

Thanks for the review. I've sent v2 with the following changes:

- split the sgp40_calc_voc() whitespace fix into a separate patch;
- sort local variables in sgp40_exp() in reverse xmas tree order;
- add a separate patch converting (1 << ...) to BIT().

That said, I don't think using BIT() is necessarily the best or final
solution here; it is only a small readability cleanup for now. There is
still room for further improvement in the VOC calculation (e.g. named
constants for the fixed-point scale and other magic numbers, using
INT_MAX instead of 0x7FFFFFFF), which I'd prefer to address in follow-up
patches rather than expanding this series.

Thanks,
Congqiang Gao

