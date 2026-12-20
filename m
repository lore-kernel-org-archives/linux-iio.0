Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769452;
	b=gTkz7BlKJgdsJPMi+XriSE8XI7Jez8CkSN4DbbRBLkVpHM0u6Fu8Pry8DInjVafmYvNM
	 M6Rb2GkO/ew3QNV9ojBTHH26Gc43OxamD8YfH/SKM1ADdLS5s5Y4rC1vO/re3qmyCnSwh
	 7+PB0x3k+zhPrxo1NPqUJ5YFKGVUaV5JuKxaah5/ASgh8dI21Wz9oZI3SfJf41/SvyPHt
	 S4vJfa7RDmJmczfRhLLTOyuyBncrWxQkF+tXQvGuO07xX/7h4QrnGFYtaBq5kIaxBWKQo
	 bnnUZ6+baDwXihAfVIbDhPjGm871ogtC01xa6ubEFewHgrfT6Q4hO9rZNn3lagcsafQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769452;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=S+xumjpEKcGX9XSLLC/OK+5NcR394gCvLeEsC/ZTCEI=;
	b=mY8BFP4uG8jiuU/x0aHBCqxo+O8znNrvyDRSGRx1XfO/Xqb0yb0YTQKAaAjH+ret635z
	 I2GEmmY0EoHd4gGR/F4Q2dKyud4p141z8rAAoVjasOZlfE7VZjGaRPSughRUkrlJ9aGno
	 rPcPa77uQkD7Jiy4u5YmmIGBQd2mVgVaiL+BpSdau3BRyS3Iw4FVRLTtfkudp6AI7qkos
	 IszAgEk5ajP1V7gqAlPkzGKRdPzCktl7u/69NtzSDqAWNpfIRmVF26apXLWvMUNXegwTw
	 UIe8Bkua9dPCdqTBSxAr/GE3Sy2VK0cPTTR8WGbpL+vov3IIYoJD7gouFbnxAjnGNLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fX264VBx;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C5B606A31A;
	Sun, 20 Dec 2026 12:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5C5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fX264VBx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797769448; x=1798028648;
	bh=S+xumjpEKcGX9XSLLC/OK+5NcR394gCvLeEsC/ZTCEI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fX264VBx/KWvaa3rOC9qr8TXvokzbwji+yPV0kcf4FhuYUNATaC27zgWWF7tuFcFj
	 Csd+3O1wk846t8uqdNJcPEQ8q+cgsXGwzyUewzkQhJGJ8X/jq3AgJehKbVDbYTW4qn
	 PKkPKDrLpGery89dcEVH5JiELldAS91YfBPQob9uZyzASuZGim/tw1DTSjnDE6Q6b0
	 UKhaJOBxuz3YeBBMqdYdwF8eF1Tfl296Bz95CN4VspeDNmKEz3sFV6Ypic8BCVhmIT
	 p/2HJXOUa6Lac+d2SDVHnLYDHeH1EvjFvxEeyacWrTY4llPF+5ta+BsUQiHpVnd7qz
	 MLNmqM8z1VCAw==
Date: Sun, 20 Dec 2026 12:24:04 +0000
To: Matti Vaittinen <mazziesaccount@gmail.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] iio: accel: kx022a: support per-chip ODR mapping and watermark callbacks
Message-ID: <_g6GcnIpCTqvBRFmtg8UiA7C8UnoubPGk2IJa8ndiw4MbJ9PobvDNUuwNj_joxdiA069oewXwMG4v_oFrJs6uxfJQAcP8x_z8em2wes7vkk=@protonmail.com>
In-Reply-To: <6b5117b8-80e5-4bd4-bcd2-0208fc512320@gmail.com>
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com> <20261217-6768-kx022-v1-3-490d0ccd4c57@protonmail.com> <6b5117b8-80e5-4bd4-bcd2-0208fc512320@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 17c11bba500771a064b7a9d074e9670250abf272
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

Hi Matti,

On Friday, December 18th, 2026 at 11:11 AM, Matti Vaittinen <mazziesaccount=
@gmail.com> wrote:

> On 17/12/2026 15:31, Roman Vivchar via B4 Relay wrote:
> > From: Roman Vivchar <rva333@protonmail.com>
> >
> > Prepare driver for supporting other accelerometers that use different
> > output data rate encoding, fewer G-range entries, and a bigger FIFO
> > watermark.
> >
> > Add per-chip ODR register value mapping, FIFO watermark configuration
> > callback to kx022a_chip_info struct and bump stored watermark to u16.
> > Also, add bounds check in the kx022a_reg2scale() function.
> >
> > No functional change for existing chips.
> >
> > Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>=20
> Hi Roman,
>=20
> Thanks a lot for adding the support for kx120-1089! It's great to
> support more ICs which are used in real products :) And what comes to my
> reviews, I have not directly worked with this component, what ever
> information I may have comes from documents and haven't been tested on
> HW by me. Hence, I may miss something, and if you think I write some
> nonsense, please let me know ;)

No worries, this looks fine to me :)

