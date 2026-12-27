Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384641;
	b=tylBLBWe/o3HgvC9oiwvcGwv5gn0aaHSm666hZRkidm7C71Owr0Sr/ZZOab55hXwkOIB
	 VKNP2qFOenmhRTlvTgMiiDcGNu75hU1JhdILK4IRfrJtPi4UBWaDLdJpk1eZAiNR1oR4m
	 5usQB171fbXttiNNZasfh4r018jxuKbWWriymEEDt1Hf3tpB+7TfdN8hHZqDrd7nFjtbE
	 1DjXhBe3eAgboe931uZL450VkjtNNS7WeYifiNtRf+KZN8Rtja3J2ptq06fXQ90DqRQvU
	 SNuUYtBNDUOmNXvwhBxcw0BliGPII6/XFPd0cvM1u3HbSIrP63heww2mS1v5WOcpXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384641;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=REMT6+qFGnXXjM++dSUrJHg7zvGoo+x8YZJL2GrvOrE=;
	b=S3i93op1dft+vDE95dvChoSMQeQOVupNE1euioWsZvi6AzjxszTg0xQ7ScUNUn5QNz7L
	 iAsyeZPi30n7keMrJL88nnqWIdk/Al40QwhUyihvKkG4ZRc5H18DWp91thhOizLRSDOHh
	 mHV5ogmnlbRDRzIYy3w+4x+K+Po5l+euwyxxfO2kcotXdfMRyJNTOAHFFGWNNSGSxy8HU
	 yVzHvuBSaZYORhF7+adHi4DEq10u9XQ+LRSh24mAd/XT6JguHg2Tn6zaBXVr+47IqWgYO
	 SFgRzaVCTOashN8GnSRYiWqLlmJnNF0uiR1cXIP2vaD7CCEl7ouSkFAy6ILbjd0r8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SMgZBcnK;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBDC606A31A
	for <linux-iio@vger.kernel.org>; Sun, 27 Dec 2026 15:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BBDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SMgZBcnK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 12EFFC12D42;
	Sun, 27 Dec 2026 15:17:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 28B1C608B6;
	Sun, 27 Dec 2026 15:17:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AF9FB11550051;
	Sun, 27 Dec 2026 16:17:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798384636; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=REMT6+qFGnXXjM++dSUrJHg7zvGoo+x8YZJL2GrvOrE=;
	b=SMgZBcnKUahfHQLiASGdMQ1LXht/o4qfgO+VQbHf5CsqzmOD1Qcm5Z4xa/sLmCADmmdNIc
	nHaYSRRANImNHRtWn7b85qYrKLlZoW7Ok2TicADjjg5noNKMdwfzmn7nmU51phwbt9HxCQ
	0WVaJg275IuFJRk7QizgICny+e2fOawAZYsrF378AafV1Oq13RTjy/0859tcAhyi7cwU2i
	pmyG1w3bmzjq4RXt5I2XkxNNOnFekn0/Kk5Ev6JkVJBmcIVkpABgpVFkMu9B601HIGv+cp
	uyjNHFWZqJOhH0o9iTOgN9UlzodNEbrVo3BmWxj7oHYoc079rGvCGeY9lfaYAQ==
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 16:17:12 +0100
Message-Id: <DNVM5AT1A242.NR36QTJNC6QR@bootlin.com>
Cc: "David Lechner" <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, "Andy Shevchenko" <andy@kernel.org>, "Kevin Tsai"
 <ktsai@capellamicro.com>, <linux-iio@vger.kernel.org>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH 1/3] iio: dac: ds4424: use devm_regulator_get_enable()
From: "Paul Louvel" <paul.louvel@bootlin.com>
To: "Jonathan Cameron" <jic23@kernel.org>, "Paul Louvel"
 <paul.louvel@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com> <20261218-iio-devm-regulator-get-enable-v1-1-b00a80ef4864@bootlin.com> <20261220163009.63e51669@jic23-hlaptop>
In-Reply-To: <20261220163009.63e51669@jic23-hlaptop>
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On Sun Dec 20, 2026 at 5:30 PM CET, Jonathan Cameron wrote:
> On Fri, 18 Dec 2026 10:17:45 +0100
> Paul Louvel <paul.louvel@bootlin.com> wrote:
>
>> The VCC regulator is only enabled for the device lifetime and the handle
>> is not used after probe. Replace the manual get, enable and disable call=
s
>> with devm_regulator_get_enable() and drop the error cleanup label.
>>=20
>> Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
>
>
>>  static void ds4424_remove(struct i2c_client *client)
>>  {
>>  	struct iio_dev *indio_dev =3D i2c_get_clientdata(client);
>> -	struct ds4424_data *data =3D iio_priv(indio_dev);
>> =20
>>  	iio_device_unregister(indio_dev);
>> -	regulator_disable(data->vcc_reg);
> If you fancy adding the devm_iio_device_register()  / drop of remove
> entirely for your next version that would be great. No problem if you
> want to leave that for someone else!
>
> Thanks,
>
> Jonathan
>
>>  }
>> =20
>>  static const struct i2c_device_id ds4424_id[] =3D {
>>=20

Would it be better with a separate patch ? Or I could just rename the serie=
s to
update the drivers to devm_* equivalents instead of focusing on
devm_regulator_get_enable() only.

Thanks,
--=20
Paul Louvel, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

