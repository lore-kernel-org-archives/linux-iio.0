Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865868;
	b=0RXUVNm95eBOLWnzkpBgLgc1VrbpF+zXfn1vSbfEE/oHikVP9Lvbd++qXigKmiSosBph
	 dT0xodSpzi2W/oE5ri7QtnbNSjoVb2H5veKGP9UlzKabo1f2d83+IpM48rVgaR2uajBzG
	 5JUbaeV7g1ljY+Ob8W1to/K/V1zjazE2h5YCpwqJaWcSro59l4M6YA7wVy/36sK6vMn7a
	 IuajYx88W+2Q84rKiFQQvMMfj/FfRbU8pS6vRwSaEtE4tH0SMNUx4QW6BPjGJQNv2uNIc
	 JkHyy0SkyKD95im2AhoZTnPrgJUclzPEUaHvmdbEtRutgr6pJEg2Nl2m2cCnNmW4MCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865868;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VGkV9csR1lH6RAEcjPciB5ULV56r5sjomf7mINb2SG4=;
	b=5SZ660stPbd0J5uVN0WiBQlvCp8BKGREKN+3H7bj35ThBPjK4GNGLno+mmiXW0Q308mq
	 0HqvcUx3heyBmbuKG/viMT07Skws+NqcRBlAm4xrKBVadoLQUhI6QA9i64xVdSoAgMqST
	 awAyk1cgu+a62gi0tJpHljWRg0tcdABntwiX3pO7TjSGJbxsJUbYJaO4ebn8UoCnFGkpz
	 4kiui6oDIimhflRkJrHU2cWlA0N2BSKz4WZR5sq8JqVZsRAOOdA8NLPX+tMjvUPiwIhDf
	 oYrmtuZwmQsE4R3xhNy2QOd3uELPvAVDyZhcjr7toB8rZl5+XnRfTN1160GJ8Vf82/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PheEDVK6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE71606A31A;
	Thu, 10 Dec 2026 01:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PheEDVK6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E4F1F0092B;
	Thu, 10 Dec 2026 01:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796865868;
	bh=VGkV9csR1lH6RAEcjPciB5ULV56r5sjomf7mINb2SG4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PheEDVK6Xxp7ec+0Yf99BVNEJdgZbUyCnSQMIbTEt6ytjaBn2BM5KfHJ/at9s7OyD
	 DpzWOnxAFWsQn9rHGuWgL6a/6Jj9D1cEGF5StAaZBtxH6hOT5p8xMOJzMACryinjhg
	 EzZobW2NRyZMs2URpe5H6Rh3LrBv30QB6kIR/NRnkNJvMCDYWJidiSCC6ULWfzt9TA
	 +8nVcb3z+syqkMLqGv5Vi6Yce1kzWJzp9O/jZaVOlJMM76W2xoK4q9sk0YW61j3lNJ
	 9Mlp7NSB8m8pKx2mIIovyf0WUhYnJn7zy7rH6yQRQjaeprs1IUaQbODF0RYQqBo/ie
	 n2IVEgWYJigJQ==
Date: Thu, 10 Dec 2026 01:24:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: "Mahapatra, Amit Kumar" <amit.kumar-mahapatra@amd.com>
Cc: "Simek, Michal" <michal.simek@amd.com>, "Potthuri, Sai Krishna"
 <sai.krishna.potthuri@amd.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "linux-iio@vger.kernel.org"
 <linux-iio@vger.kernel.org>, "devicetree@vger.kernel.org"
 <devicetree@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "amitrkcian2002@gmail.com"
 <amitrkcian2002@gmail.com>
Subject: Re: [PATCH 4/6] iio: adc: versal-sysmon: add over-temperature alarm
 events
Message-ID: <20261210012419.5973e72e@jic23-hlaptop>
In-Reply-To: <DS7PR12MB9503CFDD92326455EBC0F98EDC552@DS7PR12MB9503.namprd12.prod.outlook.com>
References: <20261102122112.1723130-1-amit.kumar-mahapatra@amd.com>
	<20261102122112.1723130-5-amit.kumar-mahapatra@amd.com>
	<20261107234323.0aef5ae0@jic23-hlaptop>
	<DS7PR12MB950372357A9D1D0FCE0F6E01DC7C2@DS7PR12MB9503.namprd12.prod.outlook.com>
	<DS7PR12MB9503CFDD92326455EBC0F98EDC552@DS7PR12MB9503.namprd12.prod.outlook.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Wed, 9 Dec 2026 09:26:54 +0000
"Mahapatra, Amit Kumar" <amit.kumar-mahapatra@amd.com> wrote:

