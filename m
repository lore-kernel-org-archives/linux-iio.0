Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641185;
	b=jEiCyvsxtpewAcVdXObUBAGrs+MEw+qApJEaoL8TTf60uU/dxMTyG997TrDKevFtyMda
	 VbaDewo4QDVE6NJkEa8pnQf0wCg4wcqDuCrQBS2mpumKgfzTzk+BEf5ZkVwkrZxr298dK
	 eZXVX0xhEH5L1asBCbcSbJGAARvfolm3JjHSwPspe5zgBXWZcu8JlIPNJn/W8jtnkrGbC
	 QDQ1RO/m4ZMb/Mc6kPf0ivdNiMFdQFOSfLWVaiKjOvc56aQ0ledVV0zw7v/4lnIjiMUKZ
	 jJYdhSAgJQ6pT4pBNkeDgZ8qqSQc8kZGlzzG7alv2/v/s+2bN6I0w8zRjrjWCxIPWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641185;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pJpUbm3EyUGX8oQxhB1y7Ef46ph75YotELuAlGlf/Tc=;
	b=GabZQzzXQxPHvRODai+PcIozzEeQ72+1vC6yxqo0sWEIVgLrsq5kWFQzYetwL/QMJvxa
	 pguqcoY49Z/1WZyA4BZqk6VxV7RmggLAxEUGBKkD+mJ/R1CKY/ThRQOJW4RYhkAmE/epg
	 j44Y4lmstPZnwZkvhNuDTTZcHlUKe7ddRj3E60usaVVAtHvSs1tHx5IIUKp2iAIWjT4tj
	 b+LnxT0ntxK8JhJ77COgl+q7pdOBfJ/SHnpV5caYP6zhUrp0oHfKzj2FCRUKsAo/3HMDn
	 Y39dsJVAQtPGQ9VqeP4VB5k5QhuzvKaHfe8to04UiAWTdUfP2ax2g8fWNOtgHULMOKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcKgkJGe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0AB606A31F;
	Wed, 30 Dec 2026 14:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcKgkJGe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39A861F000DA;
	Wed, 30 Dec 2026 14:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798641184;
	bh=pJpUbm3EyUGX8oQxhB1y7Ef46ph75YotELuAlGlf/Tc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kcKgkJGeFQt/PWw3QXxAFE+eHvLZV8I2rGqHe5zcN8e0SvHoFq846q4w65Yt7OrMo
	 XkDvtgcVynDld8nEQyccKh9492uVWZOpMNzmcP47bulA/r2TlQItNOC80WLVvPC+cv
	 DNmXmlu4A9FFVwttpx8F3lHggINaZhWEh5FNmhc97SFdiP7T58kObeJazG/huNxbEf
	 MfMX2bW+/ioffBpjLHZXmjthXYol7HeQOOfxQf/JsA5dtIH+zc/euKkwRCW62zuqiV
	 DV6DAk7lcSFMXRKzooSdk7j0h5PjRROOYOaHV1e6s0fTM/uQsDUCVrC16j9jKmvlma
	 INlcHGwwJQwYA==
Date: Wed, 30 Dec 2026 14:32:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org>
Cc: karpacho8@gmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
 linux-iio@vger.kernel.org, Danila Tikhonov <danila@mainlining.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH] iio: magnetometer: ak8975: Fix the scale of the AK09918
Message-ID: <20261230143255.29617dd5@jic23-hlaptop>
In-Reply-To: <20261215-ak8975-ak09918-asa-v1-1-5232d95399cc@gmail.com>
References: <20261215-ak8975-ak09918-asa-v1-1-5232d95399cc@gmail.com>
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

On Tue, 15 Dec 2026 01:53:04 +0300
Karp Arabachyan via B4 Relay <devnull+karpacho8.gmail.com@kernel.org> wrote:

