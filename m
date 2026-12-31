Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798723247;
	b=DRbqhT7bpFIwghC+iTzGN10AXhnsK2UAvl59IhVDcI8+fGElr+MiwBWRZX+pFqGLD1pZ
	 foklxtgcbEVdRXgW3xmrcF6dj/8UU432eQiGyRV36Qmi4krmfPylnKlauxKV9o7tlO7C2
	 QN6JrwyTgZ4WhI2xnbQGt2SmXGQKsfFp0Wzq/qJQ7Uay992HXUk/QJ6VMcHcUIUIciGat
	 CAwX8cgQx1yNG2jGbGwfhVjD5aiZCshXC0m8sxwUgk8I6lXrEXpUIaAGgxmPHKutP39Fu
	 SRfl6Ya4rY/V+GBDEL7phQiNHJybTmnxSRwbaAslYpe+kt7aAjYigfwCV5hnMAGdHuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
	b=h77pjDMFRmKVUP07x/TDR89JMlJuHETrY8YF2XxKMCQnMicfyao3PPJo8Ehq3ThinJHq
	 4E7uzNuPxGGDcOrG7wYJqfYih1vGYUpIRwlaz316/R0xbZEFiNrwbOMQuf0H54dyT6EYR
	 aK+kpe0KeuQnZAxmVQNlZPcDxUlrc2oSnFCAqRgtxM9o+TXrzocytVNYEGbBiBuiKwJnp
	 2t/yDLcisLT9ZSHn5Uuphd3Bq29KEwwwBlqeBRsz7X+HktIyAy6QI1Pehc48xfOwguMGZ
	 GAptP6stY26vLIc2mqdI+M6bd1VK8INWBS7wRvjq2evVc2cqy29g8thDKeHFnkqhJmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMGJeh08;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979A4606A684
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979A4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMGJeh08
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-56226c4b58aso46993831cf.2
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 05:20:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798723245; cv=none;
        d=google.com; s=arc-20260327;
        b=dQ6UYH4iuWvPv/JPTgNpJmlZ5N2gjpUCmlTgtvWMCuMwsdEsfAQqQZqIxASZewrCr7
         eHHw8CfUBEgPUXy4rvn0pTq9cQ8CdCXV/hv/c9dHzoCz+Us0ZnQ4Ag4/4vToawX03WZq
         yNvDQrqhq8Yz6/TET3KIh4yPeXeyw4U3s04egpup09/ztIc3oRL+m9NqvK4iBirRYlmI
         nRxc7QvXuwhmqhd0gKwqryi8ivfY4u/qPh94y/5JTOLcL26ZWmcMdUPORQZJr4QV76+7
         9fZ/XSAMS/jqXt6tJaOrZ+QuqHgE0lt+ehhqXeeVcHpkWqs+jVF0P/1Y2KOOrD6DAboY
         J88Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        fh=f8uxAy6DgS/Q3YNumLhRkoDOhARJeJCJs2nhMwpTaB4=;
        b=dZpwxczB2Gj4OVHUoaCEO2FjVGdOhVOnKxtxViAmdHmHG3j6F7gnQROAsfsN/XT1iy
         mbjXUhyoUvV54hH9C2KYCM0qSDbKKdNYHKAqBQPabPCwvPIQoA2vo1MKfplJRX7jpZ35
         /ftLj9NrmTLx0HmYxPD3u3kj0aM6OoeuHhtMUSRDkUvIkkekqGzlqYOn+/ofMflO3bD7
         Tm9Xlz+clXoPoSbQFLSJfFZtO+HPjQEOk1WHNMliSCaUG+rNX3ctyuROnwuJTGaX7fI0
         04o9ZRyyYExrl/DtOHxyxUNDYdiN5ujLwSX2i4l4OtzoAivag5ZUlz6W2WDjgc+jcgyW
         lIAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723245; x=1799328045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        b=zMGJeh08EpQRqcfkWbzNfS6UgspQGNkr8VT6BA9YzZJgHx7wnW7dvmIjGobucnrv/K
         1SViS9wsjQ2x0NxAUUrN0BzjnCOUa7WJgWnJp2HeExhdQLqMAKteBfljY9kR5oNis5XB
         i7De8VniZOyTkOwf8xZ5cQvXBvNvC95VYs6/q28ZPgKX2BEmOj56TE3AoyU4QN+vokno
         UV7Hmr0q+HDSuC5H4/PTniqQ3nqQu4TjGuLeCGyrYktqFuVzjufICbIBuOXVuEKhjdVs
         tM2xRuQ9NHyfNcACbv916QUvUA3qcXh6oSzMmrSO0UjmswTm7bUTIOsjHt9dgEK3R2GR
         LbRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723245; x=1799328045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        b=k9elaiKGVb7ncDVyI77Rwc4CrKjSDFw8cMUzY/wtBNSlalL6ojMXy0W8SlAMN1ZACh
         TmQ28t4+f0IgU/XAE5HN6SPC9eP7WpRNLa1+GAvR6m6NmSwXz6ggJbLhKca/MIklyLZx
         jCvwqvf6mmtBkUvB64adZufsaIXHbqRSfGqbA7CiF6WhncANAGynyXNoTzjTnWmB4Zwf
         wk4OrFzU5F02ij3HFsqvGMczg/0hR1VVp4m5f/9sqCouSX4rAvxGDWjCenCklxL+bm1N
         KybQgGcmNPACI2H7DgTlfMk5ws8d23s2ZZ5My/zIvtya0zBTNwRBqbdZ6OQB/2E8/h+H
         qHsg==
