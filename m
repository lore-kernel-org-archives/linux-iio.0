Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848470;
	b=qk173yhBzJW59aP8uNQV4vpdH2bmAC01CGw/9nSVrOukx8ndz11okERb3K1lTw8toA3x
	 BnnfDdp0zuqhKtfhSDGXbQuwS3ouRBZ8BlzIQ/E2QQFLpbMa0TSuKMrpHUHogdcVHZI3b
	 tC1RXwqVZvota9IbyGCHZkqxqXRFk9TDnfTTSGjH5jaCHa0FsP0oImhl3j8umKIzZZh7d
	 7tWm/DdWNFldsjKo58Lg68zsli1mC0m8Wrpx8obmq3a4nzan5CuULOiL5sS7B923MZSf7
	 oCnf0qyMLphzdYjn27khGZZUjly4+v1MtS0Y9cmG/aHr5k01hoAC/6OGChJ+bLsZjyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848470;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=4nP/xGQm9NgNryQka5n6EyB002+yJyOaI9fCI/xqkdo=;
	b=3R3X+JULU6VEME/Gzfth5TYsfjbPFv/bZYN2s9owhjVtZ1g+jmRNTKBhqQBkochLs5vi
	 vy71tlwZyH66AxnMSwtDsgJNSEM/hHxkM6ppPsq5buJ2dZ0prY3UTr03c+2W6+57VWUT4
	 osmcnUyj2D3qqPIbyNIwStHRILSHSWaxKRDnJaJ4lCt6I2SKUHtHLz68ZabWgcragScro
	 zJW4EMs8NxLhTF1NM46Ld5ctPjwtTLQ+/nUQQ6eHsgUeKWa2KJ0SsDGIwNAzD4XKAwvvj
	 3o4nFLG5WTv5aXxGYOLqy2DoE7DE0zjNDFrcDroukIAwULpYemGWH5JYzFsIYyOzKEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="Aa/EnumX";
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115D3606A338
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 10:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115D3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Aa/EnumX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797848467; x=1798107667;
	bh=4nP/xGQm9NgNryQka5n6EyB002+yJyOaI9fCI/xqkdo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Aa/EnumXsi43ZIQSZKLY/Dufl4GMH7/M2Lu/aNb7P9U4BdWqR+/Rgabt9GdPNHS4P
	 EGYUt86IGfQaol1yEQD12Rf2RZTYfCfh4ULWf6CJZ0Ma9MybqwxqFCSlX28Q/LMhio
	 EwT4ifzaoNEjY5yeI4ZZwNSeApUSCX1KgmBKd6D3o1QDCV3dBl7mKBE61oKKMFVVue
	 SPv6jJ22CXixGfwzElTWmcNqROWVOmmsUywLEAKsHqVFsRmbZuPdonRQwpr2GlIJRk
	 6NKpak79SlZbuLlZuLIhWck9QlwoJ+hSx9H80Cke0vsc1AihyGxMTdcWwQegnMkMwo
	 Gf5Xeqzr1Cl3w==
Date: Mon, 21 Dec 2026 10:21:00 +0000
To: Matti Vaittinen <mazziesaccount@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] iio: accel: kx022a: support per-chip ODR mapping and watermark callbacks
Message-ID: <BbfmyHzpYLkNFCNcmXNd2CtRZDHkOz-o9ab6_GXv-HOuf_wRDON9OJNqSpPP2JC-eMe1E23W8fLLnGSqCU74TL7Eux23b7bI48CAwjjpM2M=@protonmail.com>
In-Reply-To: <c9a0c4e1-fddc-4d8d-b6c8-889ea0570de3@gmail.com>
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com> <20261217-6768-kx022-v1-3-490d0ccd4c57@protonmail.com> <6b5117b8-80e5-4bd4-bcd2-0208fc512320@gmail.com> <_g6GcnIpCTqvBRFmtg8UiA7C8UnoubPGk2IJa8ndiw4MbJ9PobvDNUuwNj_joxdiA069oewXwMG4v_oFrJs6uxfJQAcP8x_z8em2wes7vkk=@protonmail.com> <c9a0c4e1-fddc-4d8d-b6c8-889ea0570de3@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 24b80cf0ca5600fd4f654cc337d574594cc3d1dc
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Monday, December 21st, 2026 at 9:40 AM, Matti Vaittinen <mazziesaccount@=
gmail.com> wrote:

