Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412485;
	b=1snJwqQsF6PL3zl8KL+Qio1oKEHmy99eFOfMQE0D9HAkUcdCWOiBCq+WF7Up1o0RShfS
	 F6go7DzytmJtGG6EKLNHNTozLRx+Xk5Bx/MNdLent/AislI7Bg9AlY7OXX+6L8+0M7kwz
	 1O4yp3uTscA/2zfacLSTl1h31MbtJcCuKXQpMxilJpnSEm5jhRdzEacdccukUmPKQ/t0n
	 tPp7yQKHB2hHJl5n1lJj6nXtrxDI7nJ5nOgtSUs/mkMkXJemXQlq1ijYSdMdSJR3nl+UM
	 Xm2N0Q+cbD0uq8z34sgVQI1yrqQ2U0x+dRlrMDrE9bJaGBeiGtKijR4Tj7pv/+v3UfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QJnGd73jOelOSdjrKXraQPVBCtUvOJ9O/M3g2n+m5Pk=;
	b=TyqrqfIiYmJkY5wWARXEKwiQgwlp/Y07VNYwnCXAH5k0sd75UXYaaCemko1yWmBKk9bC
	 4XeTsNRLw6xI9Gud8bG6HFBF25kYs0OcMNG3H67P+YxB9ZZ5dqbu/ZiLo8zc4vvbiWIL6
	 SEfWy3d0po1WqmKLeHcdDKp7YQQNNtHqc8G7g4QACfXsTyCEAM4sLHTwZUki/9hTy02Lt
	 kA222yaV7AGnZjLa6wsnJ05GEfQFEij12STkWxQDSZeSfvPfUv5MeDvr2xN3St8v42lnh
	 7EfLSWr3YYCK0Z7cyOIoii5R0bx+kXKh+Y56vLvocOrrcYMYKwKGVrmtk1BnraXKW7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlTZWOhm;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAC8606A32D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 09:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAC8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlTZWOhm
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1338461f8f.0
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 01:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412483; x=1798017283; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QJnGd73jOelOSdjrKXraQPVBCtUvOJ9O/M3g2n+m5Pk=;
        b=TlTZWOhmZaDPPTmpFMHbTFMfGwPBfh1JSi4btFFgQ0V74f3B9jsywFO3cCVM0QWPXc
         mIq44RO0Yq4GW1jYCYTYJhW4yNGLPHh4vVX1OJGt79VOUfBIcNkBgfCsd4PGSzSa/hua
         AFNOPjiQ1UGTrkdMNiJwLrgf+L4lgzq53d9x+jiT38LH44nt6KpGrDt0EudP6i/hSYR2
         q+3i3xRr/sKLC2jlr2UgFFVY5b5b/OTQ+SGAuhPuOZP3+W37S0ch7nKEzPJSsEKFD3kw
         NLDfHl/+NR7GmYPPmE2za4Ikl62o65q6Ypxkobx4JJEyMtKCMqz+pyyMX75aHDp69GpD
         Yqpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412483; x=1798017283;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QJnGd73jOelOSdjrKXraQPVBCtUvOJ9O/M3g2n+m5Pk=;
        b=Qx6X27E5mk9bZ3Q851uEISDJ797xxM7PpPeeYBITydMaTG6T75icerzCM0iT5A8kkh
         1VQ4WUBP59AQOv6ZHqrUB6mlwkgOsuQ+4g+79wHxo1CVw9QCHgop0UfhVzaUmnG9KSwE
         cnIrK6ZBvfK9QuVUUNtgeUhobhmyDERODk4PzMbfr52Pm2KbzjMzW0be/+xHN9UYrtdO
         SlMMH9doY7TguviBxjD+ep6k2nbcBIpuY1gFoGio6v1GHqzO8j8efOluPSm4RQTwbJmp
         RHOU7k7zpywhuAZDkpZ+S7UBx7nbeiUOz9LvxPXyE5WvMaXXWVcfnDDrA8EyvRxF5cSo
         2ihQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ/gmoA/Y2Bq7CkbX3bn7slyBpQ4jp20ckMbH8Epx1hKLPAuxhxARQBo0+Hk3H4JAmA2YdNXrCJ9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFddsQ3ysq8/UMiygEqfPhEeER51IeD1YwEzlDJfqieuXwH0WzD
	/8K4LuIhHFUcOjLnY1vpjv+j1WwdSYFVja2urX+tJyLePD6fTcaBqVry
X-Gm-Gg: AZFdTZdGG6b+IBOqvEhZYd5+jRh5Jf5wy7Ryn93BEebfgwsU9g5KrM9b2B6v2Qd6PKD
	FISnJ3kwy+cDhwOIghXDIOn5u8ZI8SuANxLLLq30dL80GLsAzatM+ZUNDauRpmC2ThAaHkFC+40
	2v/+dpYGkaAMk/whR+tvvVOqh9jNOaBUqQQ60Ind4jXrUWcVHgh0fH6nDviWZDQY5mp13m2QXnj
	/EzTDahy3DyPd2xPWlRwOEL292Np5khKlxzo4n+rnW6QLk3IzJJZfLwNBQFLYqPHlK3kqoKYqMv
	AonqCOPUhRasctcdGr5jXyD65+cUcteKTuOcE0d0KgnT39kt1k7Gxwtur91S/2csXu3y2N/Qk/E
	ciB0VRyafsR1oQ7sptGWbZjHf1sRCGSzWgnLQf6AzqNJNaF51T+mzGAOOiwWJIaC1yiiWQdMPz0
	CSBOz/LvXAK68RFbTppZYz3q+IXU5pJktry36sIgSGjoZZLOJkH21vChWp3qiyh1e6phfXjLB/M
	4uAW6CfK4jcdIdkFPyeFKQeLUeBXAGMwk3NNe1o8mAfyXgePefI7u9QnmkpLMO51yXIFBmu6tC8
	2BC/YnHYRnfel8/pcWovL1IFcI51wcA7ZGyOk0lYGCVBpSjIeKCsJ1cwXnA89SQIhlMpRSpk6f2
	y4gomN1i3vBh2tsngnCcEuGNe8YZBDwoogDnPwKGKsDdA6QazyZKQ/KSu
