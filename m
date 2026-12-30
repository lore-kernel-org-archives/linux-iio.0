Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798632420;
	b=0DJLRmfrBy+6NSERiemF8calN8ETxvHdQ/BRgDj3mTwRb7ibHvqrk5z6np/M7P5oLZn3
	 dv7xeQp1Zn9izStByCWTCYv6mhK8pj/L2XSkgFA6cD/KJhphd5e+5JnMDnXFpzVOSo8sJ
	 9EcnWd8ojCzyde9e8iIzvWbz4bthq5ICppxilwEAl/tYeHubBxa3ybj71dO5Bf0/6igdw
	 vXzoKQTTA2yXw8AnY1xRtKqbDFN9A6Mz6sSFew4C+G6FVnOYZLtlESHMwbkcCAtdFe7wo
	 8X8eetA5R6rn2ozJKt6l5rQbVuNRX365QpO8dnKCNka/aTQaXqGvceAa+P6nUr7hqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798632420;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UpF0feg60AsuI8qEMCoNh08I4eMq01KdXBOuP13ulbg=;
	b=2zrL7pMEfmEXBFv5hDLnY3hVmVwyX3O6JEOjdomOFav+bxAYqTOK/a6lNBagfwDC1glA
	 BfTcOJy79su/UJ+ZolLct9vYQnIX33c+V0nOa/M1iVVgcVlJ/oQ30V1IFcL+8JAxreH2y
	 KvFZWU9mKXWh/FAGD1fLH7E8CYl/hc1yEgrY7OXs39d8Xqeuf6u7TdOmMDrlb2sLEMXVK
	 25rl/dT2rBFBupvdjjzFnYoWllFVQMP4019Wik3jGEhSBEvpyfMw1mEBkuIGE1eSc5PQ1
	 QKtxkMXHHDNDitocdzKJb7/z6rQJaUHsTGy0P+m/aNOQD32r2c1A3yAR/KnALVLO6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew14abDp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C8D606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 12:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ew14abDp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823681F000DA;
	Wed, 30 Dec 2026 12:06:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798632420;
	bh=UpF0feg60AsuI8qEMCoNh08I4eMq01KdXBOuP13ulbg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ew14abDpjVcFS9+2rrokOV4Ud+kyjw4rh+aRzLK/YOqNjgzet2L06zctGpV6lTLF4
	 rmJSCzlAhrrL+bWmdu2VmOh43wuKvLN7vxni7fnwuV2tJW36f1X4KEbxkvADVqx/EI
	 au8wiPtJPFyiWGU2b17px/07F0vRKd9jd55J6uiS3QSOdJzd+DJoAAICIuoIi089Hh
	 rV6IgX4Wl7//RtMGn0THZ5bk0OkHU0/rfkgnaCbxqF0XuoTOEnEO3uwEX/tS4Jvw+t
	 WuoAPNGPppVyM3nyGAPhH+9qcWql8/fe1ckPDR4DL8bkTzwwvNOLLD0ni26tCCLcZo
	 PByYlnPqwgx5w==
Date: Wed, 30 Dec 2026 12:06:51 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Carson White <carsonwhite060@gmail.com>
Cc: linux-iio@vger.kernel.org, peda@lysator.liu.se, liambeguin@gmail.com,
 and.amer@gmail.com, andy@kernel.org, dlechner@baylibre.com,
 nuno.sa@analog.com
Subject: Re: [DISCUSSION] iio: afe: rescale: Positive val with negative val2
Message-ID: <20261230120651.5c9b0d33@jic23-hlaptop>
In-Reply-To: <CAMrKeeF0ef4e5itQZYoheWWC47EOczQ+5Ph9dkCyOby9HJw4fw@mail.gmail.com>
References: <CAMrKeeEj5jF7LRTv=pjne-viErJL_P6UPM3avHE1V9bsW1DnVA@mail.gmail.com>
	<20261218185045.408269ab@jic23-hlaptop>
	<CAMrKeeF0ef4e5itQZYoheWWC47EOczQ+5Ph9dkCyOby9HJw4fw@mail.gmail.com>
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

On Sat, 19 Dec 2026 18:27:43 +0900
Carson White <carsonwhite060@gmail.com> wrote:

> Hi Jonathan,
> 
> On Fri, 18 Dec 2026 18:50:45 +0000, Jonathan Cameron wrote:
> > I'm struggling to think how we'd ever get that combination.  
> 
> (1, -500000) was a synthetic example. I haven't found a scale
> provider returning val > 0 && val2 < 0.

Good!

> 
> I did find a case covered by your broader val != 0 && val2 < 0
> check. I traced the path with Coevon and replayed the 48 scale
> vectors from v7.4-rc7's iio-test-rescale.c in a standalone C
> harness. Two produced a negative integer and a negative fraction.
> 
> For example, with IIO_VAL_FRACTIONAL_LOG2 (1, 1) and a gain of
> -8/3, rescale_process_scale() returns IIO_VAL_INT_PLUS_NANO
> (-1, -333333332). The divisor in div_s64_rem() is positive, so
> the quotient and remainder are both negative here. The scale test
> compares formatted values, which hides the difference between
> (-1, -333333332) and (-1, 333333332).

ok. So we should never get that -1, -333333 case so that one wants fixing.

> 
> > That one indeed wants fixing. Probably an artefact of no negative
> > scales.  An alternative might be to just not support negative scales
> > at all?  
> 
> I'd keep support for negative scales. For example, adxl355_read_raw()
> returns (-110, 497238) in micro units for temperature. I haven't
> reproduced an offset failure on hardware.

Ok. I guess that makes sense if we have an inverted raw value.

> 
> I'd keep the offset fix for valid inputs separate. For a follow-up,
> I'd first normalize the pairs rescale produces and test the raw
> components. Then both rescale paths could return -EINVAL for MICRO
> or NANO inputs with val != 0 && val2 < 0, preserving (0, -500000).
> The existing "4 negative" test feeds in (-10, -123456), so I'd
> change it to expect that error.
> 
> Does that split sound reasonable?

If I'm still following the discussion right, then yes that sounds
good to me.

Thanks,

Jonathan

> 
> Thanks,
> Carson White