> Hi Roman,
>=20
> On 20/12/2026 14:24, Roman Vivchar wrote:
> > Hi Matti,
> >
> > On Friday, December 18th, 2026 at 11:11 AM, Matti Vaittinen <mazziesacc=
ount@gmail.com> wrote:
> >
> >> On 17/12/2026 15:31, Roman Vivchar via B4 Relay wrote:
> >>> From: Roman Vivchar <rva333@protonmail.com>
> >>>
> >>> Prepare driver for supporting other accelerometers that use different
> >>> output data rate encoding, fewer G-range entries, and a bigger FIFO
> >>> watermark.
> >>>
> >>> Add per-chip ODR register value mapping, FIFO watermark configuration
> >>> callback to kx022a_chip_info struct and bump stored watermark to u16.
> >>> Also, add bounds check in the kx022a_reg2scale() function.
> >>>
> >>> No functional change for existing chips.
> >>>
> >>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ).
> >
> >> If all the ODRs can't be supported (for power-mode/resolution related
> >> reasons), then we might either initialize the unavailable ODRs to -1 i=
n
> >> ODR table, and do direct indexing with check that the ODR is not -1. (=
We
> >> need to keep the max ODR index check though, to see we aren't accessin=
g
> >> out of bounds). Or, we could add a sensor specific odr_check() functio=
n,
> >> which can validate the ODR before calling this one. Such an odr_check(=
)
> >> could then be the proper place to ensure the correct power-mode for
> >> requested ODR.
> >
> > I'm not sure if odr_check() is a good idea. With high-power mode
> > implemented, it should be simple write to CNTL1 in the __kx022a_write_r=
aw()
> > function.
> >
> > Also, since kx120 seems to be the only chip with high ODRs, do you pref=
er
> > per-chip field like 'val >=3D data->chip_info->hires_odr_threshold' or
> > 'val >=3D KX120_HIRES_ODR_THRESHOLD'?
>=20
> Sorry for a very brief comment. I am out of the office, avoiding the
> computer, and further reviews from me will probably get delayed to early
> January. :)

It's fine.

> I'd prefer the per-chip field as I know some of the other ICs do also
> have higher ODRs supported (as stated in the comment for KX022A - but
> ones I've worked with have had a smaller FIFO, meaning that using high
> rates would have caused heavy traffic on I2C/SPI bus. Now that the logic
> gets added to the driver, supporting higher ODRs on other variants
> becomes a low hanging fruit and it may make sense to support them for
> some specific use-cases.
>=20
> Regarding the logic, I am unsure how should the decision about
> "low-power" Vs. "performance" -mode be done? Should it be in-driver or
> do you think it needs a per application (userspace) or per board
> (devicetree) control (or all)? Perhaps some more experienced (than me)
> peeps in IIO can suggest a known good approach?

I guess in-driver would fit better here. Userspace only needs to ask for
specific ODR. For example, on low ODR (in case of kx120 it's < 400 Hz)
it keeps low-power mode, on threshold (>=3D 400 Hz) it switches into high
power mode. Seems to work fine here.

static int __kx022a_write_raw()
{
=09struct kx022a_data *data =3D iio_priv(idev);
=09int ret, n;

=09switch (mask) {
=09case IIO_CHAN_INFO_SAMP_FREQ:
...
=09=09if (data->chip_info->hires_odr_threshold) {
=09=09=09u32 res =3D val >=3D data->chip_info->hires_odr_threshold ?
=09=09=09=09  KX022A_MASK_RES : 0;

=09=09=09ret =3D regmap_update_bits(data->regmap,
=09=09=09=09=09=09 data->chip_info->cntl,
=09=09=09=09=09=09 KX022A_MASK_RES, res);
=09=09=09if (ret)
=09=09=09=09goto unlock_out;
=09=09}

=09=09ret =3D regmap_update_bits(data->regmap,
=09=09=09=09=09 data->chip_info->odcntl,
=09=09=09=09=09 KX022A_MASK_ODR, n);
=09=09if (ret =3D=3D 0)
=09=09=09data->odr_ns =3D data->chip_info->odrs[n];

unlock_out:
=09=09kx022a_turn_on_unlock(data);
=09=09return ret;
=09case IIO_CHAN_INFO_SCALE:
...
=09default:
=09=09return -EINVAL;
=09}
}

Let me know if this works.

Best regards,
Roman
