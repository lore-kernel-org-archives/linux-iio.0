Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328648;
	b=zrF9vMV0AOX8276tnCj9PF7IBe3ZBALFSmhC6O9MBMqm5CgZ3+I7VuSahAOG/mC7O72u
	 3uRyGKHSnUnygSiLyfIEtpyBV7Ou0a3r0FNJyE2HzvHIiGFZt87CuwTFCFIOCwfKJUIdT
	 RBs+DURZ3LncUbeKYU5ddpWb6p7F6N0onFMNlNwfW+p2GbR+dVkJoOTwEXX/iGrPmP/Ev
	 pFDgJ7B5lf5Dfc1DRfI+9znz0HOWI7o4nSTNd/weGb08IXXnwOjkoL34+8Xq+3ievEBeb
	 2eAmgW3wsSLY0NZX9lBqgv9uoZQp3FEE7zNMdJ9qqRvX8oLcnKvXN50nHQHJIOrLMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
	b=0WKpA+7OO3pts+cM2sLSp9Gu4WusGh8LEkYsLnKDIYab9xO3Hs+Y3Fa4/FT7H8/ZnYLi
	 REeawH9kCh+2xwkUyk0D/GOcEivb+ezQ8h1V9mJsXGYK5oS3oo+mG7x/D3F5Kuj7EPpLT
	 IpmmCVTICO07AR59GtXsHzzTAMdobpG7WQt2hTQDkNc33gIqIHZ+vc5FMhHs79Il/pVTg
	 eRY5n/P64VmgI/6j0ugTG5OMHlPKGXtxqLpUb9UpHUzfMi5dxYXdmwZ3z0j/FbbOihCw4
	 UTE0Ua+f5RJd2sSVkhw+p8tMJcXLktousz67yh5GB5UXPijxSFtqicNj0IGWqrR/zJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c764v3Uf;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E355606A33D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 09:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E355606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c764v3Uf
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so4634545e9.3
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 01:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328647; x=1797933447; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
        b=c764v3Uf2F1Jtq9FIcqtruqfNEciCCzqcRfxZkqFqVuwwKeKnh1W81smPWPEe+bCtX
         UadqZjS67quM42PegvoZEHC5WZybMVMyhBQJaFoC/FGO8MW7z2BK0A1fiLn9otGlHq6n
         ckxC/fZVgzKcfeH7H3EuG18H3++++DXJ2obI1Jeo1IGS0c/3vOCkUSSne3aeJ62LzM7u
         LzaUSKsVLdl0r87OQy6VgdYyUoksZRYs3Lsb25+XEsGJdFdP/Mr3V3qxO7cY37O8Nxxb
         rrQ41Iu7hfBOiGXAw9UKwXugLTsL/UUoByxcwot/TiT3PK0FX5qILBo34zZ/w8575j2B
         bd4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328647; x=1797933447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
        b=Ghoch4mMwpIm/RGRnpoZkQm1iT/2pC7BVte0wP7tuVUQk3n4q7whWcLpBuxvMP8Xst
         qjG/JnDyk6vvwx0jwQgE09QND4pukR2IQY7xaBbTnBKp5CYOyd26i4r4IIFkVgbysma0
         eqc89wa0jK4cUUF7AKx6lX9xF1urqDSGb//2T83Jg3gXNEp1/y34cowMXnI0Sq+4dFs6
         cn/mixa07RP4KqJVOHeYYGKFZ82uEmVE9Uf4sv4av+Dm3Ktp1/MxMpnm/6USxqdm/9sl
         dHR80BKAEHwIKXvEa75M61NojCPHTDgnWb6WgzuhLh+fAAk2NKdPBaqhAu6WkH8RL7Sv
         Gtbg==
X-Forwarded-Encrypted: i=1; AL+hErGtUh2xuzNMZNhiOuS3lphjras72MKCMIM8+i7L2IFKJa4CCD3XJj18KyPcEXVte5Tsakyf4cARlCM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yCR1KubhKqAwWW7xXI7LrmrvuB74buqvTc+REf1xxWnhEB3PX
	jkei0Z4qnEPxdZxt4TC2sDu2xNUcN7TXpKaRqzqleCOMvH11u0oHUkdC
