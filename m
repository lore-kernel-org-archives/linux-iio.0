Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459318;
	b=ToJ+nkYw8+VRJlRJF/R/pFEsseN/ZQ9ZSBJER0Eyx4VvzZu/0j0IWaiNw8S8UxzFDPzq
	 befQSdAvzP1HT/DktYstEt3gp2dESDXEP3/VeRTIHVqcyYZ7RzJ9nR3FGAdw2ZQqVHY3E
	 8MiAlKXABuP+O9ucdMxwwA1wuH+P+moZf/WBVfu5by/Pf0ajmexihjqNjLOFek+Xp95xa
	 GrIRQ+q/32pzeC7AKLvL2tXG0XXXhBX6dO8s6dnqCUEiq23m12zcXQ3tbvmW5QW2OmZNx
	 lrUgyYcm0BW7ePxPotH25o7YqsTY4pdzs+Ase1vAZyn42qTWHmFvm769tvig3qTYLug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
	b=OZtfGkHBPpiYCLW84MjMrwkDGys/799eqdKTBtIWOL8wF55oIX4YPUevlE0Fk+HKZDMy
	 XUbF/FCFD+HhO2LHxMOgFkXGh8Fd44wC/QvBBnfOkQlNCFjZafOES1i4z1GoZVel3hmIN
	 xt5BusSzRTJ664xGxbS27MaufeJBc7+6+TN4X9UZv8A6ZYZVs9+dqtVvTRvRwWXKijgEY
	 sq2qfQZX4ErVbJaEPkIsLiyIlJgOQRmgtM4OWHECO44g6DzEi9l5wtAp2btZQvD+fBg/5
	 +29ybdbkGFjlEO5k+mXItd+aaCynA8GuwAtXs3bEeg/SbJKXj8JG04ujKUf21j+iUJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BC1606A686
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 12:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BC1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKARfW4+
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-68253fd60b0so853144d50.2
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 04:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459317; cv=none;
        d=google.com; s=arc-20260327;
        b=Dco5/IxZTTCG3LN1IO4kqputW9unSgkZrL4g/YB4IdaWysL7juMF21pUAhNY2RFSqu
         AjNt4VMRq/JLZ/iHBRoU0wlmI3w/CAPyFlGkjTqCYHEZkVGZnTtzZ34SZwBpZEq34ZiU
         SoIAx+XHMV+5QhwUP2BMvrB64XtSG2KP4MYXbp+FDfKHxkM0GQDOacejNMG1pdWszdnJ
         bpFhGIzAXPrwbTPb+Q6r/fTmLl/E7+yKpnbz1RdFA85XymcNKXbUNlndihINGrK2R+X3
         trDoX5b0WmeCgdErRUtxEnxJc52T43yFUsP0yUHhGExtDrLRQVo2sxaiyDoqPk+njS0S
         NSfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        fh=jB/hJnqAQlpX+gQYJZjYNBIGf2HLbubUzVQ1UsB9R3k=;
        b=Z5NCWav9Csoz5Lk6BUCAYjrSkgAfrV2Yr9gtsWig/a2Lt1T8YZeJpraraCJFwQ/sEX
         6nFEluW5Vd3DOF23OGWD/f5bM046QlmWDEgEVfbc/C21Q5be5/BiRKJWm1YuM3K7sK9X
         SMiUDn0FUP28eG51G1ogudZq2qfCiyXQrcfZ4KhqTkvtaecb1HqileppNEfS4LXYqhIP
         /IR7bJAHVKwONrPjiAJLo2m2Ga0T4vt3PbonTFDOo0t6UFvJO5DibLIkCMiz5QOeUSMd
         rzeojKZMlFVlOI22/07W/MZVSyCXfWyToCbYrsL7U6dqdYTr2e7NitVHrXJ6lTzeMUq7
         ewuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459317; x=1799064117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=TKARfW4+iXvh2pR/38q7SFDrwNykuoTU4P7XAlrhT+GfaPuvjEQJqtm40D3KERZ6de
         sClwEe8CE3E/b1xZXjHtXhXzRaB5VgBKUM2xu7Sz7GbpA2S5/P+pdwRRme4AGejBvn+1
         6gfLEA3CMfBXY31sVigg5K0WliPJcIqxhD7DLttR1oFpnhEU4VJ7DpyuMPhXcM4gaxnC
         pjcupk8O7/xmjSYmfkBEvfCChN0o6aR8elP0E9fWtSzCVrW/R8udXV1lN3OCPjCvajfk
         6Bz/s4Dw8wyB2oGsgEbkSDW8D71ilhevQ3b1pFnMDTzdNXTK5fTdWuNIh2VZU7qpcP9r
         9hUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459317; x=1799064117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ecnbweL+rwE+brT0bPUHlTEbtHNQhks28ANZto9ZjQk=;
        b=L4rt+7k9KwNoPtbI+b21PBwZyAyAbuCKSOkoaVi9baaP05zGtTAhASCVVjmqFymVzq
         rWw6xVYYPyLlOppxCUXkUMvB9pNoi2h4ro9Wze047pZKgKLzENCm0Rks7sbMIfPcSk5I
         E4bNXVQPSTh+O3LEOhAAHtr+5zvdlsuygUlDZKhqanPf7VHQAMZxb4LV1CzBq6lXZhP1
         8++68AZsLCLakdvYAuftmtuw2tWPOtvB76N37cowSpQe3Dr/4sfNoWgbFYFludr4/jDE
         c7TV08ZiUgV2pCYZNgubinkMYNHkjv/84kzFxMA1h+ESdpzk9HMO8d5Q2BkjcTUqyBS2
         C9nQ==
