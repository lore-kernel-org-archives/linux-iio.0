Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506527;
	b=n6XLgQxAaMc3leOYJolS/YAkAWNIhaa8iL/yG9eN/JeyjEXag/ZRopKmdc89JnCJQLZF
	 k6f/V5uF0A0HH7zz9w6adSvZvKNmlVW1Ij5DscJVMRbJGuW1MTltgAhIfXXzxCI2QC+Qg
	 SeVtswhjB6U+xu6E1KQOLSSLlzWjNg0zNVEj1Mm2afP7v9QjJP3leHL6O3IcnviYAbDnY
	 f49fUrTv08dbO4tGkld4c00lX4oDCDooBTFJrlrNSROw+YSmL4piV3n0tP+0fNW/GMr7P
	 GCywQDhiLAt+UbzBb50d1F3c0a0mIFLvpZSAFMvrHfv9kk1J9RSnf2sn8DX0FIS8S0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506527;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/ZsJRIX5kMP/1xOBVKsIP/QvdJkqtMi2azOrzlEuX/A=;
	b=Vix+UFc6lDio65DT3r0UGKwk77i2HUX4qgD5L2T4ByI3aHq4QGsSmLSIv+EA4qNRLIdN
	 CYGfvJxtDThYP5+DLK+pw3OAzx6QoFjW+M5R6Vxpm4RHU8CF4wQ+vrcK6Tcq1UdPEHM4y
	 t8LO5GPUDymkpBn0yUJAFDjplGuii64fTZKcnsaBtBd9o3kKXMDhOakeWW+F3tBEJGucz
	 sRID1ow4YmlW4N7i6Oxmrg9eyn64gkR/9QW9i+CUIrjnkA/hkf61uchCeUJn9xvzRz7d/
	 e9dlAmJcqjiZjCEBOVSpIxPgR9f4HdsGs73wrpgAvEeN6hTBlKrC69Y320ogInaJ1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHktQ9r7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D7D606A31D;
	Thu, 17 Dec 2026 11:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHktQ9r7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EFF61F00936;
	Thu, 17 Dec 2026 11:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506527;
	bh=/ZsJRIX5kMP/1xOBVKsIP/QvdJkqtMi2azOrzlEuX/A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aHktQ9r7dnQj4qWxIZoiGFOJoKXFwxYr06lq0Xx2uYVf+7R5HO28oAZTMKFV/KFw7
	 mtoF+njHv/FDFxIaL/numRhaz1ZuZeSIH5W7QJKmolnKl6ccB4Rmsq39GNS0AI4P4d
	 dyC5d2nxBrtZ0i5iioLy6eafbkpyvXcwt5kke3N0kTLOcQ4hfs4sdRD7eMl+gsWCHX
	 Kt4EOH7cJk1W2ptXKWBNr6S9iplHm9aM+jgy9M3I0TLBvk0zr/Zhtrz/J2IUmlR2nM
	 9nVWnluHsVLoGltbRmQIST5KZn7Uqft+Muz7ciZj5MD6iXtpSX56rAEN7sAB3+QPy0
	 jZFK0JqnOp1ZA==
Message-ID: <b72b8bde-dc04-4439-a545-18ddc43eff37@kernel.org>
Date: Thu, 17 Dec 2026 12:22:03 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 1/2] iio: accel: st_accel: Fix register reads over SPI on
 the LIS2DS12
To: karpacho8@gmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Cc: Kaustabh Chakraborty <kauschluss@disroot.org>, linux-iio@vger.kernel.org,
 stable@vger.kernel.org
References: <20261215-st-accel-lis2ds12-v1-0-103b50e633f1@gmail.com>
 <20261215-st-accel-lis2ds12-v1-1-103b50e633f1@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261215-st-accel-lis2ds12-v1-1-103b50e633f1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 14-Dec-26 23:50, Karp Arabachyan via B4 Relay wrote:
> -		.multi_read_bit = true,
> +		/* Address auto-increment is CTRL2.IF_ADD_INC, set at reset */
> +		.multi_read_bit = false,

Sashiko has one remark:

Does CTRL2.IF_ADD_INC stay set when the LIS2DS12 is configured for 3-wire
SPI?

With spi-3wire enabled, st_sensors_spi_configure() calls
st_sensors_configure_spi_3_wire(), which writes { 0x21, BIT(0) } directly
to CTRL2 via spi_write() without preserving other bits.  Nothing writes
CTRL2 again afterward, so CTRL2.IF_ADD_INC (bit 2) is cleared.

Because st_sensors_read_axis_data() and st_sensors_get_buffer_element()
use 2-byte regmap_bulk_read() transfers for 16-bit channels, clearing
IF_ADD_INC causes multi-byte reads to stop auto-incrementing and silently
corrupts all accelerometer readings in 3-wire SPI mode.  Preserving
IF_ADD_INC in sim.value (or re-enabling it after 3-wire setup) would avoid
this.

-- 
Kind regards,
Joshua Crofts

