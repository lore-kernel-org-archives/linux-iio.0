Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774224;
	b=c4K8+jUMwB+tHgzugAH8SIrZWJWSesr28sUqIN0opKy39TTWs9B1yh6sb9iTatSA6VQg
	 xEJtEVODIx5yBLPP0IXHOK1yZiSb38h4EMkUOoud5VeSu4mKG6+9zfh0+Vbj47m4igCLz
	 DNJ3p/0BbXWR5i9m6SQFH51ciSLEGSYhfEoZez0CMiUw3SZzFmjNVWvlY3j4LqsBqz7qy
	 Y/o7mvfvCRX1tnsUOqKe20tcs1w/Ibd0TygssQO01R5n/0ldjn0Zx9UgbYqtWoQRLwtuq
	 NmFyydm4GTZcwj2YWXRlCmLI/3/q0NuEcjLOHmtZQvBzJVZKfF7I4FnNV+T31hz6ecw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774224;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cuGdKsmSP/pPWMp1OUDbv7dtmFRRUWXz0cy9IEYaQvA=;
	b=0hiGq3ILMT+Y9gO/znbUCWxeVonIAjp80OtaLHa2NLVlhoPPVQwNSHlMRC055QXnUiNA
	 /3C03W76IGryI25V+llt2YKnRjlnO2XFjPVcaPctyMUwzXTeddpt8Qo8CC5G25r56OAbx
	 a7T+wjpaJK/mvcAY6WwYythQNbgb4Bt2R7upe1IKr0syPwGWgNLSpRprF5IvLokWAH8Yl
	 8E0kj5NoKPUhTNsSdTnfPHv8yGdcjHDgk/5QLxGvCDgvN1imQWBKDoAWh4zwhGYgCTyHF
	 ynr5z2YdQb0XeCmYz44KH0IQ13RfwgT2srdHFk34pwnF7VN1/D25StLeToCEAF6CB+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dH7OV52S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D781C606A31A;
	Sun, 20 Dec 2026 13:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dH7OV52S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEBDD1F000D9;
	Sun, 20 Dec 2026 13:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774223;
	bh=cuGdKsmSP/pPWMp1OUDbv7dtmFRRUWXz0cy9IEYaQvA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dH7OV52SMPmnVXDK92lDtfpl4Y9bfxTgI9HVdn7gKXHCne+rU+rGcGmWtHv2hTNyO
	 p51g26lNy1XE915CnUlpKFnj/PBGuYrLtpDqagrhNVyPkmQf1a/eWJYN3AyHtyu5Sf
	 idb1yWge1+TYCWzz8G7qhukxxv60AEZASxM6ZXpnWwZhuiP94Vo/P0EA+EFNaB/5j2
	 9XAYgBCZT2Gtqd4yCxbwXrjGhfQ5C2u9P+31SiOz814+xpgFr+6hISpVuwiqSRCMnX
	 i4/SEiWT0DOPfYLTuO2W5IPuC4nQ5n8G2SzznDTToGrWXYvxDT0ILL7QFruPifWru7
	 OHPR3kAR6aBng==
Date: Sun, 20 Dec 2026 13:43:34 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Viral Patel <viral8854@gmail.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>, Victor
 Chernyakin <chernyakin.victor.j@outlook.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: magnetometer: add Infineon TLE493D-W2B6
 driver
Message-ID: <20261220134334.678aa51e@jic23-hlaptop>
In-Reply-To: <20261220124342.1c1c4287@jic23-hlaptop>
References: <20261205-tle493d-v3-0-19fc44f81339@gmail.com>
	<20261205-tle493d-v3-2-19fc44f81339@gmail.com>
	<20261206235153.6fa0be86@jic23-hlaptop>
	<CAFkCdFz6-X9zJdpj0KtjbDL0HBDkx2A13iOy7-m3ZfB4eynYFw@mail.gmail.com>
	<20261220124342.1c1c4287@jic23-hlaptop>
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

