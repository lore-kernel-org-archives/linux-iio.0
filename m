Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775698;
	b=BNkJ4eemIp8P6fc6Mt3pmObsGAb4ssq11M56VmptGEK5Pnp8uxXk0NOVhqVSFbsIF6ow
	 PimMb1DJ+stP+1g84wsO9l8GuH8zd1SjY3MvWJekmj3Eyg8dUVH66e4lv2AdfcQ3O8C4C
	 Yd8TSJvkijcbryE2UgC1puQRSVCr363sL8MlSmrQWqWGP7F+czlt2mxpC9Pz8Mqe0hKGv
	 vdY3tgYH/e1gmenKMe3nRSmphMTMWXSNUrnTTdgttPxYRx9Z9qjtAMFZu4ZK5Y+3SCjDS
	 XiVZJi3NpqoDtzQmWnVqJeZyAJWI4NAkcdus83cafnuGSJ2/mItQ2hT2q5j3mJEmXvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GugOMllCwOiQ2kSkWAh+grKiO15ilTlOCBi7BFyBxNs=;
	b=p14RekobF71a96cL3TBRlCURQ6MNODpvVVHbw+j7x4cx9olVqfr/s8k5SOnLzRXtgnx2
	 5VB+JpcRJon0OhKYkxuGk78vJvE3Z9Mut4Z4hL4R6nRj+T2pR9m+ZVc67kiRBaNfxGCno
	 pd4rtSDREyYf3rWL+15ByALoFi76YQ6HunPNBQumk6onpLPTFwA9qJnPJqV713baSJjX4
	 JnY6iFOdD2TB3yTViV8nMeMtjPrPRNxhdvJwdwNTe2M2eBv8cqrQqffvZ5x2eKQNzN11M
	 hnDdj53g1i8x3fP+iklVd9+n35g0ndKycqDX1R+MVid1rPjlkFX0Wzt/mFFYuFwzdpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i1I/PaFh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C580B606A325
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 14:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C580B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i1I/PaFh
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so161319eaf.3
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 06:08:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775697; cv=none;
        d=google.com; s=arc-20260327;
        b=kOB8NG+wNKUOKYOKrp7PLyOavX6VvE4MxMeAptb1LuUUB7jisepNsHc8P7fwKAf1AN
         moxly/PlQFTZQ+IwRM0DZKwhpkBIPoUuW2iSYxPa8YKvZgj47kaSDDh3d1PQrU+D15fQ
         0sP23ixW46KBB9OnMTJRi8i+Rnbu4Xdn6QHCLHCtmLmjvnINI+QA3q3bprCSHoghG/xT
         Mtnxev4dCA8lPflWOuBgm8bHy0Zyfv+XgzyHVwAynDw7wqPlkI0C+YvnTBLC6wVGNpT5
         M0V78Cmxd/2MHZ4IXMWc4MjyYXZa7KuDvsvJixkWkBhyaOs8UacsteH+VJEgUuPi1TcI
         1JMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GugOMllCwOiQ2kSkWAh+grKiO15ilTlOCBi7BFyBxNs=;
        fh=9ufgCf18yt9YcYA5abIfaTOwVGt70dtuU3nPX7H55Bo=;
        b=E/JP29ZAUoPq1lZTxIwnrp1662FsG9ytadUBsPcog+JeyHo/pJSoUkTLSOQp8+kakC
         CW7fjhh+pqGD7S8QolYM3eDrk0bacW5BBNeMtZvjAorQpi8QG7VH8d2GJrHod6b23t7W
         HIUnmAfTAXgcYcxxPLn7OytVQH+FIsZyjm8JX9asl5w7nuJHMFs772YsMd26Kf/YBwEy
         gp6JMJM7ee9ji8spIGl6aAZdkQoLIJog1iZvfHArNUe1TxV5cB+64mYAM0kY619+WJ9W
         dvP1E3XJiWtplWC5cTT8zwuAhJFY2+xtgOQhU929Ex7VzBjRnQci63wzQbUJBGklsVKP
         4tUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775697; x=1798380497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GugOMllCwOiQ2kSkWAh+grKiO15ilTlOCBi7BFyBxNs=;
        b=i1I/PaFhTqfvN78zCZ+iB6fyZC1Ox70/zyXgTh2rsIpN80tt7JN+c+aiKtvyY3qfK+
         Wrvt2aNVo4eNiB+vpJrcOijrE3jaYx93mrKUOxlj5zPsdzBr4+6e9tIVHbCv2mCxJ9W9
         STzbGzeth1u9hqp0dNEZgjfpBnlxog14W+cDtcF802OJoua9HMniwqIvYkDcLpNZ17MG
         Gk+qLcmUkNIld3EZYWFDZP5fUdYi1JaNzkoXfHemobbPx0/3Rnm445nsVncNpwfNMII0
         rfFOaVhMMxNmtcUHEss6RHOaGVFhjcMWQHtHd0yjOrCJvHfU73DcvfKZebNjbwXFlAx4
         yVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775697; x=1798380497;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GugOMllCwOiQ2kSkWAh+grKiO15ilTlOCBi7BFyBxNs=;
        b=odSPxvZYmsF8Ic3URJ0vFHBecwQlS7oNMqkcN8jFb4E7BohixcLRDXKCSsJ0RE2Qpy
         HVwH2xqxtph9N7v2usbkvSeJp2oGSZG2FcSG4oscc69GRweG9ouB1q7XuHdEwt5+aJI0
         As3aVQ3uqj1D3/Xn/jSS5hdLnGkrJq4D9MQnQGSyJW3QuIH4x5I1JUXHMS9cNZc6Zw+Y
         0spXszTFjMJ5dZNs7ATLsp9xFpNPpSyngB1Iw3g+4JYxw2yUBSspG/ZyLjgDiyf4QxPF
         roZcWs7ZkTvHutk3f0+hgkckcxUK7JpQdQvLWO1MjLUhva/4NCj02nZzwhH5LxfhZh7T
         XA5Q==
