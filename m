Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795968544;
	b=BkW8elI9zaTBrTY4IWQxr4FOinbQafBkIeCPIPsdYuvJnK1JuhWXeod6m6qYaOms/wfW
	 8TSGh7PIqGDnzQ14V1+fIWHVP+se0ds7TgAVEmZ7AtmbJalrz5nxnDK2B25wA3Gw0FIDM
	 +rH0Cy9/os+IznnMuPRyojQkRuXdC1j9OcjvCzEBT/lGi7MGqglWLN5SqfPfzAiikln8j
	 maTOuG1cthpxvb55qTTqQM/U1DSvgyhTnWHSzLs/kZiJqHaxNN1nKzQGhb0JTi7+56yLW
	 yfo97xCzoONK6yXKRsNFUik5JM+OJS9Ao7wVqRV4yuVtfhfoHrAfFfpsdQ3ymdqmxWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795968544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
	b=y8U03a2JugXlb17gSLM/cOCUUWp6OCXq0dN+u89XVdlkQWvHoPia9M6/4CyALb1fCJGy
	 a+BZmcN4iJPQfIaKBmPnE1x6KCtyxzT2qslfhyvPNj72NE2u+QPAB+ljaRAkkRvXrCrPF
	 qfwxU8GRswgsqeUuqsnBsy+/47kcdurmdI5LXTaPWvFtzAVmRTERSd5g1njVa29i/LVW8
	 0KBpawpATYuZ7aD7p2jka8ch4vcv+YsXsjRMZXdDvisoJpSROh1MOs8P46VSV0kydMV35
	 zbPyp2d8Y+7y5Dn7uj/caVZpefA6cibWwxVfe1fSkLMGpHTVes6LLr680R6T5M8l8ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjWLwcR3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C74606A32E
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 16:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C74606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjWLwcR3
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386ab9ab619so14115783eec.1
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 08:09:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795968543; cv=none;
        d=google.com; s=arc-20260327;
        b=UG2xhLRjAfqwmyiIPVw/2hGxcVS6IRysD9A1OvFNT7BqSsKdymEWErVXBvYYUro+oK
         +flhPKwHkOQaldvnwyBE29GPIQArtfJ1lmeYX87tirVVAmLK3A8u7lJKFpyOWuD6ncU6
         8viXsDy8lvcvXk9rTeed0Vh6VOKMGu1tyZR5dalE+2pXWgwh4yj3Mnws21+/v0fo8W2J
         Xbt3LnGYIbne8Gc7Jx8LCj09xQ9OlCAuKgaE+/bGRRR+0TPj4Y8zVIszlTl65Rh9YbWK
         o2q7A1AQzGo7U9SYVUloItbS+6H2Qrm3Z8dOoKiQP6TWK3X+rzaM0ncDGgBdk/NjdIz1
         RjBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        fh=3nLHqFXNRPce7o16jtQ3JexwXCGxXtx/tgtBh0gVBgk=;
        b=MJQxMiealGQDfuVR4RzcSV46+Uvbh3N326DAGyJqeWldQ+54OTth1Pdkj2nCYxPs5M
         PvzhrFpcpdh7NfGTgiWyTutB5TGt56x5hlO+M4fmU7eq7H5qLNFrCWXPzDgSP0Jsh8dB
         g+kKFgsEjzskvdX/YRg7wr5S57o4bikg0ESdPrrZJsSmUxrXFgxkSbNISx7dTdj+lKCx
         vzatvtfNu5X4pspSwNV5tDSmdR4NS9XRbkjBqzIf+0MoBHvP6z1m7XYt3FRx4+chUjUR
         mWuTa3AyOLbyai82PjpzCqwVb3cs/qjMlMEJ5MWO56sMdzEyFM0JCT9v7bcMXQ2k8ons
         woRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795968543; x=1796573343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        b=gjWLwcR3ERFp83D83Ka99hxva+c+nqh357oy8nmC9Ysg6QgLHLv32zn+zCnesa7zWl
         WDJXTKiAvRGwnVQsEqnl5oL3qyQa7bTGyx+3wSZ7JgueURAJ0GGjITjDdToUQcdwFupV
         gLcKxd9Fk57sZzoF0fU5IiWOq7beAmYbNNPK5sXzOpgcMH/BBthuAHoFWVwCMUzDqQ5+
         rruAj0/lvbt3f7nktiYJFqyqnn+SOxncaZ4ylqQ+pD/B8xuv/tmcf1nwSEdLuodo4eQq
         MrBAdc5x+T95rSKBD3+gV915wRHHsGUeRZVhvSRjOg5SntviG6uvk7onQMX8zY8nYvia
         0jkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795968543; x=1796573343;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OoL7O9Il+RiNeowDNZgZE1LBVnL/P8pLdCmwQkMMG4E=;
        b=wwsyDejyg/ndIGqUV1ydR959t/Wi5zdzClqbVqwTvYe1hFHMEGDfowbRl0zFhnF/Xt
         u0KkS8m2jMYWYMtQVUR+iKMpRRoA5bSiUGqgVOSlskLVIgCfsI/ES245VNPwq9ucIrJD
         sz0xm3auoc3CaRdzRNyG4NgJPOjdw7WEFriyCtZcefXksd8pX1joF39cSuEgqRi4wGxI
         oWhxM6Oqn/xD34ZpOcxE9S8FEM1A4f1RF6P4gp0GDEFkrCDoFhscu/VxWw3gxhekglqY
         fuBfN66GjtYtG10rCRjTovhNelfMjE+76AiuWH+1v9XQI8BYyeapBq0P3PpxodeX3889
         laFA==
