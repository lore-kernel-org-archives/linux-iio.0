Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133739;
	b=SHHe5JXO7WeL1w+TGq/MkGG9VAxkQ0WIeF0ZXMOsQF5kQCIKjzgiSkYt2SpFGDERAA+X
	 w+2S1UqBis7mUYYP0qSLtwHTUTpQ+jmFoDF+ILFKHeZcQtrso9IgkdVZmVd5NwvV+WA0F
	 qInuLghv+pdTjU6gWVmUstXjO9G8N0IhhPrduC2ozYdt9qnCwHZ980yeI8d6wCYvOuGzC
	 p4+3lO6Rbhq/4OFY5Um5zOmAYcgZrktczBrUKQhCdntrUoqF7qTbxAtpoeSKtVUBVOVW9
	 sQzrCEgUI88FhaztKLx8vRKjmJOfFSSzSA1Mlzv2kIZ/V8g1zHhNZwL/A7Q2NJqCzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5a156j9FtPTfe0Fb1LCC95aGCbRXLmgclXaW2SC7spM=;
	b=z0CPyjEty3OgSGeCpWjiqCJjNdmi1cL23Ki3M+cZSLqbBmPZVGkf3ISghT2Hp2yLmn9+
	 UUSGCatQVHu3A3cXWLhxmZ7tE1gBSkmvws9UnFNp1YFmMejp+oioHwdqHhzMGS0tJ2dFD
	 TEsBnA1bFLj9QMquM1FlqGY6lXPVdZHtN/fAx7vaPwAZjozWtBfRe3K6WRAnO0ExGurMs
	 EnaBkkjIOK2Gr3ZqQ89Z5xFDjk7xKRB41gqsIDSuw4FLxtAUAnt+xH61qk8nST32gmN5d
	 /+zLCPVZP7vSlNR/bPaYJH+TJTYrydMUWow3HEgqiBQstf/N9iXL33zK8AnN00KbDrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz20VUV7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1461606A338
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fz20VUV7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 068F31F01562;
	Sun, 13 Dec 2026 03:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797133738;
	bh=5a156j9FtPTfe0Fb1LCC95aGCbRXLmgclXaW2SC7spM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fz20VUV7dMReQmCTfr3L6Aod7ZYzJARpda429roXwQi1q3PdNvH24YyffknUSvSyu
	 Vk8W+AHu9/xtZMgs/WJywzkSIZbAqp8KSqmSbgsbXtJQgeLZGWq/QuhlDr1sT12Fd0
	 gngZwuoBzo1BVqZn8EfKXe4IqJCOMPfyIbf/qoZN9ICf3zGzOxzdEktC6TtxaMaPcG
	 MBo+9d43BDUMQZ5yMnESXvLzm0pVdYc45NK++2mxmnLc8lIsxG+R6h2hNT35EJJdPc
	 osqKj72X9WZxb72GuXbIkdXPfderHS//Mv049Z1mChdbKjPSjab+3u9aP9UYm6+v+I
	 wdArqq7VqqKtQ==
Date: Sun, 13 Dec 2026 03:48:56 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
Cc: Joshua Crofts <crofts@kernel.org>, Kurt Borja <kuurtb@gmail.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, Patrick Edwards
 <pedwards@ti.com>
Subject: Re: [PATCH] iio: adc: ti-ads1018: enable vdd supply
Message-ID: <20261213034832.4fc47390@jic23-hlaptop>
In-Reply-To: <694c31c1-acae-4651-bd80-989503e51c8c@baylibre.com>
References: <20261210-ti-ads1018-vdd-supply-v1-1-6c982ca730c6@baylibre.com>
	<dd284474-5239-458c-a2bc-e7e3ec81beb4@kernel.org>
	<69f2518e-a436-4040-a3f9-70c3c5e69f4b@kernel.org>
	<694c31c1-acae-4651-bd80-989503e51c8c@baylibre.com>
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

On Fri, 11 Dec 2026 08:17:33 -0600
David Lechner <dlechner@baylibre.com> wrote:

> On 12/11/26 3:37 AM, Joshua Crofts wrote:
> > On 11-Dec-26 10:33, Joshua Crofts wrote:  
> >> On 10-Dec-26 23:50, David Lechner (TI) wrote:  
> >>> Get and enable the vdd supply in probe, and wait for the power-up reset.
> >>>
> >>> The devicetree binding requires vdd-supply, but the driver never enabled
> >>> it, so the chip only worked if the regulator happened to be on already.
> >>> The datasheet says to wait about 50 us after VDD is stable before
> >>> communicating with the chip.
> >>>
> >>> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
> >>> ---
> >>>  drivers/iio/adc/ti-ads1018.c | 9 +++++++++
> >>>  1 file changed, 9 insertions(+)
> >>>
> >>> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> >>> index 8f2d03eee77b6..14fb8f35d9445 100644
> >>> --- a/drivers/iio/adc/ti-ads1018.c
> >>> +++ b/drivers/iio/adc/ti-ads1018.c
> >>> @@ -8,11 +8,13 @@
> >>>  #include <linux/array_size.h>
> >>>  #include <linux/bitfield.h>
> >>>  #include <linux/bitmap.h>
> >>> +#include <linux/delay.h>
> >>>  #include <linux/dev_printk.h>
> >>>  #include <linux/gpio/consumer.h>
> >>>  #include <linux/interrupt.h>
> >>>  #include <linux/math.h>
> >>>  #include <linux/module.h>
> >>> +#include <linux/regulator/consumer.h>
> >>>  #include <linux/spi/spi.h>
> >>>  #include <linux/types.h>
> >>>  #include <linux/units.h>
> >>> @@ -634,6 +636,13 @@ static int ads1018_spi_probe(struct spi_device *spi)
> >>>  	if (!info)
> >>>  		return -ENODATA;
> >>>  
> >>> +	ret = devm_regulator_get_enable(dev, "vdd");
> >>> +	if (ret)
> >>> +		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
> >>> +
> >>> +	/* Power-up reset time */  
> >>
> >> Small nit, but you could add 10.1 to the comment to reference where this is written
> >> in the datasheet.  
Seems useful so I agree with this.

> > 
> > Also forgot to say that this probably needs a fixes tag.
> >   
> 
> I left off the Fixes tag since for now it is only a problem for theoretical
> boards. I could go either way on this though.
> 
I'd not have a fixes tag for this. It is very common for us to add supply
control long after a driver is introduced and normally don't consider
it a fix, but rather a useful feature.

Jonathan

