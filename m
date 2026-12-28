Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452866;
	b=ElGLleC9t50m7uqn+zCXqNdX/PLfmCPfVftrxW5qH83anmX/F5beU0Htcv72CuISBSgv
	 ills45ZtozRZ5UJiAr3MSOOrXgNTe1yYDfR2i6UAZBbaMn8uwMmR2f4kYyYYYIAlPJvsl
	 7AZlUYL3XFqumkea1zcsJ1eCbGuI6NtNT2z0ld+H9qGEwq14CnsaxOTXNhhp5VsFgRnm4
	 9rfO+yTtymGZRcUjAxkhqyAWPt1vYsTpQvNJsK/euMC0zNwGu8DkAH71rLs24KPaXBCTy
	 uN3tEfCxJ1lKDvnmRtRmz/2PHd1uCoOgrQJjzULQCBhRGanmGhgKTQvPa7Ao2aU+Suw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452866;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BLSc937ikem/Djw2eOot83Ci66uiM1itPK56zYAWx5c=;
	b=UNZ8Z1laMtXrm8ouWi8M+BCsckD99KnqNfXRFjIiNKyouHEkYMdVFZbKoAh7FWCEMwZG
	 fvKx87co8I52qOV5aNKbGRBycf/NBgih4Qv+8Lm+9aUC/HnPSxamNzG1Yda39ZiVbf7av
	 pHVOy7f+2tvBpPzteTbrNXp3Q3e8ZhayoVunCw17VNJJEv7xwyadyU+B4jQlaRwN8aSNc
	 ecccTbIzg3udu6eehg0OaMww6NYJwOoxFPx1XT4C6e3/1+AghYgDQh/Lkfd2zeRwVt+fL
	 TLdI0UL7FxQbppZIOSdjOxYaXko7wmVD01iiSQDsPY7ICfpG0YlyteUS9YWKoJD1ObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8AyccVa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856B8606A689;
	Mon, 28 Dec 2026 10:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8AyccVa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F051F000DA;
	Mon, 28 Dec 2026 10:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798452866;
	bh=BLSc937ikem/Djw2eOot83Ci66uiM1itPK56zYAWx5c=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=k8AyccVasjzSmtuDBxmciEUKKk7k67sSKMvYFNjLMO16aNR9HiUFQGcDN4ju714G1
	 VqUu2ZaUs4chCIycacMbZ6ckOIFlz9QlD4D4B7WkPDCvXK5K3tMoqdn5E3BXL7Vuiu
	 fwJMrmqjCn3Jx0pr3DFbPTD0G4vH/tOK+Ya0Y1RpJphQSdEtadBbeZGq0OXQ9XHknj
	 WpiO8STSXsBK1X/qYAFbQFW9Dz9aDMcIX6ho6fXa9ynCOAQlXNRQP2P+1Fh2d1rEKu
	 ME0v+Z1jU5vXcTfduM+6Q9nfr8cdEApsKVRl4Eg623UWL4HSSdqKDvpQJe0QpRghVe
	 2nKg67giSpaLw==
Date: Mon, 28 Dec 2026 10:14:18 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wei-Chia Hsieh <jia930222@gmail.com>
Cc: Michael.Hennerich@analog.com, nuno.sa@analog.com, dlechner@baylibre.com,
 andy@kernel.org, linux@analog.com, linux-iio@vger.kernel.org,
 l.rubusch@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH] iio: accel: adxl345: Fix volatile register list for
 axis data
Message-ID: <20261228101418.508bd3d9@jic23-hlaptop>
In-Reply-To: <20261228064326.88032-1-jia930222@gmail.com>
References: <20261228064326.88032-1-jia930222@gmail.com>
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

On Mon, 28 Dec 2026 14:43:26 +0800
Wei-Chia Hsieh <jia930222@gmail.com> wrote:

> ADXL345_REG_DATA_AXIS() advances two registers per index, so listing
> indexes 0 to 5 as volatile misses the high byte of each axis (0x33, 0x35
> and 0x37). regmap then keeps returning the first value it read for those
> bytes, so readings are off by multiples of 256 counts (about 1 g) once a
> high byte changes.
> 
> List registers 0x32 to 0x37 instead. This also drops FIFO_CTL (0x38),
> which was listed by mistake.

In the sense that one of the wrong axis numbers landed on it?
Make that clearer as I went looking for where FIFO_CTL was removed from
the switch.

> 
> Tested with an ADXL345 over SPI on a Raspberry Pi 3 Model B+.
> 
> Changelog drafted with Claude Opus 5.6.

If you mention it at all that belongs below the ---

> 
> Fixes: f184a095c855 ("iio: accel: adxl345: use regmap cache for INT mapping")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wei-Chia Hsieh <jia930222@gmail.com>

This is pretty nasty for no one to have ever noticed given it should give very
wrong data.  Curious...  Lothar, are you still in a position to test this?
Michael, you are still in maintainers for this one, can you take a look or
get some else at ADI to do so.

A suggestion below that I think can be rolled into this fix given you are
touching all the relevant lines.

> ---
>  drivers/iio/accel/adxl345_core.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
> index 6c9080d88c..89dff80274 100644
> --- a/drivers/iio/accel/adxl345_core.c
> +++ b/drivers/iio/accel/adxl345_core.c
> @@ -319,12 +319,13 @@ static const unsigned long adxl345_scan_masks[] = {
>  bool adxl345_is_volatile_reg(struct device *dev, unsigned int reg)
>  {
>  	switch (reg) {
> +	/* DATA_AXIS() indexes axes. Each axis spans two registers, 0x32 to 0x37. */
>  	case ADXL345_REG_DATA_AXIS(0):
> +	case ADXL345_REG_DATA_AXIS(0) + 1:
>  	case ADXL345_REG_DATA_AXIS(1):
> +	case ADXL345_REG_DATA_AXIS(1) + 1:
>  	case ADXL345_REG_DATA_AXIS(2):
> -	case ADXL345_REG_DATA_AXIS(3):
> -	case ADXL345_REG_DATA_AXIS(4):
> -	case ADXL345_REG_DATA_AXIS(5):
> +	case ADXL345_REG_DATA_AXIS(2) + 1:

Whilst here can we just use a range?
	case ADXL345_REG_DATA_AXIS(0) ... ADXIS345_REG_DATA_AXIS(2) + 1:

>  	case ADXL345_REG_ACT_TAP_STATUS:
>  	case ADXL345_REG_FIFO_STATUS:
>  	case ADXL345_REG_INT_SOURCE:
> 
> base-commit: 440601bacbd62b066707d2ed517be311be9874d0

