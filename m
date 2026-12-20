Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784001;
	b=h7ZSAsTf1rsx2MkUAWtOlMrmwtaiF2gijY9MryWrI3a3toGkZTiJtUIDp+cP/k/dbBPE
	 /XMNAKJwh7n72R9J2hmOTlrCSdjoJqfBUX1cM+bCOika59PSqt3dWb0j07KqDH9Of0axf
	 DMQ4EgiNphILuxl2AVitJKL3n0B14CHt6IpHnLBtCHwo8+67mO4th+4bwfMYmFvWIN6Wl
	 +3EQHtmruPuHgKQ8SY5NYQGvkG+WSFxCNFgWI9QkKpXjQY6QfZl8TsYV/JwpsPyqya7xt
	 k9Et7g3YO3viNXavGQrVV6VxZLhYwJJyn/3F17IxYyDqIdIlZFvJ4Qm0kCcbhNMj56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784001;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TAg7F2GpXcbdG5JfJ8Sy4K2yd2pN/CxZ6f3+2/tFPo4=;
	b=kKCfdKmRpQNrIZZa3uTKzxZcvEWO/wKbKVyPYjfhcEN7wq/O6Vs3dKArZrhjkajrQ8Vx
	 N6ZaoSyy7UykuYHv4UbCBBsZJEjWAzNmHHj/f52GFBoRmGYZaNCeLf0tLbjoPgyVZJoa0
	 MX1XkKEWah9brZr6OG6483ZX7gHAnBfNcXgkZAKdGLQuOTtivWRsCk2tX6WqLvv+SV3YL
	 dPaXRxm2x0vMbFOvxQvArzjc2nwYODJr/VcCkikQi8+Cyb/7KSgpmtG8uz3YagpnBtKyn
	 /YTPmqjaAaonWAkIuGgrfZK+fNDKMfYo8RCIysnvbSJmeoYANM3MRT1FAgUGjyBL8hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOrO+d6+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1416606A31A;
	Sun, 20 Dec 2026 16:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOrO+d6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8F21F000D9;
	Sun, 20 Dec 2026 16:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784001;
	bh=TAg7F2GpXcbdG5JfJ8Sy4K2yd2pN/CxZ6f3+2/tFPo4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aOrO+d6+AITUB3L8uNPA9kqS7LgwDUokBk4YBwRq+RVWyKXQ2MUt/Z2nafbXmaA4K
	 4kfCxzT+25xwpbxpP9XxYglBKNV6YnousXlLCBh3e+jcbb1QRDTp4EzLJxZRHR5/iu
	 P8zg0UXOw06lAaQhUy4M+7MVBJBYi0J28gJzelwQDn3UeNSYDjlNFmyX8Y3Rx6Bs8W
	 2faTZk/waw3Ogbq/gS212kB+GkPQw403R6u7mzgrzNV9K3aCZES8hNfKG61LviBOSI
	 EwzjwvUQ+zb8yfupEw9qbi3DWmt/slcB4vmdKrdwLzaG9cJdgAioCpE6utBSLwaGEg
	 8kPFTttmtLNaA==
Date: Sun, 20 Dec 2026 16:26:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Paul Louvel <paul.louvel@bootlin.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH] iio: adc: qcom-pm8xxx-xoadc: use
 devm_regulator_get_enable()
Message-ID: <20261220162633.5f59ee52@jic23-hlaptop>
In-Reply-To: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
References: <20261218-iio-qcom-pm8xxx-xoadc-regulator-v1-1-d8f4822662db@bootlin.com>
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

On Fri, 18 Dec 2026 10:02:04 +0100
Paul Louvel <paul.louvel@bootlin.com> wrote:

> The XOADC reference regulator stays enabled for the device lifetime and
> the driver never uses its handle after probe. Use the devm helper to get
> and enable the supply, which also removes the manual disable from the
> probe error path and remove callback.
> 
> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
> ---
>  drivers/iio/adc/qcom-pm8xxx-xoadc.c | 24 ++++++------------------
>  1 file changed, 6 insertions(+), 18 deletions(-)
> 
> diff --git a/drivers/iio/adc/qcom-pm8xxx-xoadc.c b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> index bb86b2f3a8c8..7543c3f6c634 100644
> --- a/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> +++ b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
> @@ -388,7 +388,6 @@ struct pm8xxx_chan_info {
>   * @dev: pointer to device
>   * @map: regmap to access registers
>   * @variant: XOADC variant characteristics
> - * @vref: reference voltage regulator
>   * characteristics of the channels, and sensible default settings
>   * @nchans: number of channels, configured by the device tree
>   * @chans: the channel information per-channel, configured by the device tree
> @@ -402,7 +401,6 @@ struct pm8xxx_xoadc {
>  	struct device *dev;
>  	struct regmap *map;
>  	const struct xoadc_variant *variant;
> -	struct regulator *vref;
>  	unsigned int nchans;
>  	struct pm8xxx_chan_info *chans;
>  	struct iio_chan_spec *iio_chans;
> @@ -914,21 +912,16 @@ static int pm8xxx_xoadc_probe(struct platform_device *pdev)
>  	adc->map = map;
>  
>  	/* Bring up regulator */
> -	adc->vref = devm_regulator_get(dev, "xoadc-ref");
> -	if (IS_ERR(adc->vref))
> -		return dev_err_probe(dev, PTR_ERR(adc->vref),
> -				     "failed to get XOADC VREF regulator\n");
> -	ret = regulator_enable(adc->vref);
> -	if (ret) {
> -		dev_err(dev, "failed to enable XOADC VREF regulator\n");
> -		return ret;
> -	}
> +	ret = devm_regulator_get_enable(dev, "xoadc-ref");
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "failed to enable XOADC VREF regulator\n");
>  
>  	ret = devm_request_threaded_irq(dev, platform_get_irq(pdev, 0),
>  			pm8xxx_eoc_irq, NULL, 0, variant->name, indio_dev);
>  	if (ret) {
>  		dev_err(dev, "unable to request IRQ\n");
If you are going to do more work on this driver. Drop that print
as we don't print 'extra' stuff on top of what the irq request already
spits out if it is going to return an error.

If it weren't for that I'd have asked why this was one wasn't 
		return dev_err_probe().
Given the message wants to go anyway, switching to dev_err_probe()
would just be adding noise.

> -		goto out_disable_vref;
> +		return ret;
>  	}

