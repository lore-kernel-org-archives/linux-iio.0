Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430102;
	b=LLrXxEBr4gRrBH6oufwHRctxA3zwRdZNnaVXLdisNpMYTv0jdv5V9wBHzuYuRb2EDiN2
	 FvVZNL7EeVhnLYDoK0l+ENMKYVhkpmVVZ26T4Ly9Iu6Aosu27hgLjF+2KLgm7ZGGhSDX6
	 +Mual0JbrctBL5K1fAlfxt4Q/d3vC5B8irRvLvYBNd6wKt6rQEEsvzotX2wJi9jpwQqfa
	 f4rIZtV7rkJ3JGHCRkcONhOXeE/ynfk2LgDOaG24n/rNniruDkfjZ89OsBtLhSBtx+jmR
	 x1qGJqqiPLB8Kap+6B8vgPwxzqfdcN1bemoVay5IvVQ7bDmRnHUdqLWthsul0YXRdGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430102;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iXeUnY85DAcqMMd4NvyFHGYpasy0YVe2QuEgimOoOhg=;
	b=0S/dClzEkqj4OsNEC4uZ+p3xZVsgPzoO/hvcbIC8LBdjBViyAt+knapXKSJWp1LgTFv6
	 jSEk46Ysr10XLLQ++WHpFY5k2CV4qOtSSoqBk6szagKSYfDaQnveTrRscgN/rdLAbD4zo
	 VIHkSqXhfFLtvrlEJ3PBIS30aKuTmy3NSxL+wGiCZ5Awt06Yzw/jmGd1Geq2Fjh1X+f5e
	 zz/DuiiRNFpmisFidVyJv/TNVW4rU8c2ReQDAQUi17P45jgvd1qVowgO+yT6TUuYI5p/S
	 jaHuKIeWnMyrpo040Fm3+fLLyN8MehpDCNPVIuEdCWM9faQBCvzyBqvlKZQkbGRjqBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFcbL9nq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D711A606A322;
	Sat,  5 Dec 2026 00:21:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFcbL9nq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA5741F0092B;
	Sat,  5 Dec 2026 00:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796430102;
	bh=iXeUnY85DAcqMMd4NvyFHGYpasy0YVe2QuEgimOoOhg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JFcbL9nqcKqfnNaP9DFITCzNMi5DjjcgI6+PeWOIkhY4ApmBgZjcZ/qb2GFqq1mNO
	 kjZcCvB/nD3ueJ6IGQqo65SNBY12Ebp/LEAY8lAwVO5MbPk0sMlGFQ6NaGrwRRhQp+
	 +CnwXfyTg6rDWrscL9xyIXIe8VbxuvPdX5eozl++hDPhPS8SK5BfR/1dufVtgi56qU
	 nodTfivy/gkHhonJ+EIpEZQO+TOFO0aFJf+eujtVO7l+9uOPWakycTZyVOTMIiTOHU
	 9scDsnGoNPZq6agOQapFrmGbTE13aS71QE6JiUJmo5VgHMD4al5mVCua/96elRpVq1
	 BUdsw5GabtqyA==
Date: Sat, 5 Dec 2026 00:21:36 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Cc: robertijtsma@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matti Vaittinen
 <mazziesaccount@gmail.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, Krzysztof
 Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Andy Shevchenko
 <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v4 0/2] iio: light: add support for ams OSRAM TCS3430
Message-ID: <20261205002136.065af4f5@jic23-hlaptop>
In-Reply-To: <20261128-iio-tcs3430-v4-0-14d03e411f8e@gmail.com>
References: <20261128-iio-tcs3430-v4-0-14d03e411f8e@gmail.com>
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

On Sat, 28 Nov 2026 21:40:46 +0100
Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org> wrote:

> Add Devicetree binding documentation and an IIO driver for the ams OSRAM
> TCS3430 ambient light and CIE 1931 XYZ tristimulus color sensor.
> 
> Tested on Microsoft Surface Pro X SQ2 (SC8180X), where the sensor is
> connected on I2C at 0x39 and used for ambient light sensing.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
> Changes in v4:
> - Expose IIO_CHAN_INFO_SCALE via info_mask_shared_by_all across both the
>   illuminance and intensity (X, Y, Z, IR1) channels since hardware gain
>   and integration time scale all channels together (Jonathan Cameron).

This wasn't quite this simple - I probably didn't add enough info so sorry
about that. The key bit is in

Documentation/ABI/testing/sysfs-bus-iio