X-Received: by 2002:a05:6000:41c9:b0:4ab:6077:32a5 with SMTP id ffacd0b85a97d-4ea7e9ed71cmr2683446f8f.30.1797412483180;
        Wed, 16 Dec 2026 01:14:43 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm4274297f8f.11.2026.12.16.01.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:14:42 -0800 (PST)
Date: Wed, 16 Dec 2026 09:14:36 +0000
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>, George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <zudeodz6ogp6it7ncnmq3th5qjzbjfil76kusvtrcofoe2cfb6@tqmho56warlu>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214042325.3af02a1e@jic23-hlaptop>
 <ficwz2iu46rb3l24rdzblb65q2rt67yh6ntlaa5mtu6qecnaes@e4llbdsga7yg>
 <20261216002823.51e52fbb@jic23-hlaptop>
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
In-Reply-To: <20261216002823.51e52fbb@jic23-hlaptop>

On 16/12/26 00:28, Jonathan Cameron wrote:
> On Tue, 15 Dec 2026 09:57:16 +0000
> Rodrigo Alencar <455.rodrigo.alencar@gmail.com> wrote:
> 
> > On 14/12/26 04:23, Jonathan Cameron wrote:
> > > On Mon, 07 Dec 2026 20:07:14 -0600
> > > Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:
> > >   
> > > > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> > > > 
> > > > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > > > wideband microwave upconverter.  
> > 
> > ...
> > 
> > > > +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> > > > +	.type = IIO_ALTVOLTAGE,						\
> > > > +	.indexed = 1,							\
> > > > +	.modified = 1,							\
> > > > +	.channel = 0,							\
> > > > +	.channel2 = _mod,						\
> > > > +	.address = _idx,						\
> > > > +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> > > > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> > > > +	.ext_info = admv1355_lo_iq_ext_info,				\
> > > > +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> > > > +}
> > > > +
> > > > +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> > > > +	.type = IIO_ALTVOLTAGE,						\
> > > > +	.indexed = 1,							\
> > > > +	.modified = 1,							\
> > > > +	.channel = 1,							\
> > > > +	.channel2 = _mod,						\
> > > > +	.address = _idx,						\
> > > > +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> > > > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> > > > +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> > > > +}
> > > > +
> > > > +static const struct iio_chan_spec admv1355_channels[] = {
> > > > +	[ADMV1355_CHAN_RF] = {
> > > > +		.type = IIO_ALTVOLTAGE,
> > > > +		.indexed = 1,
> > > > +		.output = 1,
> > > > +		.channel = 0,
> > > > +		.address = ADMV1355_CHAN_RF,
> > > > +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),  
> > > 
> > > It's a voltage channel, so why is hardwaregain appropriate rather than
> > > scale?  
> > 
> > there's no raw value for scale to convert, and the attenuators are configured in dB,
> > which changes the RF signal itself, as in hmc425a, ad8366 and admfm2000. 
> 
> That makes sense. I'd forgotten about that usage of hardwaregain.
> 
> >  
> > > > +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > > > +		.ext_info = admv1355_rf_ext_info,
> > > > +	},
> > > > +	[ADMV1355_CHAN_LO] = {
> > > > +		.type = IIO_ALTVOLTAGE,
> > > > +		.indexed = 1,
> > > > +		.channel = 0,
> > > > +		.address = ADMV1355_CHAN_LO,
> > > > +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> > > > +		.ext_info = admv1355_lo_ext_info,  
> > > 
> > > So this is the control if we have no clock?  
> > 
> > For frequency, yes. It also configures filter_type and sideband. Other LO control
> > can be found in the child channels.
> You called out in the other thread that it might not be a fixed frequency
> source. It seems a little awkward to have an interface that is kind of fixing
> up that we don't know a clock frequency but isn't able to describe varying signal.
> 
> Mind you I don't have a good idea for an alternative.
> 
> Jonathan

The frequency value is used to key recommended filter settings based on filter_type
value (wideband vs narrowband). Then, yes, the frequency value coming from an attribute
or clock would be static with manual filter switching, mostly used while doing test and
calibration sequences, or in real applications with fixed LO. The varying signal use case
is covered when the filter LUT is used and the preset switching is controlled by external
hardware (e.g. FPGA). When LUT presets are being used, some attributes becomes read-only,
as the part provides some readback registers for effective values. For V2, will consider
returning -EBUSY for read/write on this attr once LUT is enabled (guess I have missed that).

> > 
> > > > +	},
> > > > +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> > > > +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> > > > +	[ADMV1355_CHAN_IF_COMPLEX] = {
> > > > +		.type = IIO_ALTVOLTAGE,
> > > > +		.indexed = 1,
> > > > +		.channel = 1,
> > > > +		.address = ADMV1355_CHAN_IF_COMPLEX,
> > > > +		.ext_info = admv1355_if_complex_ext_info,
> > > > +	},
> > > > +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> > > > +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> > > > +};  
> > 
> > ...
> > 
> 

-- 
Kind regards,

Rodrigo Alencar