X-Gm-Gg: AZFdTZdPJ6nkqTJMrw6ZiCq0IY0KOKf4Js9x4GA6Wugk+EOVrnQWdTjfl8ou8FAnF0z
	jPZ4M+KFIso7f/8o6R983Y37DoPbAZfqN9aN+HdTSI5PGa12hPYLQHvIoSo+GXgvkgnyRjZsx+o
	n6MWPQptpk9jnsQTK1oAGv4fUQnoLrltMUfMorTU9UevXJ8MeJujVvS66suBJdrbqqmj+3cLArE
	/J48RVq7HExzXci8g+JhLNLcmLt0L3c7fJDUDxnQqqeddnf89k/TwuGxhM8XzyTatdFE9sUsOOo
	XDiyI8Iym7dHj9Ien/tYluezYmnc8ZJDIwXaVSFp7Nz9DfoZR/KdgAwZ2WriSROnp2OCzeYjA6a
	AFbW4TXolWtv4jdy6XUe0owZNgmldxHdomKo8f539+xouWriOCxFa65lS1kbHeGYJjRx0Hi5BJ3
	hLSlliHMCdLtMPegNQbE4UCeKP+ZswEQ0wPftJlMe/yNbWVNlkoKJbCNSL2TVKx3SF3lFg/wofi
	ug9r1BHicoCfOIr/yGSVtrEUIXLCPQ8H0N7qjsEHc/wmhfWgi8xVdMjJ0xdRNKMOCxo8h3xCYda
	k/Mj7mGoRY0Ix+3J1Lej/S0xsLFPlPQ5wYhXg7LJzTPi2u7BARVEV6oJgWldFIImDlmz28pkXd6
	8fvHrNAGVTuYDeb1bLIgaAEVCZxODtdZVNyzhnUTsJBPmndJJEbg=
X-Received: by 2002:a05:600c:858b:b0:4bc:38f2:7015 with SMTP id 5b1f17b1804b1-4bc38f2711fmr116968555e9.4.1797328646758;
        Tue, 15 Dec 2026 01:57:26 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f1a0c06sm2305533f8f.46.2026.12.15.01.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:57:26 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 09:57:16 +0000
To: Jonathan Cameron <jic23@kernel.org>, 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <ficwz2iu46rb3l24rdzblb65q2rt67yh6ntlaa5mtu6qecnaes@e4llbdsga7yg>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214042325.3af02a1e@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214042325.3af02a1e@jic23-hlaptop>

On 14/12/26 04:23, Jonathan Cameron wrote:
> On Mon, 07 Dec 2026 20:07:14 -0600
> Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:
> 
> > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> > 
> > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > wideband microwave upconverter.

...

> > +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> > +	.type = IIO_ALTVOLTAGE,						\
> > +	.indexed = 1,							\
> > +	.modified = 1,							\
> > +	.channel = 0,							\
> > +	.channel2 = _mod,						\
> > +	.address = _idx,						\
> > +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> > +	.ext_info = admv1355_lo_iq_ext_info,				\
> > +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> > +}
> > +
> > +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> > +	.type = IIO_ALTVOLTAGE,						\
> > +	.indexed = 1,							\
> > +	.modified = 1,							\
> > +	.channel = 1,							\
> > +	.channel2 = _mod,						\
> > +	.address = _idx,						\
> > +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> > +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> > +}
> > +
> > +static const struct iio_chan_spec admv1355_channels[] = {
> > +	[ADMV1355_CHAN_RF] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.output = 1,
> > +		.channel = 0,
> > +		.address = ADMV1355_CHAN_RF,
> > +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> 
> It's a voltage channel, so why is hardwaregain appropriate rather than
> scale?

there's no raw value for scale to convert, and the attenuators are configured in dB,
which changes the RF signal itself, as in hmc425a, ad8366 and admfm2000. 
 
> > +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > +		.ext_info = admv1355_rf_ext_info,
> > +	},
> > +	[ADMV1355_CHAN_LO] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.channel = 0,
> > +		.address = ADMV1355_CHAN_LO,
> > +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> > +		.ext_info = admv1355_lo_ext_info,
> 
> So this is the control if we have no clock?

For frequency, yes. It also configures filter_type and sideband. Other LO control
can be found in the child channels.

> > +	},
> > +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> > +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> > +	[ADMV1355_CHAN_IF_COMPLEX] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.channel = 1,
> > +		.address = ADMV1355_CHAN_IF_COMPLEX,
> > +		.ext_info = admv1355_if_complex_ext_info,
> > +	},
> > +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> > +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> > +};

...

-- 
Kind regards,

Rodrigo Alencar