> AMD General
>=20
> Hello Jonathan,
>=20
> > -----Original Message-----
> > From: Mahapatra, Amit Kumar
> > Sent: Monday, November 16, 2026 11:13 AM
> > To: 'Jonathan Cameron' <jic23@kernel.org>
> > Cc: Simek, Michal <michal.simek@amd.com>; Potthuri, Sai Krishna
> > <sai.krishna.potthuri@amd.com>; David Lechner <dlechner@baylibre.com>; =
Nuno
> > S=C3=A1 <nuno.sa@analog.com>; Andy Shevchenko <andy@kernel.org>; Rob He=
rring
> > <robh@kernel.org>; Krzysztof Kozlowski <krzk+dt@kernel.org>; Conor Dool=
ey
> > <conor+dt@kernel.org>; linux-iio@vger.kernel.org; devicetree@vger.kerne=
l.org;
> > linux-arm-kernel@lists.infradead.org; linux-kernel@vger.kernel.org;
> > amitrkcian2002@gmail.com
> > Subject: RE: [PATCH 4/6] iio: adc: versal-sysmon: add over-temperature =
alarm
> > events
> >
> > Hello Jonathan,
> > =20
> > > -----Original Message-----
> > > From: Jonathan Cameron <jic23@kernel.org>
> > > Sent: Sunday, November 8, 2026 5:13 AM
> > > To: Mahapatra, Amit Kumar <amit.kumar-mahapatra@amd.com>
> > > Cc: Simek, Michal <michal.simek@amd.com>; Potthuri, Sai Krishna
> > > <sai.krishna.potthuri@amd.com>; David Lechner <dlechner@baylibre.com>;
> > > Nuno S=C3=A1 <nuno.sa@analog.com>; Andy Shevchenko <andy@kernel.org>;=
 Rob
> > > Herring <robh@kernel.org>; Krzysztof Kozlowski <krzk+dt@kernel.org>;
> > > Conor Dooley <conor+dt@kernel.org>; linux-iio@vger.kernel.org;
> > > devicetree@vger.kernel.org; linux-arm-kernel@lists.infradead.org;
> > > linux-kernel@vger.kernel.org; amitrkcian2002@gmail.com
> > > Subject: Re: [PATCH 4/6] iio: adc: versal-sysmon: add over-temperature
> > > alarm events
> > >
> > > On Mon, 2 Nov 2026 17:51:10 +0530
> > > Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com> wrote:
> > > =20
> > > > The SysMon has two independent temperature comparators. The driver
> > > > exposes only DEVICE_TEMP on interrupt bit 9; the over-temperature
> > > > alarm on bit 8, with its own threshold pair at OT_TEMP_TH_LOWER and
> > > > OT_TEMP_TH_UPPER, is not reported to userspace at all.
> > > >
> > > > The two are structurally identical: an upper threshold, a lower
> > > > threshold acting as the hysteresis floor, and a hysteresis mode bit
> > > > in ALARM_CONFIG, bit 0 for OT and bit 1 for DEVICE_TEMP. Per AM006
> > > > the over-temperature shutdown response is a PMC function configured
> > > > at design time, so the kernel's role here is threshold configuration
> > > > and notification rather than acting on the alarm.
> > > >
> > > > IIO identifies an event by channel, type and direction, and both
> > > > comparators are rising thresholds on the same aggregate temperature,
> > > > so they cannot share a channel. Add an event-only channel labelled =
"ot"
> > > > carrying the OT thresholds. =20
> > >
> > > So the reason we don't normally do multiple threshold levels is they
> > > have minimal use for an IIO interface - as you've discovered they've
> > > reported the same on the events interface.
> > >
> > > If this wasn't an existing driver, the support of this is something
> > > that would strongly push in favour of an hwmon driver where the
> > > concept of warn and critical thresholds exists.  That's there precise=
ly because the =20
> > critical is often wired to a pmic or similar. =20
> > >
> > > However, that isn't normally a problem even in an IIO driver because
> > > that threshold should be a design time concern with the
> > > limits coming from firmware.   So why is this even settable by
> > > userspace? Feels like an interface to create the bad type of smoke.
> > > =20
> > On Versal the split is slightly different. Per the SysMon architecture =
manual (AM006),
> > only the response to the OT alarm is a design-time setting, with a syst=
em reset as
> > the default. The OT thresholds themselves are described as user-defined=
, and the
> > manual says alarm thresholds may be modified through the register map o=
nce the
> > design has defined the channels.
> > That said, I agree Linux userspace should not be able to move the shutd=
own point.
> > What we do want is for the user to be aware of the OT
> > temperature: to be able to read the threshold at which the device will =
shut down, and
> > to be notified when the alarm fires. Today that information is not visi=
ble from Linux at
> > all.
> > Would a read-only version be acceptable? The driver would not touch the=
 OT
> > configuration at all. Userspace could read the OT threshold and hystere=
sis currently
> > programmed, and optionally enable notification of the alarm, while writ=
es to the value
> > and hysteresis would be rejected with -EPERM. Since event attributes ar=
e always
> > created writable, those files would still show as 0644. =20
>=20
> Gentle ping on the over-temperature question above.
>=20
> To summarize the proposal: the driver would never write the OT configurat=
ion.
> Userspace could read the OT threshold and hysteresis programmed by the
> design, and enable notification when the alarm fires, while writes to the=
 value