X-Forwarded-Encrypted: i=1; AL+hErGm4ZrzmyiBsoXZAE1m4Izj0cBfvxhPAWwnlelOUsl2KH3J9gNp4SPTJBDfS19kUjKUD8jj2BdyMXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTCuwKKzoijZBvDi/Q/zKW8ZIkM5/jwH41Elh0xfvnKnDN0oEa
	d3l88qL6H5tKAnVxMNsN6lzSIO+OjYxndVJSIDKEwRji+HY028yQwJ2EsBaG9WDMcXMTI3oldXJ
	rsRJ04lTMSJfBhHla3v9kQQhgbBBkfg8=
X-Gm-Gg: AZFdTZeOX8aGl8RiyGO4pflbi+N/FvVzhV+UVnb3U1uLAZJEu+wiz3XIbLLmG8O2ckD
	hsqlSZ3JZqjeCEgM3o+gcSiCF3QYDl/q3bf5fg2aPLKbg4bqDWhaITEQcWubF385TqH3bfEEmAi
	0EjScDHiDfb12YppAijqwuAKG2EKO2LOHenDDDAUYAi0lL4uKeyPi2YNUeSlmjvL8aOADjm2SAm
	xHuSCCjeIyOqXZQUduzgLvmJrWllksee+GOMcq72qaVEnu0DDGWxEo18C2bdbOGvyscZikkrhYn
	6E9T4Gl/qpL4REA8T64drVsw1HLvf57PnqWDBlu0CWVjjcNAX6V7CkO9gZy1cs2zNvBc0oslx6r
	ySaJUhx5F64vozp9xuVG/SRHAe9g+L9AHjjr/tzMfBtAmuMzNG3ohw54bNm6Rqvt3WaZ8atQ95U
	DY7dpdVCGDfXlFQ2Q49tiwxpH5ur0ItZweaGpCn8FKhvsPBlv1UamJuACobliWHSCDbeZHEYkf
X-Received: by 2002:ac8:5f4d:0:b0:560:21ec:18f4 with SMTP id
 d75a77b69052e-5608f524bddmr463835181cf.57.1798723245201; Thu, 31 Dec 2026
 05:20:45 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231031457.56-1-carsonwhite060@gmail.com> <20261231122428.697126dd@jic23-hlaptop>
In-Reply-To: <20261231122428.697126dd@jic23-hlaptop>
From: Carson White <carsonwhite060@gmail.com>
Date: Thu, 31 Dec 2026 22:20:33 +0900
X-Gm-Features: Aa3M54pPzoQfOoca5Wwo3Mv_jNCxdsX2vBtcu-CY15397P6RsXe65x0ANOo2T_g
Message-ID: <CAMrKeeGofNgistm-QXtPBEhigW2LwZ-RKMo9G4r9zK4rHb4UfQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for the
 Galaxy Tab 2 ALS