X-Forwarded-Encrypted: i=1; AL+hErFOPeKpEoQXLavlzqbjO7yXHCcgwxyHZZjK4OzGEsDAAsyHCNHy3g5rfJNmvvuaTAKy37tIRI6G6D4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TPMwKS0dK20JpOJSYhc6acJDzuhsU1IYsiXpUWGATZVILJzS1
	682yGjzFsp02mxh16jkTe8bODnAMzZgpwxyN5FB47BcvvchJcasvGVWDrq9bGUbtHmx9BLhVyw+
	rJWmV+p0pX1guV4MOqpAh2DhYQNhyLco=
X-Gm-Gg: AZFdTZcnwvFVK21GHFAn0pfqDy0uGfSIkpGUrnqrxoSLmW06AgNnLCFBogO6UEST1vY
	EpmXKkipYoDgidPF9UVrEvS2gu20piL2Gj+Oe76g13+rvyd7AZTLhPxk6JphZANKLcy0QgjZfvo
	2xVa+Z+KvaeNjNdLdafjrqN86lDcSrWztGGbBkYT4b3ld7mNx09Vy2nOFKnzat/0N+2/5COy3xN
	KQ7VFbhgJTneuA73WHNPEuzC5Fh5Qt0R9v7BOZIKi7MNO4tQGg6ASBlRER5XZtCY55pOCaoog+o
	FdHplx0/Gr9LS3FW8U+P7mK3k6tXVDng8uisL1eoszUoCIuubQnw3+iyUpo0e9X9KITIX7qO7Qf
	3P+9z8YM0OMAqLh235csAsLIhv9HEckOuuzRQrQGQGL2wDdwd7QF8bZtHo9lBnDWiJeN4wimFlB
	iU9ZllwQ26WOaTU7zliCVAmPe0vOzhSs1C0r5SyGeixLVvBQFhpKY=
X-Received: by 2002:a05:7300:ce0f:b0:386:b827:de97 with SMTP id
 5a478bee46e88-386b827e2ffmr21003796eec.34.1795968543013; Sun, 29 Nov 2026
 08:09:03 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123150725.212836-1-clamor95@gmail.com> <20261123150725.212836-4-clamor95@gmail.com>
 <awSNc2piI26LgyAU@ashevche-desk.local> <CAPVz0n2yBtFh-TJ13cH8WXtiyzR3tOrbhACyq8MThi_6+7DOYg@mail.gmail.com>
 <awSaBqLabqZ68ak9@ashevche-desk.local>
In-Reply-To: <awSaBqLabqZ68ak9@ashevche-desk.local>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 18:08:51 +0200
X-Gm-Features: Aa3M54qQxLNyiUuYcJAkCNBdXDp23_HAoK0G6LAOhmUfEPNEQ4qx9r6VjUTt1OI
Message-ID: <CAPVz0n3VPNaVmvxZCdTA_CO=fb6Kng-=F5dSWTjS=H_-755M5A@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] iio: adc: Add support for MAX8907 ADC cell
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Lee Jones <lee@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-iio@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 23 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 21:5=
4 Andy Shevchenko <andriy.shevchenko@intel.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, Nov 23, 2026 at 09:24:30PM +0200, Svyatoslav Ryhel wrote:
> > =D0=BF=D0=BD, 23 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE =
21:01 Andy Shevchenko <andriy.shevchenko@intel.com> =D0=BF=D0=B8=D1=88=D0=
=B5:
> > > On Mon, Nov 23, 2026 at 05:07:24PM +0200, Svyatoslav Ryhel wrote:
>
> ...
>
> > > > +#define MAX8907_CHAN(_type, _idname, _datasheet_name) {           =
   \