>=20
> > ---
> >   drivers/iio/accel/kionix-kx022a.c | 65 +++++++++++++++++++++++++++++-=
---------
> >   drivers/iio/accel/kionix-kx022a.h |  6 ++++
> >   2 files changed, 55 insertions(+), 16 deletions(-)
> >
> > diff --git a/drivers/iio/accel/kionix-kx022a.c b/drivers/iio/accel/kion=
ix-kx022a.c
> > index a132af87fb5e..870729cfeef0 100644
> > --- a/drivers/iio/accel/kionix-kx022a.c
> > +++ b/drivers/iio/accel/kionix-kx022a.c
> > @@ -296,7 +296,7 @@ struct kx022a_data {
> >   =09 * concurrent accesses.
> >   =09 */
> >   =09struct mutex mutex;
> > -=09u8 watermark;
> > +=09u16 watermark;
> >
> >   =09__le16 *fifo_buffer;
> >
> > @@ -398,6 +398,10 @@ static const unsigned int kx022a_odrs[] =3D {
> >   =095 * MEGA,
> >   };
> >
> > +static const u8 kx022a_odr_regvals[] =3D {
> > +=090x0, 0x1, 0x2, 0x3, 0x4, 0x5, 0x6, 0x7, 0x8,
> > +};
>=20
> nit:
> This slightly bugs me. The kx120-1089 has a full set of ODR selectors,
> from 0 to 11, so simple array, directly indexed by ODR selector should
> work for it as well. I think it keeps things simple. Adding these
> selectors to private data is a bit 'meh' to me.
>=20
> I know the higher ODR modes aren't supported in low-power moder, so we
> should have logic to check the power-mode and decline ODR changes in
> unsupported power-mode, or change the power-mode if high ODR is
> requested. The kx120-1089 supports larger (2048 bytes if I'm not
> mistaken) FIFO as you say. I think it would make sense to support also
> higher data-rates for it, which would require us to ensure the proper
> power-mode being used. In HiRes mode, each sample takes 2 bytes which
> makes 6 bytes for 3 axis. AFAICS the kx120-1089 can thus fit 341
> measurements in a FIFO. Evem with the maximum 1600Hz ODR, this means the
> FIFO needs to be read approximately 5 times / second. It is rather much,
> but might not be impossible, so I suppose supporting this could make
> sense. That'd make it reasonable to provide the full ODR table, and only
> carry information about ODRs which are restricted to "full-power" -mode.

That sounds good. Thankfully high-power mode is a small addition and
seems to work fine on this device.

> >   /*
> >    * range is typically +-2G/4G/8G/16G, distributed over the amount of =
bits.
> >    * The scale table can be calculated using
> > @@ -451,20 +455,40 @@ static int kx022a_read_avail(struct iio_dev *indi=
o_dev,
> >
> >   #define KX022A_DEFAULT_PERIOD_NS (20 * NSEC_PER_MSEC)
> >
> > -static void kx022a_reg2freq(unsigned int val,  int *val1, int *val2)
> > +static int kx022a_reg2freq(struct kx022a_data *data, unsigned int val,
> > +=09=09=09   int *val1, int *val2)
> >   {
> > -=09*val1 =3D kx022a_accel_samp_freq_table[val & KX022A_MASK_ODR][0];
> > -=09*val2 =3D kx022a_accel_samp_freq_table[val & KX022A_MASK_ODR][1];
> > +=09int i;
> > +
> > +=09val &=3D KX022A_MASK_ODR;
> > +
> > +=09for (i =3D 0; i < ARRAY_SIZE(kx022a_accel_samp_freq_table); i++) {
> > +=09=09if (data->chip_info->odr_regvals[i] =3D=3D val) {
> > +=09=09=09*val1 =3D kx022a_accel_samp_freq_table[i][0];
> > +=09=09=09*val2 =3D kx022a_accel_samp_freq_table[i][1];
> > +=09=09=09return 0;
> > +=09=09}
> > +=09}
> > +
> > +=09dev_err(data->dev, "Invalid ODR\n");
> > +=09return -EINVAL;
> >   }
>=20
> Please, see my comment above. I'd like to keep this clean and lean
> direct array indexing by having all kx120 ODRs in the table. I also
> wonder if we should ensure that we pass valid ODR selector already by
> caller. That'll also keep this as a very simple void converter.

With high-power mode it should be gone and the kx022a_reg2freq() is back
to direct lookup (but using platform data for chip-specific table).
=20
> If all the ODRs can't be supported (for power-mode/resolution related
> reasons), then we might either initialize the unavailable ODRs to -1 in
> ODR table, and do direct indexing with check that the ODR is not -1. (We
> need to keep the max ODR index check though, to see we aren't accessing
> out of bounds). Or, we could add a sensor specific odr_check() function,
> which can validate the ODR before calling this one. Such an odr_check()
> could then be the proper place to ensure the correct power-mode for
> requested ODR.

I'm not sure if odr_check() is a good idea. With high-power mode
implemented, it should be simple write to CNTL1 in the __kx022a_write_raw()
function.

Also, since kx120 seems to be the only chip with high ODRs, do you prefer
per-chip field like 'val >=3D data->chip_info->hires_odr_threshold' or
'val >=3D KX120_HIRES_ODR_THRESHOLD'?

Best regards,
Roman
