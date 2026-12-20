Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772997;
	b=ba1GYGIp+fiY7d/s7DZFFsGPT+eyNjbqM0J5TU2e9P07fICyfTTzXXs20WI3RxEOYqWX
	 yAv+ejldJQF8DLdSpHxzc8woJsVIuP7mKuFQdSTHLBckWlkbhC9TgRrLFLW++X8K/rDdz
	 UP2B9UTWOHhohCpdNkoYY/36/xI8xy8fxvzAqvfHho9ew408XCE8WEGyPULmqq8wFaG2i
	 uYYR0VsjgJEMQNHntVpUCoV9cyFa8zVAYNpEb7mSn7gKI2+i4zDDkdB02OurNZgH7YQKq
	 ffQGqUYhb1ErgAh3czM0nQQVK1tkRh4tT6kAqQqGIUjX9YsYJ3Drm6bx9lgMGZ8DDFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772997;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oav+qUPU8I0kRoZx2py8jrjssp/Tji5Zj59onBQgUcA=;
	b=WxRiYgIU3qYrW6mkQ/hhVxSVS4zCaabPjCUJ+09CynBNSrxT66IRCkqn0jHnkBU9AfQn
	 aZDUvbSHHAoVrWqKfGRwMWk7GGSbTiKjnRCR513T9ZQvjWwFzXohNOL4OaJhh151AZj2N
	 Jlv6RlgHJiVwJ5KaPekdyqfkQVOXsAD96vuARes5BbgQvCLv6SiiYjbaQFEZM0iurr8UU
	 1oyI3BxQbEKim5960bY6qNEAevmSkCMU/2CtNrsIZEuQcldbhUlBB5CQODbgPdnQBlXo+
	 mkSIqcxRL/F0OC0MtXle2Maff5SE6PcXklR3j3yNnVwFAqWKOjDfGFRJSq222H3ypcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJza1NQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7365A606A31A;
	Sun, 20 Dec 2026 13:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJza1NQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0501C1F000D9;
	Sun, 20 Dec 2026 13:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772997;
	bh=oav+qUPU8I0kRoZx2py8jrjssp/Tji5Zj59onBQgUcA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RJza1NQvd92LrWD1dUdBA1a2kBE8A9zSmaqYPN0vScsZ9rRYd1S+UDlXZiL+p476v
	 QWyAx3Zk5MF62d1yGLaG5HI2mjWUWbiuAPyqaTbaEYtMqvOUd7cjXOwNyXWaosHzCi
	 9uQ+2xRMO/uS5jUsjRYZJjJ+iZKO5kZwPLMbt9rml/7KDz8kC2ncA2V1Fh5WQW9BpO
	 9Jkw4S6BJNBtBruD0C+Z+n8HDHaUbAkt4VZkpjxmc2lfigR4eLOPhIVoRMus4Vqa24
	 fxobhyc6MEqQeT7vaoG05OQ4ZA9ZWH/6UiRKwtYwOOggyYsT793NUztGabZyNfrwpJ
	 YKZVbTiegHeCw==
Date: Sun, 20 Dec 2026 13:23:07 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Cc: 3514767322@qq.com, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor.dooley@microchip.com>,
 Guenter Roeck <linux@roeck-us.net>, Aurelien Jarno <aurelien@aurel32.net>,
 Maxwell Doose <maxwell@maxwelld.cc>, Joshua Crofts <crofts@kernel.org>
Subject: Re: [PATCH v4 2/3] iio: adc: add NXP PCF8591 driver
Message-ID: <20261220132307.1e485a2d@jic23-hlaptop>
In-Reply-To: <20261220-iio-pcf8591-v1-v4-2-5be1c0a301c9@qq.com>
References: <20261220-iio-pcf8591-v1-v4-0-5be1c0a301c9@qq.com>
	<20261220-iio-pcf8591-v1-v4-2-5be1c0a301c9@qq.com>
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

On Sun, 20 Dec 2026 16:30:46 +0800
Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org> wrote:

> From: Miao Tianzhong <3514767322@qq.com>
> 
> The PCF8591 is currently supported by the hwmon driver, although it is
> an A/D converter with a single D/A output. Add an IIO driver for it, so
> that the support can move to the IIO subsystem.
> 
> The driver is based on the old hwmon driver, which is referenced in the
> file header together with its copyright.
> 
> The driver exposes all input configurations as channels: the four
> single-ended inputs and the differential pairs AIN0-AIN1, AIN0-AIN3,
> AIN1-AIN3 and AIN2-AIN3. The analog output is exposed as an output
> voltage channel; its powerdown state is available as an attribute.
> 
> The reference voltage is taken from vref-supply; if it is not available
> (for example when the device is instantiated from sysfs), only raw
> values are exposed. The vdd supply is required, and the optional
> external clock input is enabled when present.
> 
> The module is named pcf8591-adc so that it does not conflict with the
> existing hwmon module, which is marked as deprecated in a following
> patch.
> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>
A trivial comment inline, but nothing to justify a new version.
I'll let this sit on list for a while so you can answer that sashiko
feedback on ordering. That will also give time for other reviewers to
respond (if they are still about, given holiday seasons for some of
the world!)

Thanks,

Jonathan

> diff --git a/drivers/iio/adc/Makefile b/drivers/iio/adc/Makefile
> index 9e82c21dbd37..99fa4521ffb4 100644
> --- a/drivers/iio/adc/Makefile
> +++ b/drivers/iio/adc/Makefile
> @@ -120,6 +120,7 @@ obj-$(CONFIG_NXP_SAR_ADC) += nxp-sar-adc.o
>  obj-$(CONFIG_PAC1921) += pac1921.o
>  obj-$(CONFIG_PAC1934) += pac1934.o
>  obj-$(CONFIG_PALMAS_GPADC) += palmas_gpadc.o
> +obj-$(CONFIG_PCF8591_ADC) += pcf8591-adc.o
>  obj-$(CONFIG_QCOM_PM8XXX_XOADC) += qcom-pm8xxx-xoadc.o
>  obj-$(CONFIG_QCOM_SPMI_ADC5) += qcom-spmi-adc5.o
>  obj-$(CONFIG_QCOM_SPMI_ADC5_GEN3) += qcom-spmi-adc5-gen3.o
> diff --git a/drivers/iio/adc/pcf8591-adc.c b/drivers/iio/adc/pcf8591-adc.c
> new file mode 100644
> index 000000000000..6067c3f01b25
> --- /dev/null
> +++ b/drivers/iio/adc/pcf8591-adc.c

> +#include <linux/iio/iio.h>
> +
> +#define PCF8591_ADC_RESOLUTION		8
> +
> +/*
> + * The PCF8591 control byte:
> + *      7    6    5    4    3    2    1    0
> + *   |  0 |AOEF|   AIP   |  0 |AINC|  AICH   |

I don't mind the ASCII art, but it only brings value for the
one bit that you don't have a define for. I'd be tempted to just
add that define and drop the docs.
 

Anyhow, definitely not something that is worth a v5!

> + */
> +#define PCF8591_CONTROL_AOEF		BIT(6)
> +#define PCF8591_CONTROL_AIP_MASK	GENMASK(5, 4)
> +#define PCF8591_CONTROL_AICH_MASK	GENMASK(1, 0)
> +#define PCF8591_CONTROL_MUX_MASK	(PCF8591_CONTROL_AIP_MASK | \
> +					 PCF8591_CONTROL_AICH_MASK)



