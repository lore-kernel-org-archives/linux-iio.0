Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631807;
	b=LCLUjOGJWwXsHqXKi1CEnMgYgoCx8nozZ8gvftEUQVNF+GlywIZy54pR21qPawGy/yI7
	 JoGRnuwafMLUiQphIybFuU6JF+1kBLpBFxdGeqhm/l/jCtHBv/IX4UWcUxskXyT1eXZts
	 U/1Pb8tGam9rLpu2lAnYDuySM2EO67adHJvY9u4nkys4rNLPxMTyVEUeqQwQaVdsH/Acx
	 dVNonxuq6Z+MhUjHkDKmXxOIMMj1PquCBCoAveX2ArY3CpbUIrTePOFmOOl60R0L/8eZ6
	 80WsBxbhq6eabpMsMYLIAbZrSXvy1B8BLQYcHSno1Rp0eKoLy3ZDuvyj20Z8IMx8Uww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631807;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4zDAUKYfJ1kzw8XLp94JIGQyfy2FC+V9KoPVC6isFi8=;
	b=cqX/k5lcGCyAROQQVutXY+fsPpUsl0rAlJDZboztkmCxtPZcPNWTwEj0vmnXORLDa8Kq
	 8k/ZfEC9mMqwdnMmU8Qy6F7zGORDaN81lPOU7HdN9odaxDEd+RazXZHFRD2vXAV5LF1hC
	 KmBKeyH7ZOP5oBUf22P56crQ5W24tZBanLMMwOuL5YoZMEkfkC1yx12YoPdMjAyeDIhjv
	 ifEz3m8tg+YMxqMnm1pGALlsdLScN1oNZzAnFb+ogxS5rGbzqG+JPoE27RCh24LDYhgcy
	 Y7L5L7EqI4LuD0hXUBpuyaexMs5X/H9olBqxf51jf9/CsKF8x8npjTsRSYhiiawhNFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPwmHKHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF7D606A31F;
	Wed, 30 Dec 2026 11:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cPwmHKHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83A131F000DA;
	Wed, 30 Dec 2026 11:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798631806;
	bh=4zDAUKYfJ1kzw8XLp94JIGQyfy2FC+V9KoPVC6isFi8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=cPwmHKHiGTxuo75SjgV78ROWcSWJh9/qQpMahwldxH8fpdItHHvaQ85+6UlBnkW/G
	 diEEdgdn0ksyQiz6HsAIb69w8yqmmnRh52EAgIObBNBVS/2J23qyHVYZFIZ8h93Tfy
	 nvRcOX+CF65lP/oS0ZiqGHZFgkv7xSQl5ZzqrFCyQ0Uw3ro5fGRasjBGPnaZ32slM6
	 AAs9huvZFIQ9h03BhNyGAe7mTHRyxJtJDaL9bsQp+R4V2KxhqGv3KsbVB6o0WaRxCK
	 i+JaUad2qJUWcQKlAqvgbZyVKMjINwjo+k0piDG76C/dts/7IPo+ySmaQPZBTc1R2w
	 OkwilpqBQW5bw==
Date: Wed, 30 Dec 2026 11:56:38 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Wong Steve <shyckless@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, sozdayvek@gmail.com,
 nuno.sa@analog.com, dlechner@baylibre.com, linux-kernel@vger.kernel.org,
 andy@kernel.org, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: apds9960: Disable runtime PM on probe
 failure
Message-ID: <20261230115638.4b1405d7@jic23-hlaptop>
In-Reply-To: <CA+X8SdgN5gnR+106S9gspW-285TGEZEhRoOSOge4orFOdsnY3w@mail.gmail.com>
References: <20261213-apds9960-v1-1-969115b7febf@gmail.com>
	<ax6mAljFY9q-g094@ashevche-desk.local>
	<CA+X8SdgN5gnR+106S9gspW-285TGEZEhRoOSOge4orFOdsnY3w@mail.gmail.com>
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

On Sun, 13 Dec 2026 22:26:17 +0800
Wong Steve <shyckless@gmail.com> wrote:

>   Hi Andy,
>=20
>   Thanks for the review.
>=20
>   I will move that line below the "---" if I need to send a v2, and I
>   will do the same in future IIO patches. Jonathan, if you take this
>   version, please feel free to drop the line when applying.
>=20
>   Best regards,
>   Suyuan
I tweaked it and applied to the fixes-togreg branch of iio.git and
marked it for stable.

Note that branch will be rebased on rc1 once available, so there is
still time to easily take additional feedback into account.

Thanks,

Jonathan

>=20
> Andy Shevchenko <andriy.shevchenko@intel.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8813=E6=97=A5=E5=91=A8=E6=97=A5 22:04=E5=86=99=E9=81=93=EF=BC=9A
> >
> > On Sun, Dec 13, 2026 at 10:41:28AM +0000, Suyuan Wang via B4 Relay wrot=
e: =20
> > >
> > > apds9960_probe() enables runtime PM and takes a usage reference in
> > > apds9960_power_on(). If a later step fails, for example because there
> > > is no valid IRQ, the error path only calls pm_runtime_put_autosuspend=
().
> > > Runtime PM stays enabled for a device that has no driver.
> > >
> > > If the probe is tried again, pm_runtime_set_active() returns -EAGAIN
> > > because runtime PM is still enabled. The error path then drops a usage
> > > reference that this probe never took:
> > >
> > >   apds9960 0-0039: no valid irq defined
> > >   apds9960 0-0039: probe with driver apds9960 failed with error -22
> > >   apds9960 0-0039: Runtime PM usage count underflow!
> > >   apds9960 0-0039: probe with driver apds9960 failed with error -11
> > >
> > > Undo the runtime PM setup in the error path and power the chip off, as
> > > apds9960_remove() does. Return directly if pm_runtime_set_active()
> > > fails, because there is nothing to undo at that point. =20
> > =20
> > > Found with a static analysis tool and checked by hand. =20
> >
> > This may be moved to the comment block below.
> > =20
> > > Fixes: aff268cd532e ("iio: light: add APDS9960 ALS + promixity driver=
")
> > > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > > ---
> > > Tested in QEMU with i2c-stub and no IRQ, binding the driver three tim=
es.
> > > Before the patch, the second and third probe fail with -11 as shown
> > > above. With the patch, every probe fails with -22 and there is no
> > > underflow message. I don't have the hardware.
> > >
> > > Stepan Ionichev sent a devm version of this fix in May [1]. The review
> > > asked not to mix devm with the goto cleanup, so this patch unwinds by
> > > hand.
> > >
> > > [1] https://lore.kernel.org/linux-iio/abf95e4e9a43c08ce429578ea067155=
ff5178d73.1780051096.git.sozdayvek@gmail.com/ =20
> >
> > Code wise looks okay,
> >
> > --
> > With Best Regards,
> > Andy Shevchenko
> >
> > =20

