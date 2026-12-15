Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312636;
	b=Q05pBHIJ79v3Sj+IR5SF1zwlCRiXVjIGupKCLby+Gqj2TJBs4AtHnsqVEW247sIXElKk
	 RuJK4sTn8cXGm3pyjLuFsDUGVm0MTeRQ+mp6JS1NWHwzxwxhFkwESIz5fCm6HNZ6z8YOL
	 IRVBYvRS2ku1L5ybljOZGuF427WF95COvYGXCah3TZuYLStGxeW3iTIbm5ZxJiFNDPfVD
	 ByFz9z+ZK8/mPh/zfBOpn3s3vYhus8oQlotSTqXKKIXIe06L7o9KaXYQdAZt4gtzUL0pM
	 BCKxd59iQJndS1Fj1cuZX0jOboWByGYI2N+r9hZpTFrBivya2+5+Fbp/y+2UvWdz9Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312636;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BHZ1FeSGYBL07i+UuwENsqRcuSRJF7hN0jcWLTjPhZM=;
	b=vQTvvuriqAY7PtEkJGNIAvf/W6B2jQO1SRCTf1DmdDoGiZR1uDUJ1rr1fyg+RneD/gAD
	 LYH6YL1jZGExzHXVXmBsSmxKNn/ceE3Vc5veYPrLlkoimLHK72N28s0QFPfQMeOj6K81k
	 ImmL+aceBkmoibV6EHTUnM9D5ojAsClm1bFiAQkzmZVZHpv1ojHrJuOvC0F2ZhFUlv/MR
	 clJBbK49IyhKs46zniH+zUu4OKwJHicssHlz2gkF3Zhqj0p1WGFQZLz5kZVsd5AtC3oIk
	 CojAu/8jE07R2R+Jz0wFfYrL2E3tgdj4iHRQHfBBPb0fJuKTamBZSlaV4lvyHnBt2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsDUV8eJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381FB606A31F;
	Tue, 15 Dec 2026 05:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsDUV8eJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 381DC1F00936;
	Tue, 15 Dec 2026 05:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312636;
	bh=BHZ1FeSGYBL07i+UuwENsqRcuSRJF7hN0jcWLTjPhZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XsDUV8eJZHYhWzaOemiV4qVBvucLtnge/SuoP01P3z+eeq8jM4Af3MiLy+ew4OWGD
	 rQBGr1g5iIn/CfY2KAmS9M0kIVjoeRs6MTujnjzPMoKaIA0VNnkizoY91ZXDXCpjZv
	 QFyDjdCA6awgUqCSgEWr07FVmCgCBsoUxkTqVNhsL5F2VHntDyYPWZty7a3IUrIhuP
	 BmaT4keJy1wcsGBehIS1joRi+2OoUDXfujOxXCvzyCn8tYU8hrtOVJFa9xkhBUkOs5
	 LugqHfod86hceZRN/jv8TZy5XgkgmtRa4e9YQlSh5ST4bLBceohOwJXMva3Q8oXypu
	 k4prma/GNqVKA==
Date: Tue, 15 Dec 2026 06:30:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Miao Tianzhong <3514767322@qq.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, 
	Aurelien Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>, 
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v3 1/3] dt-bindings: iio: adc: add NXP PCF8591
Message-ID: <20261215-bright-subtle-koel-8c5f22@quoll>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
 <20261212-iio-pcf8591-v1-v3-1-ea1c1e66044b@qq.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212-iio-pcf8591-v1-v3-1-ea1c1e66044b@qq.com>

On Sat, Dec 12, 2026 at 11:24:43PM +0800, Miao Tianzhong wrote:
> Add a devicetree binding for the NXP PCF8591 8-bit A/D and D/A
> converter. VDD and VREF are required by the hardware, so describe them
> as required supplies. The optional external clock input is documented
> as well, together with the #io-channel-cells property.

Do not describe what you did. We easily can read the diff. Explain the
hardware rather or keep it short. Too much text only hurts.


> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
> ---
>  .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   | 62 ++++++++++++++++++++++
>  1 file changed, 62 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

<form letter>
This is an automated instruction, just in case, because many review
tags are being ignored. If you know the process, just skip it entirely
(please do not feel offended by me posting it here - no bad intentions
intended, no patronizing, I just want to avoid wasted efforts). If you
do not know the process, here is a short explanation:

Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here ('b4 trailers -u ...').
However, there's no need to repost patches *only* to add the tags. The
upstream maintainer will do that for tags received on the version they
apply.

https://elixir.bootlin.com/linux/v6.15/source/Documentation/process/submitting-patches.rst#L591
</form letter>

Best regards,
Krzysztof