What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_x_raw
What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_y_raw
What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_z_raw
KernelVersion:	5.10
Contact:	linux-iio@vger.kernel.org
Description:
		Unscaled light intensity according to CIE 1931/DIN 5033 color space.
		Units after application of scale are nano nanowatts per square meter.

IR1 is fine because it is loosely defined and so follows normal 'whatever'
scaling for intensity channels. XYZ and are much better behaved though.

We do have some relative scaling in the datasheet figure 8 for a 2700K source.
With that in mind it seems that there should be some multipliers vs illuminance.
The ratios aren't quite what and LLM suggests we should have for a 2700K with
the Z channel apparently reading a bit low - so we may even need separate
X Y and Z scale values.  Maybe it is near enough though that we can have
same scaling for XYZ.

So I'd expect per channel handling to at least split illuminance from XYZ
That should be a fairly simple multiplier though and so be fairly easy
to support.  We need to sort this out before we end up stuck with an ABI
problem that would cause regressions later.

Other than this, the driver looks to be in a good shape to me.

Thanks,

Jonathan





> - Replace <linux/device.h> with <linux/dev_printk.h> and
>   <linux/device/devres.h>, and add blank lines before final return
>   statements (Jonathan Cameron).
> - Move devm_regulator_get_enable(dev, "vdd") after devm_iio_device_alloc()
>   in tcs3430_probe() so hardware power is not touched on allocation failure
>   (Andy Shevchenko).
> - Pick up Andy Shevchenko's Reviewed-by on patch 2/2.
> - Link to v3: https://patch.msgid.link/20261127-iio-tcs3430-v3-0-e191a40a4ae9@gmail.com
> 
> Changes in v3:
> - Import the IIO_GTS_HELPER module namespace via MODULE_IMPORT_NS("IIO_GTS_HELPER")
>   so modular builds (CONFIG_TCS3430=m) pass modpost.
> - Enable REGCACHE_MAPLE with a volatile register table (0x92..0x9b) and
>   regcache_cache_only()/regcache_mark_dirty()/regcache_sync() across
>   suspend/resume (Andy Shevchenko).
> - Align Kconfig tristate prompt, top driver comment, and MODULE_DESCRIPTION(),
>   and keep driver-separation rationale in the commit message rather than
>   Kconfig help (Andy Shevchenko).
> - Simplify tcs3430_set_scale() to drop the keep_time boolean, rename
>   in_range to gain_in_range in tcs3430_set_itime(), use local regmap
>   variables for readability, add blank lines after guard(mutex)(), and
>   keep dev_dbg()/DEFINE_SIMPLE_DEV_PM_OPS() on single lines (Andy Shevchenko).
> - Link to v2: https://lore.kernel.org/r/20261126-iio-tcs3430-v2-0-6c5329d20919@gmail.com
> 
> Changes in v2:
> - Replace hardwaregain control with standard IIO _scale and configurable
>   integration time using the IIO GTS helper (Jonathan Cameron).
> - Hold data->lock across the entire IIO_CHAN_INFO_SCALE path in
>   tcs3430_read_raw() (Jonathan Cameron).
> - Convert register I/O to regmap_i2c (Joshua Crofts).
> - Wrap guard(mutex) declarations in tcs3430_read_raw() switch cases in
>   enclosing blocks to fix Clang -Wjump-misses-init / cleanup scoping
>   (kernel test robot, Joshua Crofts).
> - Use switch(mask) in tcs3430_read_avail() and tcs3430_write_raw(), and
>   drop unused linux/mod_devicetable.h include (Joshua Crofts).
> - Drop redundant L: mailing-list line from MAINTAINERS (Joshua Crofts).
> - Pick up Krzysztof Kozlowski's Reviewed-by on dt-bindings.
> - Link to v1: https://patch.msgid.link/20261124-iio-tcs3430-v1-0-0f2a38a6a4c1@gmail.com
> 
> ---
> Robert Ijtsma (2):
>       dt-bindings: iio: light: add ams OSRAM TCS3430
>       iio: light: add ams OSRAM TCS3430 XYZ and ambient light sensor driver
> 
>  .../devicetree/bindings/iio/light/ams,tcs3430.yaml |  52 ++
>  MAINTAINERS                                        |   6 +
>  drivers/iio/light/Kconfig                          |  12 +
>  drivers/iio/light/Makefile                         |   1 +
>  drivers/iio/light/tcs3430.c                        | 529 +++++++++++++++++++++
>  5 files changed, 600 insertions(+)
> ---
> base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
> change-id: 20261124-iio-tcs3430-2f53879527ed
> 
> Best regards,
> --  
> Robert Ijtsma <robertijtsma@gmail.com>
> 
> 