To: Jonathan Cameron <jic23@kernel.org>
Cc: andreas@kemnade.info, khilman@baylibre.com, aaro.koskinen@iki.fi, 
	andy@kernel.org, bavishimithil@gmail.com, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, dlechner@baylibre.com, krzk+dt@kernel.org, 
	linux-iio@vger.kernel.org, linux-omap@vger.kernel.org, nuno.sa@analog.com, 
	robh@kernel.org, rogerq@kernel.org, tony@atomide.com
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan and Andreas,

> I'm curious to how the old route gave anything at all. Would have
> expected an error return.

You're right. I read the ADC directly with iio_read_channel_raw()
before setting up the shunt. With a simulated ADC code of 2048 and
zero trim, that read returned 2048. rescale_configure_channel() then
returned -EINVAL as expected. The old path never produced a lux
reading. Sorry for the ambiguity in the cover letter.

> Is there any temperature specific
> circuitry or is the assumption that it is wired to an external temperature
> sensor?

By "dual use" I meant the external wiring. The TWL6032 calibration
table describes input 4 as external temperature / general purpose.
It uses the same trim as input 5 and the driver does no conversion
to degrees. TI's public block diagram [1] shows GPADC_IN4, but I
don't have the full data sheet (SWCS057) to check for a bias circuit.

The only in-tree TWL6032 input 4 consumer I found was the ALS shunt
in omap4-samsung-espresso-common.dtsi. I agree that a board using an
external thermistor should describe that separately in DT.

I tried changing just the TWL6032 channel 4 entry to IIO_VOLTAGE
with IIO_CHAN_INFO_PROCESSED. Changing the type alone would still
leave the shunt without a scale, offset or processed value. With
selector 4 unchanged, the shunt configured successfully in QEMU on
x86_64 and the same code gave 624 mV, 26 mA and 398 lux. I haven't
tested this on a tablet.

I'd drop selector 15 and the binding and DTS changes. My remaining
concern is that this would replace in_temp4_raw with
in_voltage4_input. Does anyone know of userspace relying on the old
attribute?

[1] https://www.ti.com/lit/ds/symlink/twl6032.pdf#page=3

Thanks,
Carson White


On Thu, 31 Dec 2026 12:24:28 +0000, Jonathan Cameron <jic23@kernel.org> wrote:
> On Thu, 31 Dec 2026 12:14:53 +0900
> Carson White <carsonwhite060@gmail.com> wrote:
>
> > The Galaxy Tab 2 7.0 and 10.1 connect GP2AP002 ALSOUT to TWL6032
> > input 4 through a 24 ohm shunt. The channel selected by the current
> > DT exposes only raw temperature codes. The shunt needs either a
> > processed value or a raw value with scale or offset information.
> > rescale_configure_channel() therefore returns -EINVAL.
> >
> > I would appreciate feedback on how to represent the dual use of
> > input 4. This RFC appends logical selector 15 for calibrated voltage
> > while keeping selector 4 and in_temp4_raw intact. Both select the
> > same physical input. Is this preferable to describing the pin mode
> > in the firmware?
>
> In what senses is is dual use? Is there any temperature specific
> circuitry or is the assumption that it is wired to an external temperature
> sensor?
>
> If it's an external temperature sensor that should be defined for
> other dt and the channel should always be voltage.
>
> So my immediate assumption would be this is a simple bug and we should
> just change the channel type, but perhaps I'm missing something.
>
>
>
>
>
> >
> > Patch 1 documents the selector, patch 2 adds it to the ADC driver
> > and patch 3 switches the two tablets. Please take the driver before
> > the DTS change. Old firmware retains the original raw-only route.
> > An old driver cannot resolve the new selector.
> >
> > I have no tablet for hardware testing. I traced the firmware and
> > driver paths with Coevon. In a separate QEMU test on x86_64 and
> > i386 I used the actual ADC conversion, rescale and lux routines,
> > with simulated register reads, trim data and completion. The new
> > route converted code 2048 to 624 mV, 26 mA and 398 lux. The old
> > raw reading remained 2048. These are software test values.
> I'm curious to how the old route gave anything at all. Would have
> expected an error return.
>
> Ah well, mysterious.
>
> Jonathan
>
> >
> > Both board trees compiled. The binding passed dt-doc-validate and
> > the two DTBs passed the targeted dt-validate check. Codex assisted
> > with the changes, harness, test runs and patch descriptions.
> >
> > Carson White (3):
> >   dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
> >   iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
> >   ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT
> >
> > base-commit: a999f037d999464714494a93d3c784a0b8014c43
> >