X-Forwarded-Encrypted: i=1; AL+hErFlySPKSmBivlpr8RC6OYkyI0CXCYZQ3BxuNExNIxwaXLUC7AAAD+FetU2xCavbh8GhDDYsU+RSFn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsw7QlsGHx4etwd2kPA16aQnADMXc+E5ltNEaN8N+9MTH4nsCp
	X/rznINQ+QqbHQouSRrA+O8HMdjahMeKXlYMZMyB0qfzMF7iOynWYoSn2Khcki46f5REx88nGFR
	UJa/9Md9wJCxxLDNKZPYocFS6e7DBMvU=
X-Gm-Gg: AZFdTZfchuPhR/6Io4n0o2CqeOhn5rZs2vVw4IfpKWiRWHzD79u4R23hEwf3LruKkxS
	N/YX1m6X6OhdPUxoklqCge3IXkyzS+nWQs2q+UoYhYkKAfzLzdlEiNOZv/UR+Y2iUlZZM7fyGu8
	QuvWbZOvLx6xeBuMW9fLgmxW29L4PlK8xCYh8pd1GeGah+lUDuX3cZZ2wjqr1eYrPMbdcC4xZSK
	SSkYQSV4BYmWW/rbwiaCqWwPikHbUm6UGILBq69km0B9HOt2CCSZYxtyg2jSlZ4VAP9DFVy/mMD
	yhkf4LV3pooGSF5V0q92UcjATcBUbZLmCSmkYM8gUkHcSikMwT+ZIw6KiFWgqe2inXcfjKKmHhc
	iN/HXswRuTHSCyGGgRj34SJ/KXntDqnHcmRL93VoUepB9UUbHaIx8e2kEXo9PoOIm1tCLPyBaMC
	m9Sn413ePYO2qounlQ/CGsYAneHBEmMeIBme22uOm9st9eTnFCIl2kayCrqbg6TKF43mMJRV19Y
	zTEkJ7TxQ9aE+9Ed0bOaEPsPNmbHpIflnXwJZbmAw65PGuvsNB7f8R4WXqf5xuktqQTm5WtOodj
	jzpRzYQXlGRTngIYYQ==
X-Received: by 2002:a05:690e:1919:b0:682:f1b:680c with SMTP id
 956f58d0204a3-6820f1b6a9amr5744454d50.35.1798459316680; Mon, 28 Dec 2026
 04:01:56 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com> <20261228112652.21317503@jic23-hlaptop>
In-Reply-To: <20261228112652.21317503@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:01:19 +0200
X-Gm-Features: Aa3M54rTrtVoq80pDXNL2DO73ViIgIvMGAanHyNvumClvFGdJ10a1ugBJRtrh8M
Message-ID: <CAHp75Vf5zCyiwsRDi4kr7WBqCK2amL0Gi68bMqP2tHnE7598GQ@mail.gmail.com>
Subject: Re: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:27=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
> On Sun, 27 Dec 2026 05:55:08 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:

...

> >       struct fwnode_handle *fwnode =3D dev_fwnode(&dev->dev);
> >       struct resource *r;
> >
> > -     if (is_of_node(fwnode)) {
> > +     if (is_of_node(fwnode) &&
> > +         !(dev_of_node_reused(&dev->dev) &&


> > +           platform_get_resource(dev, IORESOURCE_IRQ, num))) {

This might issue a warning message if there is no i

> >               ret =3D of_irq_get(to_of_node(fwnode), num);

This looks like fwnode_irq_get().

> >               if (ret > 0 || ret =3D=3D -EPROBE_DEFER)
> >                       goto out;

I believe if you invert the conditional order, you may make this less
cumbersome.

--=20
With Best Regards,
Andy Shevchenko
