Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618549;
	b=EvFslu/PWbNqaPCPOpcz9HYEhHmur3k9uV0Wq4poKAq20He+JzQbNMSnU4m+2XEcgPrJ
	 KciZzg1hbCS950ppk3fX0kBge+1n4+s53xT44VUsz9vXuBuNYyVLkFpCZQo8jbp+Q8WRW
	 eBl3mhOFRX630QBBUlEabA8xCxOmD6ufHl0p/VMkJ51b7H2c/OMIXxqkNIASCYTwcmfbc
	 rOGJv5cjCQ/EFXFtzWYr5skePdRkG2956Rb4sqv540ZQqf9Irj1TziXKeabmSVecEB1fX
	 SIj0zn6nLAmfzs/6Jra7pVUcnvgHFbFuIeY3jpFNwE/71LRM4s/hN+lFySgv2U6hEHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618549;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CRHQZMwqmGiqzOayL8pho99wAJdPxNrL8ypZuOso4QY=;
	b=j5yS/O7P3rlbfdQ4O2bzItuMr/G/7OPO9dMObm/ENAxX2ghQR+6huqsEC5SezqL3PsE4
	 FuFiBiIRE6rI0oc4bKY0V4wSIf93OM5rJhbIIWbj+inLP3i2hEcQmnLjACAxmP2I+02pX
	 vRT4aBYzUAHTX5PjVjUGeCAiZLYbMRsq+0IDnKNVngrhZQv97zsv9CcSsRltYH/C1C5Pq
	 zE5XuHmGvq7WpJnvbjeHcGgTGwF8eewXGQewQCoXGEbNZNNbTvgb//dDAwB5U/I/WOr52
	 m19dQmzJUwT9jCHx+o2S4eH88SANRJZ+5u+hJV9NHuO3SsDH1Cnblfs87NXe4XnEqQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5ZL6xOR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43707606A32F;
	Fri, 18 Dec 2026 18:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5ZL6xOR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFACF1F000D9;
	Fri, 18 Dec 2026 18:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618548;
	bh=CRHQZMwqmGiqzOayL8pho99wAJdPxNrL8ypZuOso4QY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E5ZL6xORPcMkPgVV1jGaGQUAlJ4g/LHIkteUKlzVELg1I+AMrlp26OOYxMJyLM+cZ
	 3do0mniL0xvtR7o1FpJz9WPwMPEPwiSZTX7L2qO7qB38TcplM/Jh81wN/eENQ9Ey9y
	 ePUBu/P0dI+4uBm/46EMg3EwsEOhmSRe0tKaHtB9wNc2t9A38QXiYNzaVkNP8+q3lo
	 eSwyqao5nQITQ83qI7+rOky3S/p751vxk4VGvy4UeIVA92nQMqcMlCya156zanzSDZ
	 aDmOxEFNLt44lhK44YzltMTI3TNvzkcEJoH9m70HM+Ex7U/X0eSeMMkYVVXEnbFFFd
	 2GgAOysqIPoFg==
Date: Fri, 18 Dec 2026 18:29:00 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Bough Chen <haibo.chen@nxp.com>
Cc: "yuanfuxie@stu.pku.edu.cn" <yuanfuxie@stu.pku.edu.cn>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, "imx@lists.linux.dev" <imx@lists.linux.dev>,
 "Frank.Li@kernel.org" <Frank.Li@kernel.org>, "linux-iio@vger.kernel.org"
 <linux-iio@vger.kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Subject: Re: [PATCH v3] iio: adc: vf610: fix completion initialization and
 calibration race
Message-ID: <20261218182900.74fefebe@jic23-hlaptop>
In-Reply-To: <AS8PR04MB8820C7BA8150B1ED9B7346AD90502@AS8PR04MB8820.eurprd04.prod.outlook.com>
References: <20261213-b188-v2-v3-1-1a1887f93b3e@stu.pku.edu.cn>
	<sashiko-outbox-266431@kernel.org>
	<AS8PR04MB8820C7BA8150B1ED9B7346AD90502@AS8PR04MB8820.eurprd04.prod.outlook.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 07:24:21 +0000
Bough Chen <haibo.chen@nxp.com> wrote:

