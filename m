Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797961181;
	b=aXAZYSA0QAHoFzSgIuGFUGU/QOfik3ZgJHuDM3oiNd6IgIM6VZtnkBu7cPkyti+bQFA2
	 TBIPogpZL4uyZAy0vBKnLrew0IFap5baLm0R4T4eM4dLFOqg2MNztUewNddVC1ST+ZMp6
	 7tGOLKHpCnnFIFziX+OpoHiBUTuoIC0snmKp3FXHlSzcjXue6sUV/RG7yIWyvWC93sqCP
	 jk6dJ7r5wjgrOewi1gIJMKsbz/BnbCBCFScoV1rSD6LrwSO8iml7HpAW/h4ZkiQZRPXyW
	 P+7Ylx5ndqZMA5EgKktnbGZ6UAKj2rJpOodFTDvx97CdsDjsLbaEy1QfdRfiA6X/arg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gxky5Rw52YgBX1qaA/UEY0S1daWWqlpMRRHiTWvRlII=;
	b=5QybXSwAgHLgCeJOVy8Kg6V+8jjr4qkwzFRe0+lDrTXzwgnNe6HeaOind4yZn1hpl/0Y
	 0AG+ts0u6OiW6MSK4c/OL1yHaw30EUTajojv2F96PW257HyPa4lsx2GzJCLmQdiY5xrb5
	 00AEVcuDdVvHu+IaC6pWTloEMGNXrxwq55G4iuW3fteOF2uBgScWlckXQctIoLBvseALe
	 uKlR6JsUz6EHWxiGtxLC+drE2yDbqWnQQ8JBujneVEAzI0YtAGQz62RB4p5EslAwI81U8
	 GlxQj4DaCnyxObKRuNlyYYm6GnvNeiaGagjMX0X3KFudokbNpheWSFP9N/Yqu2P3AMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/i8e/bo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42465606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42465606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/i8e/bo
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681e5bf3614so1048192d50.2
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 09:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797961180; cv=none;
        d=google.com; s=arc-20260327;
        b=WTBhx/UScdCgUXgw+XaYfxCELjgbXmi/MznG/HAc7F0kSaRg+4b5p++9W8ONJuSDnf
         RCVW/vXQi3ZAr2s1KR0wsc1zzQ56Pc78rNU8KKDvjVwMoGTei5LGhvKc5p8VD2xvZEE+
         6AHST/HGhZzDl8rayS2bUyE/kjl7t2Udy5bPvLdl1rdznrI0PDfJyWHTxK15yph8eD/N
         /YkgtMBQ0sNZSXYK0iHZn1q02G9P73K9qT1eaNGQ86jCnU0DR/czWUiPF5jX9U82mFBm
         3XZv3syt9guHVeNpwvY7beBaEnl+Bn8zTzoa7AMK8K1XyuI2W9Qd3PPUe/rD1SLGhZUc
         a6pA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gxky5Rw52YgBX1qaA/UEY0S1daWWqlpMRRHiTWvRlII=;
        fh=ngl+1o145sUCvm2dEoFrun98E6cT/1s8E1miaqvu440=;
        b=h+d2NWB7xhNLi3kMoy+4XPcDW4/2dk68aJLruH3gBX8ZzWLPzyI7bvH/qBnYaGzmjF
         0IBcN+XtYs0TmHUJNeHX+2aWY0TxC2MNCZM8PhtIUjYpzJwOeY/RsKKNMCnOqXFXvOtR
         4GZBP5+tn/DZsh16jjd22OhM3g0uEY7Y1gfxVd8BU9LJ193bKIAntmkG+Gs5cT054lHz
         /xZul+Z+lZ+JA+rgShKeqdeEX4n8f2c4FhmDHLGBikxmNrLWx6HUDlRWJ5nAumMvis4r
         Fu/buXRjgbhvPjw8qAox+6SZjZf2uAR2sZO4PxVEBcPqzNUO0piSIZs6QIXD9WdQx8ut
         nopw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961180; x=1798565980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gxky5Rw52YgBX1qaA/UEY0S1daWWqlpMRRHiTWvRlII=;
        b=S/i8e/boo6FMWhIePwASiwEWSF1A41zG8803GFfNlJVLo/5FSoc1LKWqfNiwQ9i/m3
         aLZ8xv4zj2S4W/XpbX00seQUKn5dVB/vi5BUrzXP9UHWcrk9xiq0Cbs/faVQsuPzlnpf
         oQIbxrWmvhn6V92p7s5psgECRXKJOYBGqRUtuXNnjLG1BOXyV0PO/JaO+suFUcp95NPW
         pJGxxJqeWw0E86IHslBta98X0bYUPXxYLr5ZZKdqnFtPgaA35DFOKAGJ+Fs+15OqKqym
         r2tcIacQi38XNgECBwaE606+94YkRSINSEOGpQR5VWh2IhjwlvHCAcfp/iIeg+r5kPCX
         B3hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961180; x=1798565980;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxky5Rw52YgBX1qaA/UEY0S1daWWqlpMRRHiTWvRlII=;
        b=jNBzejX0fUzjdqevLjclAZnpFvz8/s2e49jUApEfTAAhQQonaq3tuC9VJlPLfjMcqp
         KwBleJkA9cFyMM/z2PKwD3Lyz7lVXu1AAnbu5TZCmWR7LgVA81Z4ICEQJTpYjpA1Tfob
         U94m5Xe4RGMqg3MPZrMG6jIo2S3Ud+ObQUpKBFTJLVhhrHz8KW1zGnhlKUtpDipkkAHG
         vzQMy7Y0EuuYhPqQsDX7U9qNdATk9HrKIxcFYZN5TnfvlbD5otLhSbKi9VjJSHA6m63A
         7hq8ji2abaycOqGso4v+2vCLqpD7bFVT4u+UFIg03ZYvSBlf6jLj64OjlGfG6t50K0vn
         v4AA==
