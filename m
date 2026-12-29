Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551476;
	b=bqbwkc1D3fqjtnZQMeulZw5783blwT7fdDCXRe19kVPKqyBixuepsQnkqYpQNe4skdK8
	 Tko6Zymovf50yfyvcgmSf1bRaJLxUx/Blnd3vYUfp4IktLcOioNnDcEWMMooDWCOs3UlN
	 K715eRBHuyDfEP3yO1yExZHBdm7GFgCMAN50zZ1FXxBq7i/IPjst5wKhJIzvaAzgCokwd
	 a1FXEhslQ/hqChlltPjWH8lHwlkcI1sMSQjLMFf/xo+3MZfeLcHJvl9Xd0JWB7XsVuTel
	 iDMU0SHB+44fxFv6PXJ9hDO7axjvDizOHkzUovaf7lTvvbUREfbWN9R3OnaSgQWvsHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551476;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=83gCGnBSGGY2lYKUWPFe9D30GpnfDIXe3ISzlF7lZxY=;
	b=ngdafI5fquS52D5HGCv+YXTehQlWh4DMs/53UsMJCBT7X/tmv+q0Gjf5RYwV79PvciS0
	 cykPGvOfzJmlm9KDdpOHayiZPbp9FLZtkx84/0U+jctwCgW/LI9OtiO3lcGsGu6C+kBR4
	 O0W6YVj4mP1bfn6vdLyp4/NGOIiM3fGu5cKzDgKXGKgzad70Ae5T2GZemaDMSFZMTBoDe
	 DgVi2Ad0/7F7uegn6eFV6HHgUqc9rTMLw+EJB7ka27DDSmRmCfp6GRAeKare8Om1gTD7T
	 9yE0q2ky6aDuV25AQGFopyf6NNB1LbnkPV64ZhxoKk70mo1ONDvE4VGS5HtU17V9igg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFad4XB7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82309606A696;
	Tue, 29 Dec 2026 13:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFad4XB7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235961F000D9;
	Tue, 29 Dec 2026 13:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798551476;
	bh=83gCGnBSGGY2lYKUWPFe9D30GpnfDIXe3ISzlF7lZxY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SFad4XB7fdGMwRkByUa24LINENkRc+m6gvqwA6s09vPTOQM65dzIt1qCYZt+vEuyD
	 /z/a24mOPm8hMcCt6B2iUbT5OF2Rh4CtatKw4l5XDY/PxFYWwxaEfVP1fFI3N055ev
	 717k+nueaRni50E9VifGkUqk8HklgqPHx+8mIMo28TmZVQvJDHegUFvTIoLC3HOlmU
	 NnVdeKhcWrUze+Ozcz//ZyXElDw8/WvfyQG3edIiGi/huTACNPu0xYc2M1qFItXyWJ
	 itFEIM9NixqObJ4AsDeZNWBzxuyq1q8LLKCQqGsGi7wjhpwrQUxOP5A3Sl1w/sH9Ll
	 oYzUQLHTdIF+Q==
Date: Tue, 29 Dec 2026 13:37:46 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Fabio Forni via B4 Relay <devnull+development.redaril.me@kernel.org>
Cc: development@redaril.me, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich
 <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, Peter Rosin
 <peda@lysator.liu.se>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
 linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 1/2] drivers: core: platform: Add
 platform_get_match_data() helper
Message-ID: <20261229133746.1288edbb@jic23-hlaptop>
In-Reply-To: <20261221-iio_rescale_platform_ids-v3-1-e4e6dc9f15b3@redaril.me>
References: <20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me>
	<20261221-iio_rescale_platform_ids-v3-1-e4e6dc9f15b3@redaril.me>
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

On Mon, 21 Dec 2026 22:30:53 +0100
Fabio Forni via B4 Relay <devnull+development.redaril.me@kernel.org> wrote:

> From: Fabio Forni <development@redaril.me>
> 
> device_get_match_data() retrieves driver data through the device's
> fwnode. However, software nodes don't implement
> fwnode->device_get_match_data(), so for a platform device that is
> dynamically instantiated, device_get_match_data() is of no use.
> platform_get_device_id() can be used instead, but this doesn't make the
> driver code abstract enough.
> 
> Add the platform_get_match_data() helper, so that driver data can be
> retrieved from platform_device's fwnode *or* device_id as a fallback.
> Similar helpers exist for other subsystems, like
> spi_get_device_match_data() and i2c_get_match_data().
> 
> Signed-off-by: Fabio Forni <development@redaril.me>
https://sashiko.dev/#/patchset/20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3%40redaril.me

Sashiko is at least consistent as this came up for the almost identical patch
on the list as part of a large qcom pmic refactor (yours will probably land first as
that series is huge and rfc only at the moment!).

Note that as I said in that thread, this looks to me to be a case that won't
occur in practice, but please take a look yourself to confirm my reasoning.

https://lore.kernel.org/all/CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com/
> ---
>  drivers/base/platform.c         | 28 ++++++++++++++++++++++++++++
>  include/linux/platform_device.h |  2 ++
>  2 files changed, 30 insertions(+)
> 
> diff --git a/drivers/base/platform.c b/drivers/base/platform.c
> index 3593d45f4a7a..a896ffcff8d0 100644
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -1090,6 +1090,34 @@ int __init_or_module __platform_driver_probe(struct platform_driver *drv,
>  }
>  EXPORT_SYMBOL_GPL(__platform_driver_probe);
>  
> +/**
> + * platform_get_match_data - get match data from fwnode or device ID
> + * @pdev: platform device to get data of
> + *
> + * Get match data from fwnode if available, otherwise get match data
> + * from pdev's platform_device_id->driver_data. driver_data is
> + * cast into a void* pointer.
> + *
> + * Return: match data, or NULL if no match data is available.
> + */
> +const void *platform_get_match_data(const struct platform_device *pdev)
> +{
> +	const struct device *dev = &pdev->dev;
> +	const struct platform_device_id *id;
> +	const void *match;
> +
> +	match = device_get_match_data(dev);
> +	if (match)
> +		return match;
> +
> +	id = platform_get_device_id(pdev);
> +	if (!id)
> +		return NULL;
> +
> +	return (const void *)id->driver_data;
> +}
> +EXPORT_SYMBOL_GPL(platform_get_match_data);
> +
>  /**
>   * __platform_create_bundle - register driver and create corresponding device
>   * @driver: platform driver structure
> diff --git a/include/linux/platform_device.h b/include/linux/platform_device.h
> index 3bd0f1f0d870..426148768b38 100644
> --- a/include/linux/platform_device.h
> +++ b/include/linux/platform_device.h
> @@ -326,6 +326,8 @@ static inline void platform_set_drvdata(struct platform_device *pdev,
>  	dev_set_drvdata(&pdev->dev, data);
>  }
>  
> +const void *platform_get_match_data(const struct platform_device *pdev);
> +
>  /* module_platform_driver() - Helper macro for drivers that don't do
>   * anything special in module init/exit.  This eliminates a lot of
>   * boilerplate.  Each module may only use this macro once, and
> 

