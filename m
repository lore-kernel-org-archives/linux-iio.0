Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797297875;
	b=ijaJ4EDmX5g2sFudGQB//74VGmcVgs3fheVEA0TzxtaizZttSTJ0pgdeyjeZGP5M8JWN
	 T2UgMCE1EYfUs+QRpqcz76eaLKWVg5fEKHN+cfvnRTZNBhbfvcIa1UYXQ4jk/bILVMWuK
	 VUAjcvNhHMJnf0e1tpLqUJ5JeIVC0ezQUrmtugYQll+Y6Cobgh8c2pt6TrSWtU8+E/wtO
	 JPGv43P7hB8Wn2nofcE7fkFG6rRxM+Eyzgh77bv+KdJhIJrDWAChjGH1B2DeflwITljfc
	 0RPERsi0gNZ/okbNb1QATTAqCMTKi8SmzF2XvX8eYHdwndN1vs+mVFzW2wpTh2N71Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=DGPg2Xv8q7aO5h/1tq85J0DvHHEx64LWfa4+Dh6XwFo=;
	b=TMhRQbmBZBldteGxlA69Si3MA3yODy24+EyAxSq7PRWu4VsuR93MqcCKhHtEw4W6g9jn
	 Wz+Im8aoQkqAceTwm43iR59pJZ6mOE3TdzmhcY0wysmkniplcazFcKEDj8oe6JOBmS/Qk
	 6lNTVxrPbQHi/OSUmx/2LEOpyISyCvXYSBazTq1VSQ0sI6IxXS+GqJYvYLU75BG8yeO09
	 qlD91KmwS2to7LKv+kVbus+vHI68KoK0yf+GPPln4fwkZjavbqOBHJUu+fa166xRSgIYU
	 NgLyv/09uou6b5q4rD3VZrlQ238vuOzmgZU5O8SZqkpQiK7xGayczYYjUKJbN91euBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPOUIWhO;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D71606A31F
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 01:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPOUIWhO
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dbbe2c9569so37588137.2
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 17:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297874; x=1797902674; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DGPg2Xv8q7aO5h/1tq85J0DvHHEx64LWfa4+Dh6XwFo=;
        b=bPOUIWhO3ISZMmIf0bLMELdDryODGvlQv48eT1QCTWlx0cSTuvT+ms0+hZ/jlPCCUc
         V4i6umnNWFr2+fTDNaKt5H2kqQJlCu1bLbq54K0monG/61Yy2eLwjJaYekrJLWZFKdbj
         y0/11pYfx5L0VFlXqke0J1cXQ68cJrCNCPqwfYNAnjzgNEn0aVZnHHaloiD0yQi3b9ZU
         5TH5nV74PjPcpQuR2XmJLHb4pAP1BHx7R8c7q6mse+zGmVtnqlyNkLijV9vGkO54zOuw
         qHaxGYEE4moCceIS3LwpCyAdEhBN+6OlUr/3MFli+o8JlvDu5SftluLqMFz84LT9slkL
         fEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297874; x=1797902674;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DGPg2Xv8q7aO5h/1tq85J0DvHHEx64LWfa4+Dh6XwFo=;
        b=ZcxQTon6W2HiUFMKvRo/5Xhh485yPsf6d0Ap690Y4PHoBRUFZKhGFdgMjK3LE6OdVR
         0E7VTFZdbBECecApdaNM9QWpmX+PAz0479lPRBr57zigFaghEBBZJppdGmh+FnCGfdSI
         SqfQjP5UmNPZry/8t85qi1cOiiLIAASJrHLdB+Lw/4svc4q6rFMLsysOPdheTvmjqTHW
         s7siBFW4oAy879uqgK0blC3mJyGD37VxmTlb5+SYs1qj3JETOIu9vWUxboDSRBrLKnl7
         tTnUkFG5eVy4ZvL3zcpsz6xw1bQrh+eId8BgmvXGyLUCbNhRSHLV+E+jITmDbcdqEF42
         HpIw==
X-Gm-Message-State: AB4q+uFqzDQUYlTe88cewd03LNKe8SPCkYq55ZV+1xrT8Cyrmi6oy4sh
	4pjXR537MwtHXxWrE7siztMFULZFfxJPeHFimUDq24CkReGhhn4ZSq/7