X-Forwarded-Encrypted: i=1; AL+hErFwHLnKl/eJ6Rz/pobP1MGjoVPVg4Sklg7DHh8Zi2DPQrStejr2ybVLIJhZ+6NAVsBo95jRmimdDqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8eJ9X4RTjFNYWWXjOnjuNL3AKHPffzxl2gJropG6TTgxash1c
	1n1prOXMTt0zOZzDt9LIHhCY81iOlKtduILv9qSHznWeSUMfmv5lVVn2ERKQ9VSPXzS5auOAi4O
	iypENBo0efvP7SKgfapWYIDCzxzDmEIk=
X-Gm-Gg: AZFdTZeLSsObdL0FDoPLYVWTURft/IrNtKVovp3EZjYkFx7n2afX3aYRLye4saGV1S9
	6yyj+jw491mQ+oWAkj2OYLPQF8q/vmFuiIn6p+trX5yZtGTQEk2+tNQu1HIGYudSiChseAw77tD
	ILVBxPTyv1JNXkA64bco9+gKab2+dZqp6gep4T7KgVrbqBj6iPAEYDOqXNdyVnEFphclnPxlHcW
	lkqzaV6XorQLwHNuqMuQoH91eR6TSXnIgeTu06S3eG8/+nE5RmrjL+OHuIj7/vn+0ojtR/ahmee
	jJ7iG35mo/+X1FsW9V4H9ajsCXSooESwVRD6ac1e4PNBHVELs6YC0fTNiLOQ8YBlzcM38eBF4vU
	lWHhpq0bMz9uzTbGZiyF+lAPC0pzScyjWVy14GyQ+6Z5b7misoOi+l/EKKQY=
X-Received: by 2002:a05:6820:f012:b0:728:559:c802 with SMTP id
 006d021491bc7-72edecf6f52mr2546155eaf.29.1797775696628; Sun, 20 Dec 2026
 06:08:16 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220-at91-adc-v7-v7-0-9ef936d4e3d9@gmail.com>
 <20261220-at91-adc-v7-v7-5-9ef936d4e3d9@gmail.com> <20261220125913.786e1369@jic23-hlaptop>
In-Reply-To: <20261220125913.786e1369@jic23-hlaptop>
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Sun, 20 Dec 2026 16:08:04 +0200
X-Gm-Features: Aa3M54oMo0zw69nUWzv1rbafShFhg-1Bj5p4OZvdfSH8hGLf9Po2wAWFScmLQPw
Message-ID: <CANpqX3Z+PdFU-+FW4ibeU=4P91QuimP_G5jtk9_kP-a67g41Kw@mail.gmail.com>
Subject: Re: [PATCH v7 05/10] iio: adc: at91_adc: convert to
 device_property_*() APIs
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Maxime Ripard <mripard@kernel.org>, 
	linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 2:59=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 20 Dec 2026 14:21:19 +0200
> Abdelnasser Hussein <abdelnasserhussein11@gmail.com> wrote:
>
> > Replace the OF-specific of_property_read_bool() and of_property_read_u3=
2()
> > calls in at91_adc_probe() and at91_adc_probe_dt_ts() with the
> > firmware-agnostic device_property_read_bool() and
> > device_property_read_u32() equivalents, so that the driver does not
> > depend on device_node based property accessors.
>
> Is this just modernisation or is there an expectation that the driver wil=
l
> be used on platforms with different firmware types?

Just modernisation to drop the OF-specific helpers
 I don't have a non-DT platform for this driver.

>
> One trivial thing inline.
>
> >
> > Rename at91_adc_probe_dt_ts() to at91_adc_probe_ts() since it no longer
> > takes a device_node, report the actual property-read error along with
> > the property name instead of a hard-coded -EINVAL, and use the local
> > struct device pointer for the property accessors.
> >
> > The atmel,adc-use-res string property is converted separately.
> >
> > Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
> > ---
> >  drivers/iio/adc/at91_adc.c | 58 ++++++++++++++++++++++++++++++--------=
--------
> >  1 file changed, 38 insertions(+), 20 deletions(-)
> >
> > diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
> > index b6a665a1a29d..f69ec5653546 100644
> > --- a/drivers/iio/adc/at91_adc.c
> > +++ b/drivers/iio/adc/at91_adc.c
> > @@ -791,13 +791,14 @@ static u32 calc_startup_ticks_9x5(u32 startup_tim=
e, u32 adc_clk_khz)
> >       return ticks;
> >  }
> >
> > -static int at91_adc_probe_dt_ts(struct device_node *node,
> > -     struct at91_adc_state *st, struct device *dev)
> > +static int at91_adc_probe_ts(struct device *dev, struct at91_adc_state=
 *st)
> >  {
> > +     const char *propname;
> >       int ret;
> >       u32 prop;
> >
> > -     ret =3D of_property_read_u32(node, "atmel,adc-ts-wires", &prop);
> > +     propname =3D "atmel,adc-ts-wires";
> > +     ret =3D device_property_read_u32(dev, propname, &prop);
>
> Small thing that isn't worth a respin, but I'd not have bothered with
> propname for the times where the value set it is used only once like here=
.
> It neither saves on repetition nor makes the code more readable.
>
> >       if (ret) {
> >               dev_info(dev, "ADC Touch screen is disabled.\n");
> >               return 0;
> > @@ -815,15 +816,21 @@ static int at91_adc_probe_dt_ts(struct device_nod=
e *node,
> >
> >       if (!st->caps->has_tsmr)
> >               return 0;
>