On Sun, 20 Dec 2026 12:43:42 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> On Sun, 20 Dec 2026 10:20:28 +0530
> Viral Patel <viral8854@gmail.com> wrote:
>=20
> > On Sun, 6 Dec 2026 23:51:53 +0000, Jonathan Cameron wrote: =20
> > > Please take a look and reply here with a brief answer to each one so =
that
> > > we have it for the record.   =20
> >=20
> > Thanks Jonathan. Brief answers to the four Sashiko points:
> >=20
> > 1. [High] The broadcast reset in probe resets sibling sensors.
> >    Valid. The user manual (section on reset) recommends the reset
> >    sequence after each power-up before configuring the sensor, as spikes
> >    during power-up can leave it in a wrong state, so probe sends it.
> >    But the 0xff/0x00 frames are not addressed, so with more than one
> >    TLE493D on a bus (up to four with the A0-A3 variants) probing one
> >    puts the others back to their reset configuration. A single sensor
> >    per bus is not affected, and that is the only setup I can test. I
> >    plan to handle it in a follow-up together with power-loss recovery:
> >    when a measurement times out, re-init the sensor instead of failing
> >    until a rebind, which also covers a sibling that was reset. =20
>=20
> I'd be tempted to not cover this one unless we have real platforms.
> It might be possible to check for sibling sensors and just skip the reset
> with a suitable warning message if that occurs. Maybe even add some track=
ing
> to the driver so it resets only once for each bus.
>=20
> >=20
> > 2. [Medium] No I2C bus lock across the reset frames.
> >    Valid. Fixed in v4: the four frames are sent with __i2c_smbus_xfer()
> >    while holding the I2C_LOCK_SEGMENT lock.
> >=20
> > 3. [Medium] A torn read is possible with clock stretching disabled.
> >    Valid in principle. The driver waits out the typical conversion time
> >    and then polls Diag, but a conversion that finishes during the 7-byte
> >    read can mix old and new bytes, and the single parity bit only
> >    catches some of them. The fix is to read the data once more after
> >    Diag shows the new frame. I would like to do that as a follow-up once
> >    I can test on hardware again, unless you would prefer it in this
> >    series. =20
>=20
> If you aren't seeing this in practice with some long runs of data capture
> (24 ours or so) then maybe just treat it as a corner case that should nev=
er
> happen?
>=20
> >=20
> > 4. [Medium] No power-up delay after enabling vdd.
> >    Valid. On my board vdd is always on, so I did not hit it. I will add
> >    a delay based on the datasheet's power-up time in the same follow-up=
. =20

I'm not sure if leaving this one for now is a good idea.
However, I did a little datasheet diving.  Looks like there is a constraint
on the power up ramp, of 10usecs, but nothing to say when the device becomes
active after voltage is reached. The ramp is the regulator drivers problem
not the consumers.  If you managed to find a time until device is powered up
post rails reaching desired voltage, then point me to it!

Jonathan


>=20
> Thanks,
>=20
> Jonathan
>=20
> >=20
> > v4 has Andy's changes and the fix for point 2.
> >=20
> > Thanks,
> > Viral
> >=20
> > On Mon, Dec 7, 2026 at 5:21=E2=80=AFAM Jonathan Cameron <jic23@kernel.o=
rg> wrote: =20
> > >
> > > On Sat, 05 Dec 2026 12:51:25 +0530
> > > Viral Patel <viral8854@gmail.com> wrote:
> > >   =20
> > > > Add a driver for a 3-axis Hall effect magnetometer with 12-bit
> > > > resolution and a built-in temperature sensor. Communication is via =
I2C.
> > > >
> > > > The driver runs the sensor in master-controlled mode. As /INT is
> > > > combined with the SCL pin, the interrupt and clock stretching are
> > > > turned off.
> > > >
> > > > Communication uses raw I2C transfers rather than regmap. Once the PR
> > > > bit has been set, a plain read always begins at register 0x00, and =
the
> > > > register address byte of a write also carries trigger bits.
> > > >
> > > > Channel data can be read through sysfs and through a triggered buff=
er.
> > > >
> > > > Datasheet: https://www.infineon.com/assets/row/public/documents/30/=
49/infineon-tle493d-w2b6-datasheet-en.pdf
> > > > Datasheet: https://www.infineon.com/gated/infineon-tle493d-w2b6-use=
rmanual-en_dc6d4e62-cde1-4d4b-87bb-c3368e25e35c
> > > > Signed-off-by: Viral Patel <viral8854@gmail.com>   =20
> > >
> > > https://sashiko.dev/#/patchset/20261205-tle493d-v3-0-19fc44f81339%40g=
mail.com
> > >
> > > Some interesting comments.  Not sure there is much we can do about al=
l of them
> > > though given the unusual nature of this device!
> > >
> > > Please take a look and reply here with a brief answer to each one so =
that
> > > we have it for the record.
> > >
> > > Looked good to me btw, so with those minor tweaks Andy asked for v4 s=
hould
> > > be ready to merge.
> > >
> > > Thanks,
> > >
> > > Jonathan   =20
> >=20
> >=20
> >  =20
>=20
>=20

