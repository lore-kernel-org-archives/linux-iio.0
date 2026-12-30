Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657899;
	b=ysu2NvYrHhMySwZuo8vY3OqYPJ0AwsyM9IUlyp7FaPmHWM2FVLn0y21wp+wE4vUwBnFg
	 aLsm6i+NeqzV7zTCdJ59mE8J6k5E5wbZVU17V9FkWNZX8ukCsHztLedfTD33z05zBfkdz
	 JaksCTuGpj9IXdWLPEbxtrGxPnumZviVopbj2vmd7QyOysbhnJ+/4RlscPt8c0JbHJC6X
	 OYN8+pAAZy5Wr/2xoL87lAtp1AIeJFeBj798NrXSBHNBuVzsSkkX1qYw7SnGqULJQIAz4
	 Zslj/4NQYhOhVDrhpq1EySSwqlIgmSAjS2oh5kYMvzGkkeqesLUUobArIt5BnhPsndg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D3WnD+yl/eDP/LLShpdRpcIZB2vnhHmjdb4v8VOhpoo=;
	b=ZNmvczSI8gUXpCc5QDjuCXu6S6b7fY+INKIQbGa34Dj14PFDK6qUcsyoxvEYbmR7WxWA
	 Kdxp180rAsqjlZQTE4vwOL1Oa2ZO27QxEsRfdJrOsJZD1Bunz24eVPNVz1cyQ5hmgxM+g
	 bROVQI0xh6i68nO2IxXB0htuC0RaF1t8MkWXyyK8I0O+xGhz1FVmudpaclBiSYH8Yctdy
	 HYsM5YFjQHwYrDOD6AlfZ3DNRWnFrS3A5RkP7MOoLHOANwxDXwO174DxQz6t20eceAo6d
	 AjTlSKxSs9kOEgFMfsgakFWgv4HnUX3A7/idwe7euKAJ+gH1WNCyFgYVoWC11sYeEEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrxvsgy7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CB1606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yrxvsgy7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266081F000DB;
	Wed, 30 Dec 2026 19:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657899;
	bh=D3WnD+yl/eDP/LLShpdRpcIZB2vnhHmjdb4v8VOhpoo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Yrxvsgy7wPH0o91mWvqGYWCPLJxNYjfWLUr8HagGvhyAw31ErXNm7zs9WyTvtXBz1
	 43IJVBKGRXcdAJpEwWtdmhmhiKBo7TqxNSN+Ti5ylHPZ8BAwu4dqC87KyR5zS1EQI1
	 kRQiUyAgGH0aNe4ouMsxrXMlg7iTToZDaswfYmFxALHdRbqy8oh1y2FsGG9lXkZMrC
	 EWXGswO5+RXT2BN2vjIwZa7n2B9TapU4huEUcOptwNoyeXwYK425L5YYGl3KOpAJyp
	 H7zGsciYFT4vCj4w+aFXFRfhEG7JbKGhqF6t3AOt1fzZ/FoB8JcM1Zr4LU//YBo/43
	 EWWsjkOmMs4jQ==
Date: Wed, 30 Dec 2026 19:11:30 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: "David Lechner" <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>, "Kevin Tsai"
 <ktsai@capellamicro.com>, <linux-iio@vger.kernel.org>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 1/3] iio: dac: ds4424: use devm_regulator_get_enable()
Message-ID: <20261230191130.2cad4f4b@jic23-hlaptop>
In-Reply-To: <DNVM5AT1A242.NR36QTJNC6QR@bootlin.com>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
	<20261218-iio-devm-regulator-get-enable-v1-1-b00a80ef4864@bootlin.com>
	<20261220163009.63e51669@jic23-hlaptop>
	<DNVM5AT1A242.NR36QTJNC6QR@bootlin.com>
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

On Sun, 27 Dec 2026 16:17:12 +0100
"Paul Louvel" <paul.louvel@bootlin.com> wrote:

> Hi,
> 
> On Sun Dec 20, 2026 at 5:30 PM CET, Jonathan Cameron wrote:
> > On Fri, 18 Dec 2026 10:17:45 +0100
> > Paul Louvel <paul.louvel@bootlin.com> wrote:
> >  
> >> The VCC regulator is only enabled for the device lifetime and the handle
> >> is not used after probe. Replace the manual get, enable and disable calls
> >> with devm_regulator_get_enable() and drop the error cleanup label.
> >> 
> >> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>  
> >
> >  
> >>  static void ds4424_remove(struct i2c_client *client)
> >>  {
> >>  	struct iio_dev *indio_dev = i2c_get_clientdata(client);
> >> -	struct ds4424_data *data = iio_priv(indio_dev);
> >>  
> >>  	iio_device_unregister(indio_dev);
> >> -	regulator_disable(data->vcc_reg);  
> > If you fancy adding the devm_iio_device_register()  / drop of remove
> > entirely for your next version that would be great. No problem if you
> > want to leave that for someone else!
> >
> > Thanks,
> >
> > Jonathan
> >  
> >>  }
> >>  
> >>  static const struct i2c_device_id ds4424_id[] = {
> >>   
> 
> Would it be better with a separate patch ? Or I could just rename the series to
> update the drivers to devm_* equivalents instead of focusing on
> devm_regulator_get_enable() only.
> 
Could be a separate patch, but here it is all devm stuff so would be fine
in a single patch with appropriate commit message.  I don't really mind
if you rename the series or not. There are advantages and disadvantages
to doing so.

Thanks,

Jonathan

> Thanks,