> From: Karp Arabachyan <karpacho8@gmail.com>
> 
> The AK09918 is handled like the AK09912, so at probe the driver writes
> the AK09912's fuse ROM access mode (0x1f) to CNTL2 and reads the
> sensitivity adjustment values (ASA) from registers 0x60-0x62. The
> AK09918 datasheet lists neither that mode nor those registers: the
> chip has no fuse ROM, and its sensitivity is fixed at 0.15 uT/LSB. On
> a Samsung Galaxy A13 those registers read 0xff, so the reported scale
> is (255 + 128) / 256 = 1.5 times the true one.
> 
> Mark the AK09918 as having no fuse ROM, skip the fuse ROM access for
> it and use an ASA of 128, which means no adjustment.
> 
> Fixes: 89cf93bfb3be ("iio: magnetometer: ak8975: Add AK09118 support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karp Arabachyan <karpacho8@gmail.com>

Sashiko raises a question about power down mode:

https://sashiko.dev/#/patchset/20261215-ak8975-ak09918-asa-v1-1-5232d95399cc%40gmail.com

Seems like that might want lifting out of the fuse rom reading function.

thanks,

Jonathan


> ---
> Datasheet: https://www.akm.com/content/dam/documents/products/electronic-compass/ak09918c/ak09918c-en-datasheet.pdf
> (register map in 11.2, CNTL2 modes in 11.3.8)
> 
> The AK09916 may be in the same position, but I have neither the chip
> nor its datasheet, so this patch leaves it alone.
> 
> Tested on v7.3 on the phone with an earlier version of this change,
> which skipped the fuse ROM by chip type; this version keeps that
> behaviour in a field of ak_def. Rebased onto next-20261214, where it
> builds without new warnings with W=1 (arm64) and passes checkpatch
> --strict.
> 
> How this patch was made: the fix comes from my port of Linux to this
> phone, whose code Claude (an AI coding assistant by Anthropic) and I
> write together. I decided what to fix and how, and tested the fix on
> the phone. The version posted here is Claude's work: Claude brought it
> to upstream standards, rebased it onto linux-next, checked the facts
> against the AK09918 datasheet and wrote this message. I have read the
> code and I am responsible for it.
> ---
>  drivers/iio/magnetometer/ak8975.c | 31 ++++++++++++++++++++++++++++---
>  1 file changed, 28 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iio/magnetometer/ak8975.c b/drivers/iio/magnetometer/ak8975.c
> index 5e32a61ae..144933eaa 100644
> --- a/drivers/iio/magnetometer/ak8975.c
> +++ b/drivers/iio/magnetometer/ak8975.c
> @@ -23,6 +23,7 @@
>  #include <linux/pm_runtime.h>
>  #include <linux/property.h>
>  #include <linux/regulator/consumer.h>
> +#include <linux/string.h>
>  #include <linux/time.h>
>  #include <linux/types.h>
>  #include <linux/wait.h>
> @@ -245,6 +246,7 @@ struct ak_def {
>  	u8 ctrl_masks[MASK_END];
>  	u8 ctrl_modes[MODE_END];
>  	u8 data_regs[3];
> +	bool no_fuse_rom;
>  };
>  
>  static const struct ak_def ak_def_array[] = {
> @@ -400,6 +402,8 @@ static const struct ak_def ak_def_array[] = {
>  			AK09912_REG_HXL,
>  			AK09912_REG_HYL,
>  			AK09912_REG_HZL},
> +		/* Sensitivity is fixed at 0.15 uT/LSB, there is no ASA */
> +		.no_fuse_rom = true,
>  	}
>  };
>  
> @@ -602,10 +606,9 @@ static int ak8975_setup_irq(struct ak8975_data *data)
>  }
>  
>  /*
> - * Perform some start-of-day setup, including reading the asa calibration
> - * values and caching them.
> + * Read the sensitivity adjustment values from the fuse ROM.
>   */
> -static int ak8975_setup(struct ak8975_data *data)
> +static int ak8975_read_asa(struct ak8975_data *data)
>  {
>  	struct i2c_client *client = data->client;
>  	struct device *dev = &client->dev;
> @@ -631,6 +634,28 @@ static int ak8975_setup(struct ak8975_data *data)
>  	if (ret < 0)
>  		return dev_err_probe(dev, ret, "Error in setting power-down mode\n");
>  
> +	return 0;
> +}
> +
> +/*
> + * Perform some start-of-day setup, including reading the asa calibration
> + * values and caching them.
> + */
> +static int ak8975_setup(struct ak8975_data *data)
> +{
> +	struct i2c_client *client = data->client;
> +	struct device *dev = &client->dev;
> +	int ret;
> +
> +	if (data->def->no_fuse_rom) {
> +		/* ASA = 128 means no adjustment in raw_to_gauss() */
> +		memset(data->asa, 128, sizeof(data->asa));
> +	} else {
> +		ret = ak8975_read_asa(data);
> +		if (ret)
> +			return ret;
> +	}
> +
>  	if (data->eoc_gpiod || client->irq > 0) {
>  		ret = ak8975_setup_irq(data);
>  		if (ret < 0)
> 
> ---
> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
> change-id: 20261215-ak8975-ak09918-asa-e313ab6536e7
> 
> Best regards,
> --  
> Karp Arabachyan <karpacho8@gmail.com>
> 
> 

