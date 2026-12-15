Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312525;
	b=jJn7uDXPxWci7x9UDcJNnDF1kPHRX0Kwdvw270RJQFnTrbbjp+9GPixOMzayuWIz1hOz
	 ZbmbguEUvr3avQbpk3L8DZIW42u0ykU/zzdXSw9LuVLVI1sacMCPQ3SDYAs1NwXthM3Sl
	 XXI+wv9N2WHKQKLwAVaH+r6kOwYjPdZWjbvnIH3n1juYGN8KPxtiF2CKyrCjIEHNc4qi0
	 4Pjk5tFWrNGtPfBpqWgByCnhcn72zF+Nz4azRm43glH7fLRSh0J85rJyOItwwX4t4J0dq
	 2vwXSrWHBVQYRJjAa+Vwof5NAMi+0CPfDSsrDH5WEJZq2CF3W9pHxks0MHfWOc1eSMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312525;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rzrNw+HKiH6YANm5zJtpkY6Am9JICnIgbfl6XoyDQtU=;
	b=YM90H4s4PFXMLb3FW+NiMoJlKjIcSpiWy95+vNLiuxBPSZqqAfVG3yVpAU/u5ZFeL9zY
	 PfyNPS4elOzWBmt5FuJks+wp164EAUdY8BTSsWgCeCTd2de6BH4v6IrwphHGkvl3QdND2
	 yC1omjDCq24Ydzi7kYPihVlcfqpY+wmE7VNDKfs0qcETjHkdOGRMuXXU9Mqy9/M9HUGD9
	 iQas/K0XAlTDDyhfA47JJY9e4i4W6sJ4TNNfYKF1Z+COKN6xj2z3KeujyE6GHOQKD0hxT
	 njIBjwtez2ZDlMd1MnxlY2ripIN3jGB3xCJlP7FXjidYqBl6KTFAwYXMyqTkxTtnbTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwLVMPwO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FFC606A31D;
	Tue, 15 Dec 2026 05:28:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwLVMPwO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1171F00936;
	Tue, 15 Dec 2026 05:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312524;
	bh=rzrNw+HKiH6YANm5zJtpkY6Am9JICnIgbfl6XoyDQtU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VwLVMPwO6ZLwGAV+1/rkJqu43WjuU1nTy2UAIQP8tqbkETd3x4DsWPuf0v1rGP85E
	 KJdItQjm7zbmqyDsElf8dZO0G74HwZPAjP/Ee1k1vU+9n3gTrf3RXWVofC/r0w4CNL
	 MypmaYiV0IQNf0XojkGVffGr8KoVfkCSo9QAka9XKggQf5O1/87GiaNj52b/QWxdkZ
	 SK4NpzbZXGyYgUYk36Bc5rYlYSFEUxztVFn3LOzPqN3o1ziAGcPwf3yu/8CSdwLkEg
	 5R+fKosJ5gXmxRslobLfEW/8K2z4lQulXeLmfB0OmArrovxwYIikiHmPuw/D/au1lG
	 LGTQWBq2mClXQ==
Date: Tue, 15 Dec 2026 06:28:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Miao Tianzhong <3514767322@qq.com>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, 
	Aurelien Jarno <aurelien@aurel32.net>, Maxwell Doose <maxwell@maxwelld.cc>, 
	Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v3 0/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261215-loose-orthodox-puffin-a22dd3@quoll>
References: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>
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
In-Reply-To: <20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com>

On Sat, Dec 12, 2026 at 11:24:42PM +0800, Miao Tianzhong wrote:
> The NXP PCF8591 is an 8-bit A/D and D/A converter that has so far only
> been supported by the hwmon subsystem. As Guenter pointed out, it is a
> pure A/D converter with a single D/A output and belongs in IIO, so this
> series adds an IIO driver and a devicetree binding for it. It replaces
> the earlier hwmon conversion series.
> 
> The chip is still used on embedded boards to read simple analog sensors
> (thermistors, light sensors, potentiometers), and its DAC output is
> useful for setpoints and control signals.
> 
> Patch 1 adds the binding, patch 2 the driver. Patch 3 marks the hwmon
> driver as deprecated and makes it depend on !PCF8591_ADC, so that both
> drivers cannot be built for the same device.
> 
> I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a
> PCF8591 on i2c3, including sysfs reads, DAC writes and a basic loopback
> check. Thanks to Aurelien Jarno for confirming that moving the driver to
> IIO is the right direction.
> 
> Changes in v3:
> - Use the #io-channel-cells property name in the binding commit message
>   instead of referring to IIO channel cells.
> - Drop the | from the binding description and document the channel
>   mapping through the #io-channel-cells property.
> - Add Guenter's Acked-by to the hwmon deprecation patch.
> - Keep only the copyright reference to the original hwmon driver and do
>   not carry over an authorship entry for it.
> - No functional changes in the driver; it was rebuilt and re-tested on
>   the board for this revision.

Where is the rest of the changelog? And lore links added automatically
by b4?

I also cannot find v2 in my inbox... actually this also was not
addressed to me - I found only v1.

Please start using b4 to properly address patches.

Best regards,
Krzysztof

