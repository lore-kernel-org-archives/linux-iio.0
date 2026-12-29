Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798576426;
	b=msD5qYGkMSptxP7CCuuLsYfrT4eqNKlTUbhbAW+iKbv6bgF3+dgCAW6hrUzArBQ5sc5u
	 TMZ6bg35W2rfP4REVA7xqdEpw1/aRnYNHqO46DvVYcZINmse7ApQzd+bhnqNqekg1tHCz
	 EvhKkAH+V9eryGj65W54b1l+isSbPl4ikZxM1N8nLq6oybH1U/gWof8ZRyrBUgTPT84h8
	 fOOIetS0H3g2Z5G/QxC5ASCNYwWEKvPX5rPYcbltQgx9c5HV3CanyuDtt6B9tam5Ff5Yg
	 fomxZSktERvf6P7kZ7sdgd0q8TkxMBVOA5qPdRMj6vci6Fd3nTscfnmPmtWfUEVI0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576426;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OJbjWR0SidWNoSUWb1naiQ6ZDFqfaxxE99l5v2o5Nkw=;
	b=f6519Xyp3FhK60zwzSemhpjjqkvIJWBsfcaBjjwMK03hlpkHComc9iwUhjUdQG7+NvXr
	 JpIPuXnLltyLtLQ1qASCxOwIoGnHMYPwUDKZ7/pWPLyGtVabQjx0L5dhYqefzL7Tl/IoW
	 AFhyPWt5A0AohRXwgnmU7uEwbIfA1HGYNtS3c4wvYynfgxuFnuE87EEzIWkygpW5111sR
	 uHDB7iN0Tt0l6s2yvbWxYNngpPRz1u7w9P6BKPqgFd5Mm4caQN6iAc5uCfHpl6eeqYGmL
	 w1RsC3QYDWDglQg27AyW14K4uBi1sPPD8r4z3YCSqTLWFj2jwrp6IATpn7Z+dxaLbkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0FUxR+W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DA2606A31F;
	Tue, 29 Dec 2026 20:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0FUxR+W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C83E1F000D9;
	Tue, 29 Dec 2026 20:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798576426;
	bh=OJbjWR0SidWNoSUWb1naiQ6ZDFqfaxxE99l5v2o5Nkw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=L0FUxR+WWn3Z9SIqFV6ujxnv1Dc69AUDNbso0Z+28wmrXC3fLJj+8FyDzpbrxMYFD
	 FS0Bvjhki5SlNW3SM8AxofZnRyLgmYOi73HQWTyVI48RRtrkTihBZu+9FHugOdX0m4
	 yNavxcniMpuuotdQyOx1ulMrsg5JLA7y6mN3Wq+P3g0s3AZcdk298G82nRP7laKTJ2
	 tF31GANHT2rFgjX3oY/XGd86nOqBDKuUvUVbSoCNjSjUmxgdZ+RK0aPsMDQCjU6jFK
	 L79WjM4crf6N9LhLPXNV9pfrVywcLkokSHKDdLsnRs94KHtFmJKle7DddPuFPqXgGz
	 /SP+4Qp5Tg9mw==
Date: Tue, 29 Dec 2026 20:33:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Miao Tianzhong <3514767322@qq.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Krzysztof
 Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Conor Dooley
 <conor.dooley@microchip.com>, Guenter Roeck <linux@roeck-us.net>, Aurelien
 Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>, Joshua
 Crofts <crofts@kernel.org>
Subject: Re: [PATCH v4 0/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261229203337.6b816c87@jic23-hlaptop>
In-Reply-To: <tencent_53A6002739D6A8C17BAEDC0B850DFF6B4A0A@qq.com>
References: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
	<20261220131042.5773d4e4@jic23-hlaptop>
	<tencent_53A6002739D6A8C17BAEDC0B850DFF6B4A0A@qq.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Tue, 22 Dec 2026 09:47:44 +0800
Miao Tianzhong <3514767322@qq.com> wrote:

> Hi Jonathan,
> 
> Thanks for the review. The PCF8591 does not require the external clock to
> be present before VDD; the safer order is to enable VDD first and the
> optional clock afterwards, so the clock is not driven into an unpowered
> input. I reordered the probe accordingly and will send v5 as a follow-up.
> With devres the clock is also disabled before the supply on teardown.
Sounds good. I'll pick that v5 up once you've sent it.
No rush though as we are very early in the cycle.

thanks,

Jonathan
> 
> I left the control byte ASCII art as it is for now, since it is not needed
> for this fix; I can turn it into a define and drop the drawing as a
> separate follow-up if you prefer.
> 
> Thanks,
> Miao
> 

