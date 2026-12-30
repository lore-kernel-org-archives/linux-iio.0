Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657692;
	b=Fy73XYghuFM5zpY8YVmKKhDdr2gtI/7qetf0YIb9jioCE4HlktDXJ/bRAdQ3ufdrMw0B
	 HxUq7IEH4UBCbhhfY0kD7iXjRwl4XNhk5VYQ1LzAcpL8aBQuaUlN4yi6oEZrFusBSfkuy
	 /dF7/CebwqJc122ydWfE7cu7kvBqotiZCNmxpv4msFj0CnkM+1z7Gq/Mg1w4wFLp/qj1a
	 Xq9ciMyOTFRrlLDPveNzOpCjcV3VS2dQfBVx9OhCsGkK0MXlj3cixqYmmnXljnXRpvxQR
	 o4BG5Z0Qx7Tl82QlkvMQXIMPU35P1M0CFK09cDbMdj9pCrGA3JMtE2cx/U7rcnA3z5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657692;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=GC5adERVAL97gsToX88kPA42XYQQTshRZk/nPEg7jmo=;
	b=xsdFv98Y7x0Q5dajsiNY2jOPfN47mZvvUSLE3P1cfs+58TKjsk762sV44u22LPrTZmbq
	 iOmNyXbi+a0/a1R84hUJcPnuP8/IiT+Z+CORCNqEoF1p0V4L5FWs95+vhpmEwjez6HCDA
	 9nCb1l3vVX4r1ZTsSura9GKebDDXk8aUdXF5Xna+9/q4g8qsBGPEJmYPthuJZ6GqlZKuZ
	 6TXDyQRT9Yr2qhD7u4USUx1f+mdUe0NCQdtOgtT6bWvSLMKLwpIY6QLKbg7uAxthe0NFa
	 LcuXz6Ha2vHagWU9PYPB+p/LsLLiguOPyTvjBSOt39ZpjfHdxObKgDEjLPAShp9emSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBgp057k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC961606A31F;
	Wed, 30 Dec 2026 19:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBgp057k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C661D1F000DA;
	Wed, 30 Dec 2026 19:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657692;
	bh=GC5adERVAL97gsToX88kPA42XYQQTshRZk/nPEg7jmo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=XBgp057k1meDNJRKOQNg3QcBlFUBfTrF946P/K/AjNWJVURPCtXV0WgzQsHcX+RIV
	 gZ7aAtNMVEg5xOYSQstGst852pnzBv+spb0aWfgwwLWUv1Q5h/7OLHjvaOXcEh2CVe
	 RH3YVZF23wAZaKmcajP0PqYB6u+GD7J1+ToEtbW5+7Qw/zm29szPnmjbhXqhOely4s
	 Wvdeg3FRcgcCEfH8xHP2rcp0szWacrhRSrHACiRGRf51RYAveQi2uLS3UADwS+pcEZ
	 7O6XvET0JP0b38SH4bMf9j9glW1hqdsJI5fUFJri0cgF1l4mqEQubpsp2rhTZIdp/2
	 K9BOnJl0kkMbA==
Date: Wed, 30 Dec 2026 19:08:04 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] iio: accel: kx022a: support per-chip ODR mapping
 and watermark callbacks
Message-ID: <20261230190804.56211f9a@jic23-hlaptop>
In-Reply-To: <BbfmyHzpYLkNFCNcmXNd2CtRZDHkOz-o9ab6_GXv-HOuf_wRDON9OJNqSpPP2JC-eMe1E23W8fLLnGSqCU74TL7Eux23b7bI48CAwjjpM2M=@protonmail.com>
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
	<20261217-6768-kx022-v1-3-490d0ccd4c57@protonmail.com>
	<6b5117b8-80e5-4bd4-bcd2-0208fc512320@gmail.com>
	<_g6GcnIpCTqvBRFmtg8UiA7C8UnoubPGk2IJa8ndiw4MbJ9PobvDNUuwNj_joxdiA069oewXwMG4v_oFrJs6uxfJQAcP8x_z8em2wes7vkk=@protonmail.com>
	<c9a0c4e1-fddc-4d8d-b6c8-889ea0570de3@gmail.com>
	<BbfmyHzpYLkNFCNcmXNd2CtRZDHkOz-o9ab6_GXv-HOuf_wRDON9OJNqSpPP2JC-eMe1E23W8fLLnGSqCU74TL7Eux23b7bI48CAwjjpM2M=@protonmail.com>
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

On Mon, 21 Dec 2026 10:21:00 +0000
Roman Vivchar <rva333@protonmail.com> wrote:

