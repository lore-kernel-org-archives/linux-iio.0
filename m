Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772253;
	b=PEBV4pZnOiNSOuTnIgfjowdNfldhzwsG+1FVBjnTIz81xkUVoZDUPknQZ1hFI6JoM4C/
	 /SokJlksBtUEMzscemgioBtpaeUTAfWIkU2Dxnv3tXTGsubdQ+tWiFn9C31cNyTgY4ccD
	 gltlGhoLqatEATLAtyyJ1gvZoaEWhMIVqxIYR7s+Ro2+hRRlOQdldyCbbQ3JZE/LAbXS3
	 I8DLyg5H420toiMlx2uSiWBh22OfkOzO0My83LIAFtyvwk5+E3VVK4CfOOgKRiErqZpqk
	 2S4CIJOA7hfQ+BWKOuQF07hQIr3CnSNBBXykpuf6/DhO7ndJPCy979U0gxN6gb7gCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772253;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YVVUel6v7DaN4B92Agap2BvDAo6R3EvI3SdQJu27ivA=;
	b=PPcu09yLIIjOLWysZ/mRCQtWTyQBeQlvAmAkFPNrFaf7Ch8UI7jO6b8E3sxuN+/6rpmS
	 3K45IBcx09MWqVk9HzbO0dAYCGZu64ka/r95M73x5BwJ6sh62+bQl0yzCvCtpeSyEGNie
	 lq8AAAmilQS5pU27e0XxBmZv9eZiMwGLHKA/2VJfjVOIJK6HvWgKgfyhSxZ22jt9qQqn+
	 o65jPS/5D3agDAPG4TAL0e2gc72rGcFUah3BulirNcPtxJxt828MtJY1EOWPfchZXtnQO
	 /cujVx8Cic2laXSIluv2r7kQmfeXJL5xp2aC+7aNv3S9mPT6tvFytlZkAFarIZVqsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFNlJ5p0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1779B606A31A;
	Sun, 20 Dec 2026 13:10:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFNlJ5p0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E2C1F000D9;
	Sun, 20 Dec 2026 13:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772252;
	bh=YVVUel6v7DaN4B92Agap2BvDAo6R3EvI3SdQJu27ivA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eFNlJ5p0aiIqmEdYa63QzVxMzYNty4AqSjFYTmGt/DwJAEnIKLV4SOoY5kCQM/zB1
	 8Mzsy0D/Klw2s248X4/k6nJckGgtMxHnxsvMwtC/jbraZolWYtqa2dbU2XfiIJC7DV
	 RsZjh0pq0QP0QLF80KKGTMoIaetBu/2ooHSxLvU/zrpAA4SRIvLx474gyj++zmdE7l
	 V7ofK3OfI+3R+l1nTvJhffslYJ77eYq+gM+jySJy73zHI0Xl1lqRUaGUDB8dvXh28I
	 96wyYX5uNWgNjfSg/UkC53JZJTBz09jLCpLl+0Y79AtyxuEB3cOQzwjsvX7fJpJgKO
	 YJnbbycgNnXQQ==
Date: Sun, 20 Dec 2026 13:10:42 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Cc: 3514767322@qq.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor.dooley@microchip.com>,
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>,
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v4 0/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261220131042.5773d4e4@jic23-hlaptop>
In-Reply-To: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
References: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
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

On Sun, 20 Dec 2026 16:30:44 +0800
Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org> wrote:

> The NXP PCF8591 is an 8-bit A/D and D/A converter with four analog inputs
> (single-ended or differential), one analog output, VDD and VREF supplies,
> and an optional external clock input. It is currently supported by the
> hwmon driver; since it is primarily an A/D converter with a single D/A
> output, this series adds an IIO driver and devicetree binding and marks
> the hwmon driver as deprecated.
> 
https://sashiko.dev/#/patchset/20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9%40qq.com

Calls out a possible issue.  Without diving deep in the datasheet I have
no idea if it is a real problem or not.  Maybe there is a requirement for
clocks to be there when power up occurs that would override that?

Anyhow, take a look.  Seems like fix is a simple reorder if it is a valid
issue.

Once I get a few mins to write the patch I plan to turn on sashiko
emails for linux-iio.  The false positive rate is now pretty low so I'm
less concerned about it leading new contributors down blind alleys.

Thanks,

Jonathan

> The chip is still used on embedded boards for simple analog sensors
> (thermistors, light sensors, potentiometers); its DAC output is useful
> for setpoints and control signals.
> 
> Patch 1 adds the binding, patch 2 the driver, and patch 3 deprecates the
> hwmon driver and makes it depend on PCF8591_ADC = n.
> 
> I tested the driver on an Orange Pi Zero 2 (Allwinner H616) with a
> PCF8591 on i2c3, including sysfs reads, DAC writes and a basic loopback
> check. Thanks to Aurelien Jarno for confirming the direction.
> 
> Changes in v4:
> - The hwmon driver depends on PCF8591_ADC = n, so SENSORS_PCF8591 is also
>   excluded when the IIO driver is built as a module.
> - The binding documents the one-cell channel mapping used by the driver:
>   channels 0-3 single-ended, 4-7 differential, 8 output.
> - The optional external clock input is enabled by the driver.
> - The driver requires vdd-supply and falls back to raw values when
>   vref-supply is not available (e.g. for manually instantiated devices);
>   the binding requires both supplies for devicetree.
> - Link to v3: https://patch.msgid.link/20261212-iio-pcf8591-v1-v3-0-ea1c1e66044b@qq.com
> 
> Changes in v3:
> - The binding uses the #io-channel-cells property name and documents the
>   channel mapping through it.
> - Guenter's Acked-by is on the hwmon deprecation patch.
> - The header keeps only the copyright reference to the original driver.
> - Link to v2: https://patch.msgid.link/20261211-iio-pcf8591-v1-v2-0-803462724b7a@qq.com
> 
> Changes in v2:
> - The binding describes the supplies, the optional clock and the channel
>   cells.
> - The hwmon deprecation patch was added with the Kconfig dependency.
> - The driver drops unneeded includes, adds a guard() scope, returns
>   -ERANGE for out-of-range DAC values, and keeps only the copyright
>   reference to the original driver.
> - Link to v1: https://patch.msgid.link/20261211-iio-pcf8591-v1-v1-0-916dc73e6190@qq.com
> 
> ---
> Miao Tianzhong (3):
>       dt-bindings: iio: adc: add NXP PCF8591
>       iio: adc: add NXP PCF8591 driver
>       hwmon: (pcf8591) deprecate the driver
> 
>  .../devicetree/bindings/iio/adc/nxp,pcf8591.yaml   |  63 ++++
>  Documentation/hwmon/pcf8591.rst                    |   6 +
>  drivers/hwmon/Kconfig                              |   8 +-
>  drivers/iio/adc/Kconfig                            |  10 +
>  drivers/iio/adc/Makefile                           |   1 +
>  drivers/iio/adc/pcf8591-adc.c                      | 367 +++++++++++++++++++++
>  6 files changed, 453 insertions(+), 2 deletions(-)
> ---
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> change-id: 20261211-iio-pcf8591-v1-1b2894c72a5e
> 
> Best regards,
> --  
> Miao Tianzhong <3514767322@qq.com>
> 
> 

