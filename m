Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380908;
	b=uYORfofdtvLVoFaOe+4zcMcSEDsdwjihKFrXcu5GHJDTFsnjoopwpYvotk1e4n0rzpS2
	 uemUs4K4viHndBX5a+rBuujkPVnCJ+N6v6hQRid5y3K7y7bNmZ21K1Hl2xvtsnq987fRn
	 Fy1G/9ufoXMcMrAHedhyYYUeWk11+ocTNPVWXAE0/qHFUPRNxi4NUj/+PkcNqpuSs58F4
	 G1fRshiFO6cNSHJqNKHUqT+rpOXIIH7R9nZZG45kixv/YvlAEYzE+1I3obwfBJWREu+mT
	 WwfsVH/PpPkDdy7VPuCPu6W6XTf0l/oiuMCRHudb25AcIZr0gOEgOKz1zRd0s7zIujg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380908;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lwJcZTC4YxYRCo/kaxUZMMojYi3zHM9BScF73bM5GFw=;
	b=WMz1AY3LUaQLHYe/kNy/ZjexWOs33hD0M+5fzJ2snrUY5+bHgj/houTgIZqOwBMcjfCt
	 e3VCijcFVs8SvQmq4O5BC22DL6gqox3EaPsvI9eoV8R400Q31YvD9qUNl64X1NHyg1wt+
	 TYpsAb7CSwzUpAymCyc4sR8dKoC9Jc+Q4iCvmXyDlwBCSms0S9bQeIyoy2ZluUdt1DW8x
	 3SpRbtbD0QPOpzBDYlC2FzlREs/47ipGMSe4fiYFkL2P2IDYlBPkc2SSLkRCqQXZSpJNi
	 acU97oZ4O1YHLsneaitzv6CIE2p16uE80xJZQjqkpPRZOBXMZkXRH1g4jUmY671vztQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlOXvH80;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72DAB606A31F;
	Wed, 16 Dec 2026 00:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TlOXvH80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8BA51F00936;
	Wed, 16 Dec 2026 00:28:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380908;
	bh=lwJcZTC4YxYRCo/kaxUZMMojYi3zHM9BScF73bM5GFw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TlOXvH800f+ffL1JV222QomyuvESOePhFrXA0mIbmzcb5ETxfeqEbEGkm//Vd2nBM
	 9ZO9mPBouEJBwo2fGYZl7VsD2EWkltQq/2AEKG7CXrDx2CblciWsKZSjb1G2nsCBHm
	 c6hPzFrK2ThWOI8be74Pnj/H9XQpmTmgDdhUtwA3y28lDuk1uDefISkCI4xg6eR9sW
	 raKH/p5tdra9TLSkF08Nev13bD1s0zWuQ+tAO4a5o1wnu2qyQy0ibYpfJlFKfj55hq
	 24t6i5sDqRr578e/FwkdrfsIqtYHh32z3Y49/BomztZK+SZmRT7pA9qxOOTXrwVv7y
	 gOJ3DZDY3M0Og==
Date: Wed, 16 Dec 2026 00:28:23 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
Cc: Rodrigo Alencar via B4 Relay
 <devnull+rodrigo.alencar.analog.com@kernel.org>, George Mois
 <george.mois@analog.com>, linux-iio@vger.kernel.org, linux@analog.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <20261216002823.51e52fbb@jic23-hlaptop>
In-Reply-To: <ficwz2iu46rb3l24rdzblb65q2rt67yh6ntlaa5mtu6qecnaes@e4llbdsga7yg>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
	<20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
	<20261214042325.3af02a1e@jic23-hlaptop>
	<ficwz2iu46rb3l24rdzblb65q2rt67yh6ntlaa5mtu6qecnaes@e4llbdsga7yg>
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

On Tue, 15 Dec 2026 09:57:16 +0000
Rodrigo Alencar <455.rodrigo.alencar@gmail.com> wrote:

> On 14/12/26 04:23, Jonathan Cameron wrote:
> > On Mon, 07 Dec 2026 20:07:14 -0600
> > Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:
> >   
> > > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> > > 
> > > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > > wideband microwave upconverter.  
> 
> ...
> 
> > > +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> > > +	.type = IIO_ALTVOLTAGE,						\
> > > +	.indexed = 1,							\
> > > +	.modified = 1,							\
> > > +	.channel = 0,							\
> > > +	.channel2 = _mod,						\
> > > +	.address = _idx,						\
> > > +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> > > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> > > +	.ext_info = admv1355_lo_iq_ext_info,				\
> > > +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> > > +}
> > > +
> > > +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> > > +	.type = IIO_ALTVOLTAGE,						\
> > > +	.indexed = 1,							\
> > > +	.modified = 1,							\
> > > +	.channel = 1,							\
> > > +	.channel2 = _mod,						\
> > > +	.address = _idx,						\
> > > +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> > > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> > > +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> > > +}
> > > +
> > > +static const struct iio_chan_spec admv1355_channels[] = {
> > > +	[ADMV1355_CHAN_RF] = {
> > > +		.type = IIO_ALTVOLTAGE,
> > > +		.indexed = 1,
> > > +		.output = 1,
> > > +		.channel = 0,
> > > +		.address = ADMV1355_CHAN_RF,
> > > +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),  
> > 
> > It's a voltage channel, so why is hardwaregain appropriate rather than
> > scale?  
> 
> there's no raw value for scale to convert, and the attenuators are configured in dB,
> which changes the RF signal itself, as in hmc425a, ad8366 and admfm2000. 

That makes sense. I'd forgotten about that usage of hardwaregain.

>  
> > > +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > > +		.ext_info = admv1355_rf_ext_info,
> > > +	},
> > > +	[ADMV1355_CHAN_LO] = {
> > > +		.type = IIO_ALTVOLTAGE,
> > > +		.indexed = 1,
> > > +		.channel = 0,
> > > +		.address = ADMV1355_CHAN_LO,
> > > +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> > > +		.ext_info = admv1355_lo_ext_info,  
> > 
> > So this is the control if we have no clock?  
> 
> For frequency, yes. It also configures filter_type and sideband. Other LO control
> can be found in the child channels.
You called out in the other thread that it might not be a fixed frequency
source. It seems a little awkward to have an interface that is kind of fixing
up that we don't know a clock frequency but isn't able to describe varying signal.

Mind you I don't have a good idea for an alternative.

Jonathan

> 
> > > +	},
> > > +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> > > +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> > > +	[ADMV1355_CHAN_IF_COMPLEX] = {
> > > +		.type = IIO_ALTVOLTAGE,
> > > +		.indexed = 1,
> > > +		.channel = 1,
> > > +		.address = ADMV1355_CHAN_IF_COMPLEX,
> > > +		.ext_info = admv1355_if_complex_ext_info,
> > > +	},
> > > +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> > > +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> > > +};  
> 
> ...
> 