X-Gm-Gg: AZFdTZe7AKtnqlzqrvmJTscWO6a5yVG6i4ccJdxnuumBLu04LLybDwDx1vzDran/kt6
	IgsJYhmL8vgXiDG+u1PS9/MyIRxLX6ME27+af/44OFes1purdpm6g0mELKqz6rA1txzwvMQgCmr
	7oCWmekWFKiYQGjjM16GpEFSGYidud9rnjMOTgifY3MP3o8FTyMx0Umn86PePjhVA9UvMLgsvR+
	8nqLcfhX4JuFYEki9c8pTmpxT0tcGZOoOfguEubKjliVgqAoGhkKG/xVloXJOEWUlcFMUWwbrws
	H7hh833u6lYDrO/zfkbyX3AahTo+bQHIlBNp/CkXSGD83llf6zIuUMqJf4lvoZOCxH5ibt4d5nS
	lGrU7/iacB7ikH/oh0r+46Rz9JmHgTgpwPIcnbfGF4TeaHFXl8wQdNYaDrIQxhMi3fUJT6AewF4
	+Uo69A+BNBgVoIUcpI5GobkOZIziWqhJXtPoylQotSDgf3OY2pGcOFz2X2bLX/wY7mFsVj/4e8f
	weO5vFXUETEMAdvdq4oMDtARYg27+x7HggnEGZPkK3enUT3qsWSmdBe/W9wTfoA5GrbKfYo/FtL
	8TQFe0xiVkFAYTKAeXDqv2enrXFDILB8KC7S9qFIqmny
X-Received: by 2002:a05:6102:689a:b0:7db:22d8:bbba with SMTP id ada2fe7eead31-7db8df1f501mr3720119137.11.1797297874073;
        Mon, 14 Dec 2026 17:24:34 -0800 (PST)
Received: from localhost ([2800:bf0:458c:48a:6bb8:e2bf:2c5:d7fa])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a170204b17sm118148241.12.2026.12.14.17.24.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 17:24:33 -0800 (PST)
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
Date: Mon, 14 Dec 2026 22:24:32 -0300
Message-Id: <DNKWX7XXP9IC.3PZGJTP71XML2@gmail.com>
Cc: <linux-iio@vger.kernel.org>, <devicetree@vger.kernel.org>, "Chris Hall"
 <c-hall@ti.com>, "Patrick Edwards" <pedwards@ti.com>
Subject: Re: [PATCH 0/2] iio: adc: ti-ads1018: add option to disable DOUT
 pull-up
From: "Kurt Borja" <kuurtb@gmail.com>
To: "David Lechner (TI)" <dlechner@baylibre.com>, "Kurt Borja"
 <kuurtb@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski"
 <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
In-Reply-To: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>

On Thu Dec 10, 2026 at 8:12 PM -03, David Lechner (TI) wrote:
> The ADS1018/ADS1118 have a weak internal pull-up on DOUT/DRDY that is
> active while CS is high. It is always enabled by the driver today. Some
> boards may need the pin to be high-impedance instead, e.g. when another
> device on the shared MISO line drives it low, or when the board already
> has its own pull resistor on MISO.
>
> Add a ti,dout-pull-up-disable devicetree property and support it in
> the driver.
>
> Since this is the only configurable pin on the chip, and pull-up enable
> is its only setting, this uses a simple boolean property rather than
> making the driver a pin controller. There is precedent for this in other
> bindings, e.g. adi,tmr-pull-down-disable and cirrus,tip-disable-pullup.
>
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>

Thanks for all these improvements and fixes!

Reviewed-by: Kurt Borja <kuurtb@gmail.com>

> ---
> David Lechner (TI) (2):
>       dt-bindings: iio: adc: ti,ads1018: add ti,dout-pull-up-disable
>       iio: adc: ti-ads1018: support disabling the DOUT pull-up
>
>  .../devicetree/bindings/iio/adc/ti,ads1018.yaml    |  6 +++++
>  drivers/iio/adc/ti-ads1018.c                       | 27 ++++++++++++++++=
+-----
>  2 files changed, 27 insertions(+), 6 deletions(-)
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git to=
greg
> change-id: 20261210-ti-ads1018-dout-pull-up-5a7eb8afc6f0
> prerequisite-change-id: 20261210-ti-ads1018-vdd-supply-5056ff5fa922:v1
> prerequisite-patch-id: 68645f0d8f63c50ec5e774737443895585fdaf4f
> prerequisite-change-id: 20261210-ti-ads1018-temp-mux-e36cc8d9b72d:v1
> prerequisite-patch-id: 116756deab45f8b74385b44af484d97532fd98d3
>
> Best regards,
> -- =20
> David Lechner (TI) <dlechner@baylibre.com>

--=20
Thanks,
 ~ Kurt
