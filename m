Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041275;
	b=e8CHYfJNE8laKZiQPe00gxQ8xaqJ3nQPJsJL+kxHQ8R4LdxAvz5xD843BZl1LiKlZkrL
	 v7rC90JwH6tup0K+ObPz9EdQh4VIc2jyqzfWxpfqzqQbtWhLJgAsbjQaGfruVsW4mlNvr
	 jBom01Wet5EGNQkoNiwiN+zzN7YfeJYP8P6q5M5qFGPrD8WFclrpNQCme6g6YcOE4tb4U
	 q9evGJcmjBm0a7ueAGy7rg5rfpV3ubyPFcxi7andbCMXq67SMd2UJe+LnlfOATbIYEZJb
	 bB34CDrgjaRUII5OSkqCfi9KX8s6A6H9oxHREdMJLjRCEmdJZfes/gHAisLTbBUh/SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041275;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xtcXlhuYgNXQp5TkCho9qttHIZi5+r4TkkMf50dDRvQ=;
	b=YGUYE2/Q7T6/tcmDZA3YBb2D1kDT4IXI1hPt4LtgyJRaMmq+ogrbSiQ5eBcBPTnTYWpb
	 RYknu+njKHmr5Bcx0C4XJZqkuEn2uWOJT69gWxKorBjnCOKHoLz+cFz0fZDLuZUqegtdy
	 cLkpjdceoRACpmxlG6Y4sDviEoTD3XhjJO0mg2JOnodQ0iQBJFWGzqP4Iw8O8C3E+vU5B
	 CR+OLcsaOFzc+c4DoaXfLeWOCWs+MTNju99v7g9PXguYGWGErSklSmtHsyBpxtEStYM40
	 zLIXsiUh4Bp2mn15Dfdj/66cYCEeSMB8vWUTbp1Y+GkH2RvqIaqq6WeQu8+IR6xdrcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNoNDxjT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ABE1606A31A;
	Sat, 12 Dec 2026 02:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jNoNDxjT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85BC1F00936;
	Sat, 12 Dec 2026 02:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797041275;
	bh=xtcXlhuYgNXQp5TkCho9qttHIZi5+r4TkkMf50dDRvQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jNoNDxjTZehuwNL+X1ZXOd58uG4zpk6UWrdB/ekteuJRwl/qTv0xQcQYAj3pYcNDw
	 P6P1S4nGSUo/ip12nqXQCHBH805TTjnm51TGEhY8zADYAsiZtRcUUI2+LctJEBXUIu
	 a13CG1M4bI47hcOD2K6x7bdWfkSY6WWLgs/fEcsx9A0LkXMwV+RpTuu3RWPBERvGdT
	 QxCLkmL5Fy/urbCMrtI2SOWrYQcSsw1yYGiRH8Tn8sf6taCTf3S3ILhNB2rg4G14Mt
	 V3ApuXXATh3xXEVEfC+GlvGBsygYI3qsJtaHZtvhXVagQBnZCVF1czdMxS5gMeCDxc
	 IrHzFYnx97hWQ==
Date: Sat, 12 Dec 2026 02:07:48 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Aurelien Jarno <aurelien@aurel32.net>, Maxwell Doose
 <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>,
 3514767322@qq.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: adc: add NXP PCF8591 driver
Message-ID: <20261212020748.03ab4fac@jic23-hlaptop>
In-Reply-To: <fd688328-339c-4ab5-b857-d4cbc5988671@roeck-us.net>
References: <20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com>
	<20261211-iio-pcf8591-v1-v1-2-916dc73e6190@qq.com>
	<bf3a5f90-cf3a-4808-a649-a0739b49356d@kernel.org>
	<DNHX28NG7AG9.221N6RRJAH8X6@maxwelld.cc>
	<axw6CzCO2yZ2tQWD@aurel32.net>
	<fd688328-339c-4ab5-b857-d4cbc5988671@roeck-us.net>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 10:28:24 -0800
Guenter Roeck <linux@roeck-us.net> wrote:

> On 12/11/26 09:59, Aurelien Jarno wrote:
> ...
> >>>> +static int pcf8591_read_raw(struct iio_dev *indio_dev,
> >>>> +			    const struct iio_chan_spec *chan, int *val,
> >>>> +			    int *val2, long mask)
> >>>> +{
> >>>> +	struct pcf8591_state *st = iio_priv(indio_dev);
> >>>> +	int ret;
> >>>> +
> >>>> +	switch (mask) {
> >>>> +	case IIO_CHAN_INFO_RAW:  
> >>>
> >>> Wrap the case with brackets, as guard() needs a scope for it to work.
> >>>  
> 
> Maybe use scoped_guard() instead ?

+	case IIO_CHAN_INFO_RAW:
+		if (chan->output) {
+			guard(mutex)(&st->lock);
+			*val = st->aout;
+			return IIO_VAL_INT;
+		}

Which has scope via the {} around the guard.


> 
> Guenter
> 
> 