> > > > +     .type =3D (_type),                                        \
> > > > +     .address =3D MAX8907_REG_##_idname##_MSB |                \
> > > > +                MAX8907_REG_##_idname##_MEASURE << 8,        \
> > > > +     .indexed =3D 1,                                           \
> > > > +     .channel =3D (_idname),                                   \
> > > > +     .info_mask_separate =3D BIT(IIO_CHAN_INFO_RAW) |          \
> > > > +                           BIT(IIO_CHAN_INFO_SCALE),         \
> > > > +     .scan_index =3D (_idname),                                \
> > >
> > > Using () means that you expect an expression as a possible input. In =
such
> > > a case the macro is buggy as it will evaluate it twice for _idname. T=
he
> > > simple solution is to drop these parentheses and expect that this mac=
ro
> > > won't ever be used with the expressions in the parameters.
>
> > You have a point but current state should not cause issues as well.
>
> I know, but I saw Sashiko's complain somewhere else on a similar situatio=
n.
> It might or might not complain, better to be prepared.
>
> > > > +     .scan_type =3D {                                          \
> > > > +             .format =3D IIO_SCAN_FORMAT_UNSIGNED_INT,         \
> > > > +             .realbits =3D 12,                                 \
> > > > +             .storagebits =3D 16,                              \
> > > > +             .endianness =3D IIO_CPU,                          \
> > > > +     },                                                      \
> > > > +     .datasheet_name =3D (_datasheet_name),                    \
> > > > +}
>
> ...
>
> > > > +     struct regmap **regmap =3D iio_priv(indio_dev);
> > >
> > > Then logically better to go further and have
> > >
> > >         struct regmap *map =3D *regmap;
> >

So if you want this, then it is better to restore driver data with
regmap pointer in it. Would be easier to read without those **, it
would follow established patterns and if extension is needed, driver
data is ready.

> > This is matter of taste, I was inspired by MAX77541 ADC which uses
> > exactly this approach.
>
> Not really, however it's very unlikely to happen IRL. When you dereferenc=
e
> something the compiler is in its right to do it as many times as you used=
 in
> the code. Hence theoretically (in this driver) somebody might replace the
> pointer and two consequent regmap calls will get different regmap.
>
> ...
>
> > > > +             ret =3D regmap_bulk_read(*regmap, MAX8907_TO_REG(chan=
->address), &data, sizeof(data));
> > >
> > > This is a bit too long.
> >
> > 101 char, yeah 1 char too long, though maybe it is not wort resending
> > for a single char too long?
>
> IIO is tending to follow documentation in majority of the drivers and cas=
es
> which is 80 limit.
>

So wrap everything 80 chars strictly? Just asking to be sure.

> > >                 ret =3D regmap_bulk_read(map, MAX8907_TO_REG(chan->ad=
dress),
> > >                                        &data, sizeof(data));
>
> ...
>
> > > > +static int max8907_adc_init(struct regmap *regmap)
> > >
> > > Why not name it 'map'?
> >
> > Because regmap is more explicit and is used consistently across the dri=
ver.
>
> And messes with the data type name :-)
>

And use struct regmap *map ?

> ...
>
> > >         ret =3D regmap_update_bits(map, MAX8907_REG_TSC_CNFG1, GENMAS=
K(1, 0), BIT(1));
> >
> > which map? bitmap? statemap? or maybe geographical map?
>
> Read the name of the call. This is really silly question here.
>
> > > > +     if (ret)
> > > > +             return ret;
>
> ...
>
> > > > +     /* Check for internal reference IRQ */
> > >
> > > Please, make style of one-line comments consistent ("all or none" are=
 with or
> > > without period, same for the first letter =E2=80=94 capital or small)=
.
> >
> > First comment has 2 sentences, that is why it has periods. Second only
> > one, so it does not need period.  "same for the first letter =E2=80=94 =
capital
> > or small" - have you even checked the patch?
>
> Then make the style equal. Two sentences can be written differently.
>
> And please, stop being rude. Yes, I read the patch, The second part is
> unrelated, I am sorry for mentioning it.
>
> ...
>
> > > > +     ret =3D regmap_read_poll_timeout(regmap, MAX8907_REG_TSC_STA_=
INT, value,
> > > > +                                    !(value & MAX8907_MASK_NREF_OK=
), 10, 1000);
> > >
> > >         ret =3D regmap_read_poll_timeout(map, MAX8907_REG_TSC_STA_INT=
, value,
> > >                                        !(value & MAX8907_MASK_NREF_OK=
),
> > >                                        10, 1 * USEC_PER_MSEC);
> > >
> >
> > hmm, replace 1000 (4 chars, pretty readable) with USEC_PER_MSEC (12
> > chars and twice wrapped line and needs tinkering or looking into
> > units.h), I don't think so.
>
> Because the point is missed? We have tons of much longer multipliers that=
 kill
> two birds with one stone:
> - avoiding possible typos when many 0:s are in them (one can be missed or=
 too many)
> - hinting reader of the units of the used values without even looking int=
o the docs
> - (and reading 1...MSEC is quite natural, without counting 0:s and thinki=
ng how
>    many of them and what 1000 microseconds, after spending time on the
>    documentation, means in practice)
>
> Please, use multipliers where it's makes code better to understand for
> unprepared reader.
>

And may you explicitly say how you want it to look?

> ...
>
> > I would like to hear what Jonathan has to say.
>
> OK.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