X-Forwarded-Encrypted: i=1; AL+hErHAFAO1Kdg0upGlexsDStMWb1UfLQnRLqW7ocnFwA/um3oho2Z2Cm0loo6CpwyvfJ85FibcwBhOhDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnnT48fmKM5yFyQQzc8dz7RXJiYYDJylOA/ILmsTfRO+uDvCQg
	mxQX59gaq/fXSWshoX8vu73y/c3q4y2DltQUn1pkYxybrtcXtQ1hvEXALMwxTIAriu94Uhv3Ez1
	v3YamagKQ/YLEqPbnOoDfEV96l/7QPNY=
X-Gm-Gg: AZFdTZe4DB+Lh/CEMkxcnrVw7B1EPBSO9K4DfHvdPX0+CI883BUO6Z/EIfedzM5CHFz
	2gz3muCYEWjLy4dc5Rr+1olWd6vxK4WxZ8DFPWOEF5rQqt8yJ8/pIjR8OqVQmKA+vNHvpihpcGm
	9EjXgLQ6//hFuQyu6vLxcxJ+9Wgr6FCZlmxtWGDwBikSKBWnDdZq+M2McszqnTUmpPyfiW9bsXN
	Rl6Tdj/WCLkQXkv/Ng26lyZjdPwnfNp/+65jPsXTynhVnUTv/9bZY8Q/vBlZvBz9QC2KVjBU8rs
	+G+hl/kk1yavSzpXb6kn8q6Mj0Mk1PrD++CmsOkWd/bctVvT3sOZ9u8QTSojjXgPnj/qm7AnsEM
	YluSNWzP3bBu15JUrdK9Qjk9R5Oggw9MCMJRVPWRC9RmSPL8hGAF+O+Lxt0db0mHGdo+Ufp5/nq
	6zy7oZHojTws3e7/7gwBZrDeAZnA84slmE7MEcJatm3TKK2x/VF4n96TFrwIipXN3brOk0vdq/
X-Received: by 2002:a05:690e:1445:b0:682:e82:db56 with SMTP id
 956f58d0204a3-6820eb50e70mr876501d50.63.1797961180187; Tue, 22 Dec 2026
 09:39:40 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-tle493d-vdd-delay-v1-1-9f5f9a13f7ea@gmail.com> <20261222151844.4fadd48d@jic23-hlaptop>
