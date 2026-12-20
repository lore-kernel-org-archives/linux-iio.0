Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774694;
	b=bD6Dr9hVXoJ1eI4jZCXRlH/c9MpfaM9SkBeSKt3QxWSZxjs3OICHlUk0uLZDsRtVzSTS
	 /5K+BUQ7MRXq54xzwT08xhLJP/HNIWnfRISlhl99dS1Rs6m9mcvWimyEXFqYXI5OxA59G
	 u7qkdzAZd67ahLJ9K+9zwoWZ123X3lZbf18VF72xnRHbGz1p8zmw0G58q0wzDkcN5G1Yo
	 aUTMmZ+Kx0hjN2PfycmMNv7eI0IlhHMgek33WAGQFQRrCDEblSCnuh0gqPxlcPwmRJQBq
	 wY4z5sywVYkejO11XmwxNljJ6V6VqFpZgkmvjH4ph6bBMhhlDLXoLsYhL6LX20JjYDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774694;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=870gqROFmNfjO9mpsfivBCgjEntzy2gi11XqaMl9d7s=;
	b=zaS0XCRi3lwBqOivZxdaJtSw4YnLn2rOOGv6CfYd7vtX79Zg5OAdB6Sg33TRwklcBGte
	 goV6mOTsjiSMxdTGnAYIMXeDYfkteQb/yv+cCrUVQHSdgXkADyCrte01ZQZPIMLk8hsXL
	 UTXWPKnMzAurffm18Li7F38s0/yrNWcTaBWAVN2EXgZ1yY8FED+5CRf5EdvUcdt0YvxfA
	 CDXFD21LbrMo5gXn+sRGEJ7Bsr8QYK9N6LzjnKJho0VylJId5L7dkv0uvQnovft6CX/4Z
	 P/3USQiZb9173rB9Dth5gnsm2XOlf45LDY8GTFrC6VNOVjbIR9lhMH+axrJiehr5+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpVlglno;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08419606A31A;
	Sun, 20 Dec 2026 13:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpVlglno
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB2931F000D9;
	Sun, 20 Dec 2026 13:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774693;
	bh=870gqROFmNfjO9mpsfivBCgjEntzy2gi11XqaMl9d7s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TpVlglnoewsXHK2VKFjLOsqUS2USw2NPMyiFnd7XBO/RKMxYT6r9rNNjn7BLesMpK
	 mtM+AYDAqtARg/QSbdZbBYW6kOnH3ip67wzz3GVIMCVn+onTJNDr45UKZsZqNj5KuI
	 QOQSDanBIoWIANUEpFXECaubYWZFlMkRmQuGqchFbP1augXTOge5CRi3auscb64Ie4
	 PH0nn/uouLLlIwflU92bOTvPG5elXmzXowDfOwgckMqvMQyKqxUkQJXgIrg6bWGcQQ
	 FPKlyicAqz/a/6qZ+6nF4zFtlllL8061EqtW70I9833YnOPOs9bor5ZV7ITlVlCNmi
	 UUx9n4j9d+NIg==
Date: Sun, 20 Dec 2026 13:51:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Viral Patel <viral8854@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>, Victor
 Chernyakin <chernyakin.victor.j@outlook.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Andy Shevchenko
 <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v4 2/2] iio: magnetometer: add Infineon TLE493D-W2B6
 driver
Message-ID: <20261220135123.726da2e0@jic23-hlaptop>
In-Reply-To: <20261220-tle493d-v4-2-c46c96b0d14d@gmail.com>
References: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
	<20261220-tle493d-v4-2-c46c96b0d14d@gmail.com>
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

On Sun, 20 Dec 2026 10:35:40 +0530
Viral Patel <viral8854@gmail.com> wrote:

> Add a driver for a 3-axis Hall effect magnetometer with 12-bit
> resolution and a built-in temperature sensor. Communication is via I2C.
> 
> The driver runs the sensor in master-controlled mode. As /INT is
> combined with the SCL pin, the interrupt and clock stretching are
> turned off.
> 
> Communication uses raw I2C transfers rather than regmap. Once the PR
> bit has been set, a plain read always begins at register 0x00, and the
> register address byte of a write also carries trigger bits.
> 
> Channel data can be read through sysfs and through a triggered buffer.
> 
> Datasheet: https://www.infineon.com/assets/row/public/documents/30/49/infineon-tle493d-w2b6-datasheet-en.pdf
> Datasheet: https://www.infineon.com/gated/infineon-tle493d-w2b6-usermanual-en_dc6d4e62-cde1-4d4b-87bb-c3368e25e35c
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Viral Patel <viral8854@gmail.com>
> ---
>  MAINTAINERS                        |   6 +
>  drivers/iio/magnetometer/Kconfig   |  13 +
>  drivers/iio/magnetometer/Makefile  |   1 +
>  drivers/iio/magnetometer/tle493d.c | 584 +++++++++++++++++++++++++++++++++++++
>  4 files changed, 604 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 857422d8fd65..10f6ba6d1b3a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -13148,6 +13148,12 @@ S:	Maintained
>  F:	Documentation/devicetree/bindings/sound/infineon,peb2466.yaml
>  F:	sound/soc/codecs/peb2466.c
>  
> +INFINEON TLE493D-W2B6 DRIVER
> +M:	Viral Patel <viral8854@gmail.com>
> +L:	linux-iio@vger.kernel.org
I dropped this.  Your patch series cross with me apply a change that ripped out
all driver specific list references on the basis that the top level catch all entry
for IIO provides that.

> +S:	Maintained
> +F:	drivers/iio/magnetometer/tle493d.c

Applied. If it turns out my quick datahsheet cheek on the voltage thing or
any of the other sashiko reports (all valid but so far things we have decided not
to cover) require fixing before this goes upstream we can do those as follow on
patches.

Jonathan