> > -----Original Message-----
> > From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
> > Sent: Sunday, December 13, 2026 4:33 PM
> > To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> > Cc: imx@lists.linux.dev; Frank.Li@kernel.org
> > Subject: Re: [PATCH v3] iio: adc: vf610: fix completion initialization =
and
> > calibration race
> >=20
> > Thank you for your contribution! Sashiko AI review found 2 potential is=
sues to
> > consider:
> > - [Medium] iio: adc: vf610: vf610_adc_calibration() reads ADC_HS instead
> >   of ADC_R0
> > - [Low] iio: adc: vf610: commit message misstates prior
> >   reinit_completion() call
> > --
> >=20
> > commit 457c8e4844dbd21e0001db247f00114f4d6b71e4
> > Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> >=20
> > iio: adc: vf610: fix completion initialization and calibration race
> >=20
> > This commit moves init_completion() before devm_request_irq() in
> > vf610_adc_probe() and disables the ADC interrupt, reads the status regi=
ster,
> > calls synchronize_irq(), and reinitializes the completion before starti=
ng
> > calibration in vf610_adc_calibration().
> >  =20
> > > vf610_adc_probe() requests the interrupt before init_completion(), and
> > > vf610_adc_calibration() reinitializes the completion without quiescing
> > > the interrupt, so a stale interrupt can complete the calibration wait
> > > early. =20
> >=20
> > [Severity: Low]
> > Is this description of vf610_adc_calibration() accurate?
> >=20
> > Before this patch, vf610_adc_calibration() did not call reinit_completi=
on();
> > info->completion was only initialized once in vf610_adc_probe().  The m=
essage
> > also states that pending status is cleared, which reading VF610_REG_ADC=
_HS
> > below does not do.
> >  =20
> > > diff --git a/drivers/iio/adc/vf610_adc.c b/drivers/iio/adc/vf610_adc.c
> > > index bcbeb482e7142..1249a8ecc1edb 100644
> > > --- a/drivers/iio/adc/vf610_adc.c
> > > +++ b/drivers/iio/adc/vf610_adc.c =20
> >=20
> > [ ... ]
> >  =20
> > > @@ -302,6 +303,16 @@ static void vf610_adc_calibration(struct vf610_a=
dc =20
> > *info) =20
> > >  	if (!info->adc_feature.calibration)
> > >  		return;
> > >
> > > +	/*
> > > +	 * Disable the interrupt and clear any pending conversion before
> > > +	 * reinitializing the completion, so a stale interrupt cannot
> > > +	 * complete the calibration wait early.
> > > +	 */
> > > +	writel(VF610_ADC_CONV_DISABLE, info->regs + VF610_REG_ADC_HC0);
> > > +	readl(info->regs + VF610_REG_ADC_HS);
> > > +	synchronize_irq(info->irq);
> > > +	reinit_completion(&info->completion);
> > > +
> > >  	/* enable calibration interrupt */
> > >  	hc_cfg =3D VF610_ADC_AIEN | VF610_ADC_CONV_DISABLE;
> > >  	writel(hc_cfg, info->regs + VF610_REG_ADC_HC0); =20
> >=20
> > [Severity: Medium]
> > Does reading VF610_REG_ADC_HS actually clear a pending conversion
> > interrupt?
> >=20
> > On VF610/i.MX6SX/i.MX6UL, VF610_REG_ADC_HS is a read-only status regist=
er;
> > clearing VF610_ADC_HS_COCO0 requires reading VF610_REG_ADC_R0, as
> > vf610_adc_isr() -> vf610_adc_read_data() does.
> >=20
> > Because the ADC interrupt is level-triggered high, a stale COCO0 flag l=
eft
> > latched from before calibration will immediately assert the IRQ when
> > VF610_ADC_AIEN is re-enabled in VF610_REG_ADC_HC0, completing
> > info->completion before calibration starts.
> >=20
> > Reading VF610_REG_ADC_R0 instead of VF610_REG_ADC_HS would both clear
> > any latched COCO0 flag and flush the VF610_REG_ADC_HC0 write. =20
>=20
> Hi Yuanfu,
>=20
> I prefer to use the V1 patch here:=20
> initialize the completion before requesting the IRQ, and leave the calibr=
ation path unchanged.=20
>=20
> The QEMU test demonstrates the initialization bug under an injected early=
 IRQ, but it does not=20
> establish that a real VF610 can raise that IRQ during normal probe.=20
> Please make that distinction clear in the commit message.
>=20
> If a real boot or firmware handoff path can leave the ADC interrupt pendi=
ng, I'd address that in=20
> a separate patch.=20
>=20
> Andy, Jonathan,  what's your opinion?=20

Definitely marginal on whether these are fixes or suitable for backporting.
They are (mostly) sensible improvements / hardening of the drivers.

>=20
> One detail for that follow-up: VFxxx RM =C2=A78.2.7.3 says that :
> "A COCOn bit is cleared when the respective ADC_HCn is written or when th=
e respective ADC_Rn is read."
>=20
> Regards
> Haibo Chen
>=20
> >=20
> > --
> > Sashiko AI
> > review =C2=B7 https://eur01.safelinks.protection.outlook.com/?url=3Dhtt=
ps%3A%2F%2F
> > sashiko.dev%2F%23%2Fpatchset%2F20261213-b188-v2-v3-1-
> > 1a1887f93b3e%40stu.pku.edu.cn%3Fpart%3D1&data=3D05%7C02%7Chaibo.chen
> > %40nxp.com%7Cccfe436f96b749912efa08df58f3cebc%7C686ea1d3bc2b4c6fa92
> > cd99c5c301635%7C0%7C0%7C639327476308289657%7CUnknown%7CTWFpbG
> > Zsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsI
> > kFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3D24VNYI%2BS6Dd
> > EOJ0pL%2FKR5%2Bri%2BqRwyAuC%2BMigfG63HVk%3D&reserved=3D0 =20
>=20