> On Monday, December 21st, 2026 at 9:40 AM, Matti Vaittinen <mazziesaccount@gmail.com> wrote:
> 
> > Hi Roman,
> > 
> > On 20/12/2026 14:24, Roman Vivchar wrote:  
> > > Hi Matti,
> > >
> > > On Friday, December 18th, 2026 at 11:11 AM, Matti Vaittinen <mazziesaccount@gmail.com> wrote:
> > >  
> > >> On 17/12/2026 15:31, Roman Vivchar via B4 Relay wrote:  
> > >>> From: Roman Vivchar <rva333@protonmail.com>
> > >>>
> > >>> Prepare driver for supporting other accelerometers that use different
> > >>> output data rate encoding, fewer G-range entries, and a bigger FIFO
> > >>> watermark.
> > >>>
> > >>> Add per-chip ODR register value mapping, FIFO watermark configuration
> > >>> callback to kx022a_chip_info struct and bump stored watermark to u16.
> > >>> Also, add bounds check in the kx022a_reg2scale() function.
> > >>>
> > >>> No functional change for existing chips.
> > >>>
> > >>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>  
> > ).  
> > >  
> > >> If all the ODRs can't be supported (for power-mode/resolution related
> > >> reasons), then we might either initialize the unavailable ODRs to -1 in
> > >> ODR table, and do direct indexing with check that the ODR is not -1. (We
> > >> need to keep the max ODR index check though, to see we aren't accessing
> > >> out of bounds). Or, we could add a sensor specific odr_check() function,
> > >> which can validate the ODR before calling this one. Such an odr_check()
> > >> could then be the proper place to ensure the correct power-mode for
> > >> requested ODR.  
> > >
> > > I'm not sure if odr_check() is a good idea. With high-power mode
> > > implemented, it should be simple write to CNTL1 in the __kx022a_write_raw()
> > > function.
> > >
> > > Also, since kx120 seems to be the only chip with high ODRs, do you prefer
> > > per-chip field like 'val >= data->chip_info->hires_odr_threshold' or
> > > 'val >= KX120_HIRES_ODR_THRESHOLD'?  
> > 
> > Sorry for a very brief comment. I am out of the office, avoiding the
> > computer, and further reviews from me will probably get delayed to early
> > January. :)  
> 
> It's fine.
> 
> > I'd prefer the per-chip field as I know some of the other ICs do also
> > have higher ODRs supported (as stated in the comment for KX022A - but
> > ones I've worked with have had a smaller FIFO, meaning that using high
> > rates would have caused heavy traffic on I2C/SPI bus. Now that the logic
> > gets added to the driver, supporting higher ODRs on other variants
> > becomes a low hanging fruit and it may make sense to support them for
> > some specific use-cases.
> > 
> > Regarding the logic, I am unsure how should the decision about
> > "low-power" Vs. "performance" -mode be done? Should it be in-driver or
> > do you think it needs a per application (userspace) or per board
> > (devicetree) control (or all)? Perhaps some more experienced (than me)
> > peeps in IIO can suggest a known good approach?  
> 
> I guess in-driver would fit better here. Userspace only needs to ask for
> specific ODR. For example, on low ODR (in case of kx120 it's < 400 Hz)
> it keeps low-power mode, on threshold (>= 400 Hz) it switches into high
> power mode. Seems to work fine here.
> 
> static int __kx022a_write_raw()
> {
> 	struct kx022a_data *data = iio_priv(idev);
> 	int ret, n;
> 
> 	switch (mask) {
> 	case IIO_CHAN_INFO_SAMP_FREQ:
> ...
> 		if (data->chip_info->hires_odr_threshold) {
> 			u32 res = val >= data->chip_info->hires_odr_threshold ?
> 				  KX022A_MASK_RES : 0;
> 
> 			ret = regmap_update_bits(data->regmap,
> 						 data->chip_info->cntl,
> 						 KX022A_MASK_RES, res);
> 			if (ret)
> 				goto unlock_out;
> 		}
> 
> 		ret = regmap_update_bits(data->regmap,
> 					 data->chip_info->odcntl,
> 					 KX022A_MASK_ODR, n);
> 		if (ret == 0)
> 			data->odr_ns = data->chip_info->odrs[n];
> 
> unlock_out:
> 		kx022a_turn_on_unlock(data);
> 		return ret;
> 	case IIO_CHAN_INFO_SCALE:
> ...
> 	default:
> 		return -EINVAL;
> 	}
> }
> 
> Let me know if this works.

Yes :)

This is very much the preferred route to controlling power modes
by using the simple decision on data rate to drive them.
It is a usecase specific thing so would be inappropriate
to do it in firmware.

Thanks

Jonathan


> 
> Best regards,
> Roman

