Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746880;
	b=mt8xFTl8W85yrGzeXrC1yhLUjoqPiwQXATEny4n32DzRbVeyTPrpJVemtrtfoG3XL/6E
	 ELoR3P8vRbA04EvfOzbjRz3TPb48ervy3tGAus2pB7++TUe1L9BFQ+EQLlgNO4SOtYkqU
	 v12fH4bzc+HME/W+YEI05AeDITqUvXwTAtEIWApJLNzH7q68A9jagZ96ybN3Q3RCIdf0d
	 YlFluRHmTjYp7B1R7Z8drbif+FiH+QalN9AfqM1kf7veNwdmviUWS//LWxeW6ng8HSGRE
	 lAIVjELJ3OOHyYi73oIRAUh7f+tou9P/H/f+RxoCxmEnvgtN7FKvrpP5+Neq/JPS67A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746880;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TPRCQWiDqsPxaCIC2Tl6i0epMtJvD6RG6kFJRazJjas=;
	b=X7k6xJGQl8qrBIjSamgiH66F33mropYtjL/UvCEA5Az1+vecw+w2QV6ESKgX9xKcmcTN
	 PqeJqJ+R/iH7kW063xzipO4yY1h1RdoBi3wxjAkaSFivLn5r13sCXEvTtmpRQ862VD7Mf
	 arM2EFAafmtmog/fB8qc1Nw78Zr/5Jcqb2OoJnlU77RWCpKTn1MR9NI9eW8RYpl0jMsfn
	 C/tcEiCgQPFTi1drYljyMNki/WP7/j2D6hyPzTn2zJ2UzaAjpPh0CUw3vWzZJ3+2ev9BH
	 cfjMn7whRFQ3MjZDcDIWgC18LexQo/rZ1FO0Mw/BrgvpBLKNaI7DS1MWa8CDykaG1+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mnr4gkBa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C17A606A31F;
	Thu, 31 Dec 2026 19:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mnr4gkBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DE901F000D2;
	Thu, 31 Dec 2026 19:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746880;
	bh=TPRCQWiDqsPxaCIC2Tl6i0epMtJvD6RG6kFJRazJjas=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Mnr4gkBa8ppajpILC1Ljl5mzLw45kF06o5mtN+qKuqVIPWEELGfNE1eFSVgFt+l3p
	 XtgXmR3yo6j8iS/KwrHWyFSS0CITD5R0Q72R5Sf+uGCQ6ji0eGh7heNE/mJQTKgCQG
	 iEH7yExgxzGwwqZWXzAHzQeVMg7WmpfB0jFTBR1eZYCE+UBkIZfUCMTr+HJXXldjbS
	 1/ROsxrzaY8CLZnfKJb/OLmzJrlcJK3uUbikS2+o+dHo3rYfHlIfsv0/5cbWCipzC1
	 K5FMkEzxQ3g8uvLxCov8rlJRKfLfnPRZQMiUxT0MM6wBByCirG83zanxaB1CoU5NHL
	 OkIkZc7c74CeA==
Date: Thu, 31 Dec 2026 19:54:24 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>, Stephen Boyd
 <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet
 <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, Sumit
 Semwal <sumit.semwal@linaro.org>, Christian =?UTF-8?B?S8O2bmln?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, Arnaud
 Pouliquen <arnaud.pouliquen@foss.st.com>, "Liam Girdwood"
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, "Jaroslav Kysela"
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 <linux-iio@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
 <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-sound@vger.kernel.org>
Subject: Re: [PATCH v3 10/12] iio: adc: stm32-mdf: add dmic audio filter
 support
Message-ID: <20261231195424.4bfc66c4@jic23-hlaptop>
In-Reply-To: <20261215-upstream_mdf_v2-v3-10-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
	<20261215-upstream_mdf_v2-v3-10-62589170d6fd@foss.st.com>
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

On Tue, 15 Dec 2026 18:38:15 +0100
Olivier Moysan <olivier.moysan@foss.st.com> wrote:

> Extend the MDF filter driver to support digital microphones and provide
> the interface required by an audio consumer.
> 
> Signed-off-by: Olivier Moysan <olivier.moysan@foss.st.com>
> ---
>  drivers/iio/adc/stm32-mdf-adc.c       | 205 ++++++++++++++++++++++++++++++++--
>  include/linux/iio/adc/stm32-mdf-adc.h |  19 ++++
>  2 files changed, 216 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iio/adc/stm32-mdf-adc.c b/drivers/iio/adc/stm32-mdf-adc.c
> index 5add4ae8edf2..dcb4ddfb06b1 100644
> --- a/drivers/iio/adc/stm32-mdf-adc.c
> +++ b/drivers/iio/adc/stm32-mdf-adc.c
> @@ -7,33 +7,45 @@
>  
>  #include <linux/array_size.h>
>  #include <linux/bitfield.h>
> +#include <linux/bits.h>
>  #include <linux/cleanup.h>
>  #include <linux/clk.h>
>  #include <linux/clk-provider.h>
> +#include <linux/completion.h>
>  #include <linux/dmaengine.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/device-id/of.h>
>  #include <linux/device.h>
>  #include <linux/err.h>
>  #include <linux/errno.h>
> +#include <linux/export.h>
> +#include <linux/fwnode.h>
> +#include <linux/iio/adc/stm32-mdf-adc.h>
>  #include <linux/iio/backend.h>
>  #include <linux/iio/buffer.h>
>  #include <linux/iio/iio.h>
>  #include <linux/iio/kfifo_buf.h>
> -#include <linux/iio/sysfs.h>
As below. Seems likely this should never have been here.

>  #include <linux/iio/timer/stm32-lptim-trigger.h>
>  #include <linux/iio/timer/stm32-timer-trigger.h>
>  #include <linux/iio/trigger.h>
>  #include <linux/int_log.h>
>  #include <linux/interrupt.h>
> +#include <linux/ioport.h>
>  #include <linux/jiffies.h>
> +#include <linux/limits.h>
> +#include <linux/list.h>
> +#include <linux/math.h>
> +#include <linux/math64.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
> -#include <linux/of.h>
That seems unlikely to be a result of changes to remove things.
>  #include <linux/of_platform.h>
>  #include <linux/platform_device.h>
> +#include <linux/pm.h>
>  #include <linux/property.h>
>  #include <linux/regmap.h>
> -#include <linux/slab.h>
> +#include <linux/string.h>
> +#include <linux/sysfs.h>
>  #include <linux/types.h>

> +
> +/*
> + * IIO channel extended info used by the audio device IIO channel consumer.
> + * sub_channels_nb: provides the number of audio channels associated to the IIO channel.
> + */
> +static const struct iio_chan_spec_ext_info stm32_mdf_adc_audio_ext_info[] = {
> +	{
> +		.name = "sub_channels_nb",

Custom ABI must be accompanied by docs additions in Documentation/ABI/testing/...

> +		.shared = IIO_SHARED_BY_TYPE,
> +		.read = stm32_mdf_adc_audio_get_channels,
> +	},
> +	{},
> +};