> and hysteresis would be rejected with -EPERM.
>=20
> Would that be acceptable, or would you prefer the OT limit to be exposed
> some other way?

I don't have a good answer for this unfortunately.  The particular componen=
t should
perhaps have just been exposed via hwmon in the first place  given this req=
uirement.

Ah well, too late now.

Ok. Read only event parameters.  You'll need to make sure to add some
device specific docs for this though.  I'd also like some comments in the c=
ode
that indicate this is unusual and why you have done it this way. Hopefully =
that
will be enough to make people come ask on the list if they have similar req=
uirements.

Jonathan


>=20
> Regards,
> Amit
> > =20
> > > We have a few times discussed how we would perhaps add another layer
> > > of indexing to events, but it is hard given the the compact event
> > > codes and I'm not sure I'm seeing a usecase that justifies that compl=
exity here. =20
> >
> > Agreed, I'm not asking for that. =20
> > >
> > > I also can't work out where your new channel turns up. What does the
> > > userspace ABI look like for this and the existing event controls? =20
> >
> > The existing DEVICE_TEMP alarm is on channel 0:
> >   events/in_temp0_thresh_rising_en
> >   events/in_temp0_thresh_rising_value
> >   events/in_temp0_thresh_rising_hysteresis
> > The OT channel adds:
> >   in_tempN_label                         ("ot")
> >   events/in_tempN_thresh_rising_en
> >   events/in_tempN_thresh_rising_value
> >   events/in_tempN_thresh_rising_hysteresis =20
> > >
> > > Thanks,
> > >
> > > Jonathan
> > >
> > > =20
> > > >
> > > > The channel is appended after the device tree derived channels
> > > > because io-channels phandle arguments are raw array positions, and
> > > > placing it earlier would silently repoint existing consumers. It is
> > > > created only when the device has an interrupt, as without one it
> > > > would carry no events.
> > > >
> > > > Signed-off-by: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>
> > > > =20
> > > W =20
> > > > @@ -880,6 +932,9 @@ static int sysmon_parse_fw(struct iio_dev
> > > > *indio_dev, struct device *dev, int ir
> > > >
> > > >   num_static =3D ARRAY_SIZE(temp_channels);
> > > >   num_chan =3D size_add(num_temp, size_add(num_static, num_supply));
> > > > + /* The over-temperature channel exists only when events do */
> > > > + if (irq > 0)
> > > > +         num_chan =3D size_add(num_chan, 1);
> > > >   sysmon_channels =3D devm_kcalloc(dev, num_chan, =20
> > > sizeof(*sysmon_channels), GFP_KERNEL); =20
> > > >   if (!sysmon_channels)
> > > >           return -ENOMEM;
> > > > @@ -960,6 +1015,25 @@ static int sysmon_parse_fw(struct iio_dev
> > > > *indio_dev, =20
> > > struct device *dev, int ir =20
> > > >           };
> > > >   }
> > > >
> > > > + /*
> > > > +  * Over-temperature alarm. The OT comparator watches the same
> > > > +  * aggregate temperature as channel 0 but against its own thresho=
ld
> > > > +  * pair, and IIO cannot express two rising thresholds on one chan=
nel.
> > > > +  * It has no reading of its own, so only event attributes and a l=
abel
> > > > +  * are exposed. Appended last, because io-channels phandle argume=
nts
> > > > +  * are raw array positions and inserting it earlier would silently
> > > > +  * repoint every existing consumer.
> > > > +  */
> > > > + if (irq > 0)
> > > > +         sysmon_channels[idx++] =3D (struct iio_chan_spec) {
> > > > +                 .type =3D IIO_TEMP,
> > > > +                 .indexed =3D 1, =20
> > >
> > > indexed without an index? I'm not even sure what this turns up as.
> > > There are already 4 indexed temperature channels so why isn't this
> > > just landing on the index 0 one? =20
> > The index is assigned afterwards by the per-type numbering loop at the =
end of
> > sysmon_parse_fw(), which numbers all temperature channels in array orde=
r. The OT
> > channel comes after the four static and any satellite temperature chann=
els, so N is 4
> > plus the number of satellite channels in DT (in_temp4 on a board with n=
one).
> >
> > It can't share index 0, because IIO identifies an event by channel, typ=
e and direction,
> > and both comparators are rising thresholds on the same temperature, so =
the two
> > alarms would be indistinguishable.
> >
> >
> > Regards,
> > Amit =20
> > > =20
> > > > +                 .address =3D SYSMON_OT_TH_UP,
> > > > +                 .event_spec =3D sysmon_temp_events,
> > > > +                 .num_event_specs =3D ARRAY_SIZE(sysmon_temp_event=
s),
> > > > +                 .datasheet_name =3D "ot",
> > > > +         };
> > > > + =20
>=20

