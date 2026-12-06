Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595187;
	b=ZdvqGPoI918XaZov+LWSSLv5a4s0/NySOmB9iUKLtU7+TakhsnPjQPBSTMHuJ9JXRPWz
	 P5TcoXsVEgxvSFvQTKivT3GYEkyKYjhyf9RphR6Kfl7nbi/uj+zZ/cO2zm2c3uuxoNbzz
	 L56QRMXgazjRqn0AI8uj43/ayYRQfyna7wCwpDWiBpVtI/P3x8QlJbphbczhUcfJOTiKz
	 quRuaa1YLEh+Wy/1JUfilwbQiplnyRqxqP2leZrKjhj47EACtlqfF9QuEwgOu4SDwWNHQ
	 O/NH3m8+jsbN4ZTSNJfHTp3UVCyIQj5b0QGicA7QEumzqH+SxWXVySrU4l5xtDW4t+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=YFumOlPIk3kgFcUd2KVe/HtgL735KxbjCk7zPYFNH74=;
	b=opLj+xMZM7+G5GQ/AsWs8LiWEcwKzIePZJSCHMZVzhS1Wspn/RPNyitNeexBjqJn0L4A
	 ZZLAxsHgzUtusFzsx+6jcWosxs/+N+xT9/pqlGwxFi8t+M3sreA1GiDs/iWYh4XNk80He
	 8aUSsBfqh9eY2tdCKWPAbmwePUGHrL/HS+Udjx2jhA/vfnka/fxL+VQMtuj1BzGfmfS36
	 uzmRebMqyV+1zeIjtPbMw8L1yN+wMUkogiUy440UBrly8qDROQNOL7sqcSHAS+/3SCMjE
	 KQgtN0XU/ljKRr2FwfYgn4zKXQG8bkUCR+ZRxoBsCufRmiJHC4VwqI+Sh0LazBuap/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzmdBwI8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA34606A31F;
	Sun,  6 Dec 2026 22:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzmdBwI8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56B5C1F0092B;
	Sun,  6 Dec 2026 22:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796595186;
	bh=YFumOlPIk3kgFcUd2KVe/HtgL735KxbjCk7zPYFNH74=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LzmdBwI8oolNld6+sHxCyj4AhO8eL5Xkp75brEPWc1RIRnC3j4pNgNFk1kBqJ2Cg8
	 PDKv51CLCLOLiISd75fNq8ifkOOiCuTHDT7fyR/TtHUBPhwBc8d+xD5gCmyE1Rk+dO
	 xoJJGn91PJAHtbRBXfCjzXedLxIzoFXPSfWNFLR+HOfxfLN2pY8WOiU5VBC9uxTn8h
	 HW6CG7/KuuG6PZKKBbR/phUDhq1rY6cLW024tXxheUZYh+3zeBTrzbXWkNwlV9eXas
	 6SDw+d36U24QrfJkKxQL8M1yB0mZu9kt8aCiEBJ5OWv0i6InvDhWz4Zxiuk7qMm/qd
	 9Ax+b0lK8m3fQ==
Date: Sun, 6 Dec 2026 22:12:57 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Donggeun Yoo <donggeunyoo.kernel@gmail.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] iio: proximity: Add driver for ST STHS34PF80
Message-ID: <20261206221257.566c5d33@jic23-hlaptop>
In-Reply-To: <3D4803A8-74A3-400C-BD19-5F8EC604CDE8@linux.dev>
References: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
	<20261203005055.26666-3-donggeunyoo.kernel@gmail.com>
	<3D4803A8-74A3-400C-BD19-5F8EC604CDE8@linux.dev>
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

On Mon, 7 Dec 2026 02:01:16 +0600
Siratul Islam <siratul.islam@linux.dev> wrote:

> > On Dec 3, 2026, at 6:50=E2=80=AFAM, Donggeun Yoo <donggeunyoo.kernel@gm=
ail.com> wrote:
> >=20
> > Add a driver for the STMicroelectronics STHS34PF80, an infrared sensor
> > for presence and motion detection, connected over I2C.
> >=20
> > Each read triggers a one-shot measurement. The driver exposes the
> > ambient temperature and the object temperature. The object temperature
> > is not linear in the raw readings. The driver computes it from the raw
> > object and ambient readings and the sensitivity stored in the device,
> > as described in AN5867, and reports it as a processed value.
> >=20
> > Presence and motion detection, the interrupt, buffered capture and SPI
> > are not supported yet.
> >=20
> > Datasheet: https://www.st.com/resource/en/datasheet/sths34pf80.pdf
> > Assisted-by: LLM
> > Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
> > --- =20
> ...
> > +
> > + ret =3D regmap_read(regmap, STHS34PF80_REG_WHO_AM_I, &whoami);
> > + if (ret)
> > + return dev_err_probe(dev, ret, "Failed to read WHO_AM_I\n");
> > +
> > + if (whoami !=3D STHS34PF80_WHO_AM_I_VAL)
> > + dev_info(dev, "Unknown WHO_AM_I: 0x%02x\n", whoami); =20
> How about say here something more conventional like unknown "device id"=20
> instead of naming the register? Users would have to look into datasheets=
=20
> to know what's "WHO_AM_I".
> This is also, I think, serious enough to at least deserve a "dev_warn" in=
stead of "dev_info"#

Nope. dev_info() is the most this should print.  If we are hitting this we
mostly assume that is down to a new part that is fully compatible (up
to the WHO_AM_I) and hence using a fallback compatible in DT.

The print is just there in case that isn't the case.

Thanks,

Jonathan

> > + =20
> ...
> > +
> > +MODULE_AUTHOR("Donggeun Yoo <donggeunyoo.kernel@gmail.com>");
> > +MODULE_DESCRIPTION("STMicroelectronics STHS34PF80 presence and motion =
sensor driver");
> > +MODULE_LICENSE("GPL");
> > --=20
> > 2.53.0
> >=20
> >  =20
> Best regards,
> Sirat
