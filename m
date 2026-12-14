Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214324;
	b=K+DEmJx84iqL9uvILbSLXgZHgzSh7/8qJHZ8Nj90JO0JUvjdIH5blQBf8YvIz5AdxU03
	 9L34kMxgaK8L0HUTqiyBboWr3544VCVlzSg/t8AiE3XEwtIl8nVZhEqDBUdnKBVTUiDqk
	 fZVWgfnrIlWgqtlm4utiWbiW1kMuVxrneTIPs8Up3H9boRhHPHFZEGHPVuKfrlIOieub2
	 xAwaxCt837scqaKUBhNXPCrUX871jUYYX/QM/rKueZLWy/rf5mUlsSS3jw31y2AROPOuJ
	 oW6oy4VLv01ur9D16F7Y77/d70YyrtReyxyMMoFJZTK11eV8VLMX+rgLzI4B4gaC4Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214324;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uJw7Gwx29AWFa/6kZy64ujzcXtNt8bgxPwknvnQDMYs=;
	b=iXfCqkCVxjcjAJ3/QrtiPnztuhtyQRPBbwlcypxJg+KqqilOYLrJ2jvGvOl1P40hoWAD
	 w0HGw5Hcu2mQqg2tWljtOx+ydHH4sFgb8+sMoc4p+JzaPY4SzFHPzhHCokLVe4dgy14pu
	 Rv09r461derZZG6iYD/jrt4HCmZxrsp2SMvjnymoG+KigJulE4JenuDZKBARqJIPL0fgW
	 o1hnRypYruauup3KDb4Cexrgtb3vXm/aJKIQXcDa1/wh671HX2PsRUsNkGKwF7cRqJwK6
	 bxW5n6NcvgvQjSd/UZFHvYUIqMV2ywAReWTB8rB6stFHFuHDWH7TTgsfj+1mMp3x4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su8IPrsp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE958606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 02:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Su8IPrsp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D86C1F00936;
	Mon, 14 Dec 2026 02:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797214324;
	bh=uJw7Gwx29AWFa/6kZy64ujzcXtNt8bgxPwknvnQDMYs=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Su8IPrsp9Gsi8IjXzjtM83i4XHkjynfSYil+Ol6qNZk39lZkPNg3d09moI+2VfFBO
	 LA4VWhfZUv4Y6YEvmDsOLRYcYe0ZHGt28BW9LYHpPiqvH584UNsOImM0QJvMG9bJ0+
	 SHFuifoxsNID7I5WC7/3jU+xNF3XcAvmgPGEtWfA2cYdcJWmRBkph/+6QSP+87aabm
	 go8Yl4XPARJhi9B3L/x1Kd/nwdAka6ZatJZp5goBdaahcOYB8v6ZuVwnZyTY3bEF5v
	 Z2Btsl2nzncLCDTazmDuIlDJ3dTUGIIGA7VXxPCRmLblfWAd7TrVr5URR1RtV1cI8I
	 8TXfLNWjRySOQ==
Date: Mon, 14 Dec 2026 02:11:57 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>, Matteo Martelli
 <matteomartelli3@gmail.com>, linux-iio@vger.kernel.org, Andy Shevchenko
 <andy@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Victor Duicu
 <victor.duicu@microchip.com>
Subject: Re: [PATCH v3] iio: adc: pac1921: Reject negative fractional shunt
 resistance
Message-ID: <20261214021157.261b9732@jic23-hlaptop>
In-Reply-To: <ax0tqahWSC1V16i9@ashevche-desk.local>
References: <20261209235109.34360-1-andrescgoncalves@gmail.com>
	<ax0tqahWSC1V16i9@ashevche-desk.local>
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
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 12 Dec 2026 13:19:05 +0200
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 09, 2026 at 08:51:09PM -0300, Andre Sciarra Goncalves wrote:
> > pac1921_write_shunt_resistor() already rejects values with a negative
> > integer part. It still accepts values with a zero integer part and a
> > negative fractional part, such as -0.120 ohms. This results in
> > negative current and power scales.
> > 
> > The scale calculation (pac1921_calc_scale()) uses the shunt resistance
> > in micro-ohms as an int divisor, so the value must be greater than zero
> > and fit in an int. Keep returning -EINVAL for zero. Store the computed
> > resistance in an s64 and return -ERANGE for negative values or values
> > above INT_MAX.
> > 
> > Tested in x86_64 QEMU with i2c-stub. Zero is rejected with EINVAL,
> > while -1, -0.120 and 2147.483648 ohms are rejected with ERANGE.
> > The rejected writes leave the shunt and scales unchanged.
> > Values of 0.000001, 0.120 and 2147.483647 ohms are accepted.  
> 
> Yep, now it looks good enough, thanks!
> Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> 

I was a bit on the fence for fix / usability improvement.

Anyhow, took it as a fix so applied to the temporary fixes
branch I'm using until upstream catches up with
char-misc/char-misc-next.
