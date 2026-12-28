Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482971;
	b=p+9ArhzHC7di5ODkqoPJ/dWRE3Mx90eLE87zk37VJLJEuT4AoXEmCiebRI/LPwF28vGQ
	 f/An59BhYByaQHjFtkt08ze7AGI2t3Kd/xHQuno6Ao1R8AdSromSxJLLO4e2AokP9lS4S
	 I7psC6RV6IPUpK2EWBt4GNaMv2YHXfYPRqWEk19VgyI0DSNSRtI3zTSBf2CCe6NRmiOKY
	 pjDRd8tI6xoijhu1di07gsTzSLLXBlZR4QzF7hKiArEq/duSczyhG//tAixOumRXc9aSE
	 zFuhEId6tONLHQlJ+u/3XQlNWvHvwGElrSFe8bpGuFzd+ibZTikB/Ryftbbt8m/ilYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482971;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gv5LPffEzLMvh4ku6BYdrljP4DffbreoLJx7bLVL3dA=;
	b=wuce2rcnolk+I6Mmqf14cVrvwtd26qHCA7YW85BNFh2rMlOfbFwAfkrBQrkHOKK/CoPl
	 RnAOSMoTBSJU+Zmv6Iu8hctM975xeVsjR+2YsWKIp2WbYdWRdF9kC08Fe3u4aDoIyRENp
	 mR4NBJU/rX71PR8TtpvUEk9bfFwO5KObtOFC3jCY3E/Vh0gA0NKslFsKbbiMKkvednXMK
	 ZrNpVY/mzj+xuiClLFhGrnuyKdDr2OczIxJFps7PUnCUOw12d+N2+HIRyEtfv3qih5lOn
	 ZJxNsGA6mrn4DVfj4kZLOcOFbQfb0WnXVcgJTANH8yb8P5r1hpyZwVATej05yFp2jlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPrUStH6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AD7606A31F;
	Mon, 28 Dec 2026 18:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPrUStH6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580171F000D9;
	Mon, 28 Dec 2026 18:36:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798482970;
	bh=gv5LPffEzLMvh4ku6BYdrljP4DffbreoLJx7bLVL3dA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SPrUStH6lDx5F+m/L6TkgVHhgi/AxEc52UHSE83NHgxUUPVR5NHq6owsnwb3lHTD4
	 XvVeFk8aF4MOw7jr1je+/glDvRP0uFwKXJ+ul2V81B8qesxXSXw6AwSMKVlcqcdye6
	 2Unv1gU7RrwHxuT4sUDJIQn13X8IeYmudUIDO3a7KSulHc8FBv0IejRfN0Gp7qDyrw
	 GN7xg1/7FXEqY0TQ3lOD4DYJMgsz6s0svAJ0uJpMVEdFt6qHVRcTvhsH1VHj06jTX7
	 BDVJQB/XH22ychE+oiirTbRIr1Yp+VAHqPXgpQaua+JNv2v5lzI6dPXd850cpkTkek
	 7uJIx/a6fJv4A==
Date: Mon, 28 Dec 2026 18:36:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Michal Simek
 <michal.simek@amd.com>, Conall O'Griofa <conall.ogriofa@amd.com>,
 <linux-iio@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
 <linux-kernel@vger.kernel.org>, <git@amd.com>, Sai Krishna Potthuri
 <sai.krishna.potthuri@amd.com>
Subject: Re: [PATCH v7 1/4] iio: adc: xilinx-xadc: Add helper functions for
 the device setup
Message-ID: <20261228183600.46875319@jic23-hlaptop>
In-Reply-To: <20261221-togreg-v7-1-543f4ae2a589@amd.com>
References: <20261221-togreg-v7-0-543f4ae2a589@amd.com>
	<20261221-togreg-v7-1-543f4ae2a589@amd.com>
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

On Tue, 22 Dec 2026 11:56:51 +0530
Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com> wrote:

> Refactor the platform driver probe function by extracting device
> setup and configuration logic into reusable helper functions:
> xadc_device_setup(): handles IIO device allocation and basic setup
> xadc_device_configure(): handles device tree parsing and bipolar mask
> configuration
> 
> Move the bipolar channel mask calculation immediately after
> xadc_parse_dt(), as the channel information used to build
> the mask is populated there and remains unchanged before it is consumed.
> 
> This refactoring reduces code duplication and prepares for sharing the
> common setup logic between platform and I2C drivers.
> 
> Co-developed-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
> Signed-off-by: Dileep Kumar Nagavarapu <dileepkumar.nagavarapu@amd.com>

>  static void xadc_cancel_delayed_work(void *data)
>  {
>  	struct delayed_work *work = data;
> @@ -1293,15 +1355,19 @@ static int xadc_probe(struct platform_device *pdev)
>  
>  	ops = device_get_match_data(dev);
>  	if (!ops)
> -		return -EINVAL;
> +		return -ENODEV;
> +
> +	indio_dev = xadc_device_setup(dev, sizeof(*xadc), ops->type);
> +	if (IS_ERR(indio_dev))
> +		return PTR_ERR(indio_dev);
>  
>  	irq = platform_get_irq_optional(pdev, 0);
> -	if (irq < 0 && (irq != -ENXIO || !(ops->flags & XADC_FLAGS_IRQ_OPTIONAL)))
> +	if (irq == -EPROBE_DEFER)
>  		return irq;
I didn't notice, but sashiko did.  This path is needed as it's negative and definitely
not ENXIO so will return anyway in the next condition. 

https://sashiko.dev/#/patchset/20261221-togreg-v7-0-543f4ae2a589%40amd.com

It also points out an issue with owners in the next patch and some other stuff
that needs cleaning up around headers.  I didn't check all of them but definitely
some good feedback in there.


>  
> -	indio_dev = devm_iio_device_alloc(dev, sizeof(*xadc));
> -	if (!indio_dev)
> -		return -ENOMEM;
> +	if (irq < 0)
> +		if (irq != -ENXIO || !(ops->flags & XADC_FLAGS_IRQ_OPTIONAL))
> +			return irq;
>  
>  	xadc = iio_priv(indio_dev);
>  	xadc->ops = ops;
>