In-Reply-To: <20261222151844.4fadd48d@jic23-hlaptop>
From: Viral Patel <viral8854@gmail.com>
Date: Tue, 22 Dec 2026 23:09:29 +0530
X-Gm-Features: Aa3M54oLHF6VLaDyIvjGY0OOrmQoP8U2mmJJLw9ksUSqdBV1rmzqjGyDsLet35o
Message-ID: <CAFkCdFw1pDu+RG-qywBU2x9P2=AWHRg2iazB7TRrkRzxeMbmcA@mail.gmail.com>
Subject: Re: [PATCH] iio: magnetometer: tle493d: Wait for power-up after
 enabling vdd
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 22 Dec 2026, Jonathan Cameron wrote:
> On Tue, 22 Dec 2026 20:35:27 +0530
> Viral Patel <viral8854@gmail.com> wrote:
>
> > Wait tAPC (400 us max, per the datasheet) after enabling vdd so the
> > sensor is ready before it is reset.
>
> It is a somewhat confusing definition but tAPC is not the time from power=
 on
> to device ready, it is the time from prior power down to being ready.
> The closest we have for power on to ramped is tUP and that is a maximum
> value.

You are right, I misread it. Figure 6 in the datasheet shows tAPC
running from VDD reaching 0 V at power down to VDD being back up, not
from power on to ready. tPUP (10 us max) only covers the ramp, and I
can't find a figure for ramped to ready.

> Having the longer sleep here does enforce the necessary timing (as for th=
at matter
> would sleeping any time before this point, including before power on) but
> the patch description implies it is something very different from that so
> the patch description needs to be more accurate.

I'll keep the sleep where it is, and fix the description, the comment
and the name of the define in v2.

Thanks,
Viral

On Tue, Dec 22, 2026 at 8:48=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Tue, 22 Dec 2026 20:35:27 +0530
> Viral Patel <viral8854@gmail.com> wrote:
>
> > Wait tAPC (400 us max, per the datasheet) after enabling vdd so the
> > sensor is ready before it is reset.
>
> It is a somewhat confusing definition but tAPC is not the time from power=
 on
> to device ready, it is the time from prior power down to being ready.
> The closest we have for power on to ramped is tUP and that is a maximum
> value.
>
> Having the longer sleep here does enforce the necessary timing (as for th=
at matter
> would sleeping any time before this point, including before power on) but
> the patch description implies it is something very different from that so
> the patch description needs to be more accurate.
>
> Jonathan
>
>
>
> >
> > Signed-off-by: Viral Patel <viral8854@gmail.com>
> > ---
> > This applies on top of the testing branch, where the driver was added
> > in 22e29c7007ef ("iio: magnetometer: add Infineon TLE493D-W2B6 driver")=
.
> > Jonathan, feel free to fold it into that commit instead.
> >
> > Build-tested only (W=3D1, sparse), as my board is not available right
> > now. vdd is always on there, so it would not show the difference
> > anyway.
> >
> > AI disclosure: Claude (via Claude Code) wrote the patch and the commit
> > message at my request. The delay is the datasheet's tAPC figure I
> > pointed to on the list, and I reviewed the change.
> > ---
> >  drivers/iio/magnetometer/tle493d.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> >
> > diff --git a/drivers/iio/magnetometer/tle493d.c b/drivers/iio/magnetome=
ter/tle493d.c
> > index 6d9765ec0559..b8954295ed59 100644
> > --- a/drivers/iio/magnetometer/tle493d.c
> > +++ b/drivers/iio/magnetometer/tle493d.c
> > @@ -91,6 +91,8 @@
> >  #define TLE493D_ADDR_REG     GENMASK(4, 0)
> >
> >  #define TLE493D_RESET_DELAY_US       30
> > +/* tAPC in the datasheet: time until the sensor is available after pow=
er-up */
> > +#define TLE493D_POWER_UP_US  400
> >  /* A full range conversion takes about 175 us */
> >  #define TLE493D_CONV_US              175
> >  #define TLE493D_POLL_US              50
> > @@ -535,6 +537,8 @@ static int tle493d_probe(struct i2c_client *client)
> >       if (ret)
> >               return dev_err_probe(dev, ret, "failed to enable vdd regu=
lator\n");
> >
> > +     fsleep(TLE493D_POWER_UP_US);
> > +
> >       tle493d_reset(data);
> >
> >       ret =3D tle493d_init(data, iicadr);
> >
> > ---
> > base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
> > change-id: 20261222-tle493d-vdd-delay-4a9480b3f811
> >
> > Best regards,
>


--=20
Best Regards,
Viral Patel
Cell :+917359748089
Email : viral8854@gmail.com
