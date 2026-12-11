Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002391;
	b=FWU4LjVPRH/9zmczzloh5iR8a8yND9hdLMVcCQ6NGJkrPsFjysonPpc//L7Z+Tw7AO6H
	 +eGZb9DHMCUAMjHALeqhb2hoYgr8kdG/mN9AoT587TO1TXmVn27DAD9adxDkQLiU4dcjJ
	 PSVU0RnfhT+peMlle1YPVcN57yKAXj9a8ljds5wR7FugujBgw9JaU81zgQcuZEA+WGrEl
	 sfdvyHu01JF0n6LrG3/X5GNy2Jmcq0fLg7AOqgxP+TXELp22mUmk6XOLYUNJqyHIDY7KQ
	 qTR8OqADxy7qwZSEb0kdJdX10hEM+HU2pNW88CTr3cEhavMW+aAl9oG0wl1B0x24tzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
	b=OKK0TqPYwP+o+L6NqmGaa+VC3ba2QCzSG729qEOs+JA6ndGCto0YsSHNioGR6I3WMZV6
	 JWVnxUihcsohzBYOZX2BTwZB4cz6IG4sueSvjITadLqAozVtyplw9VK5sjL4gMLQU/Kfb
	 bWHg16wq3FzfZ79uKgGgwmnLzDgm2T93Jw034Sc14bdAzmvTP+MxgMlmrAQdsmrztJhe5
	 prDzA8anDepJdGL6wOVE4O/CEalQbMdzzYVUHUgnJbA4/QORlj4Km+ZkoVqw+WUqkSa2W
	 P8qrEh4nD4tOoUNUFLfLTYwc0PyGEhvWZPMMJd0EUvhmByMYeQLo8PAXDj0PMbdWkXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fHyGe56z;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63E4606A327
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 15:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63E4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fHyGe56z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso4692245e9.0
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 07:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797002389; x=1797607189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
        b=fHyGe56z3X6M/fT/hngjb8v6scI9LV1+dETbGYjQz2BOlSB5d59tWqIOBS1YV2vjYi
         ciC98GplfT1TAEruIuR2ES+noZ4guupV4DDpJgry509CVW+8vKfC9xR50XUFujQ04Cqc
         od0U8nPld7LaeXkhFbwMNFbzsJonIgMRg8JkDNbe3EutGVAxRj/y9sxv9E5POW4hnFbH
         IeA6RoYMow4xWgpPRIBecG3wqIRscGeYghDc69T3dfZq0rDendJRRrfog4g9iFI9H6Bm
         LFJjbtT97p0WGh7AbJG02FXkEjCvQxL7UvzvLXU20I0z9P/loVuZhLXslWAZEAra18aI
         lqkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002389; x=1797607189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
        b=ujquH++Qq9bwB1FYI+5ACrIKmLCRIqkQKCAgpeKcnrMEr66MCXbmxWxerqwdZWokl4
         n+9mCrWXTmXlb3RgtBNKKpjE7mMvuNvUN8ZPwGxCF3eNJIzkx4CXmwrwHg2q+HVxXbG0
         BxrVNv4i4FbVx9LEHxVhc2pxzF00pK4tQA2euE/WWceJy4GsCrBcUR0Dn4EFaCjYRAqT
         9hvxH7uSjBygiDo7mG4Ns8P0AXZsHEqbZeKow5nVJhKA78ye157l+sG9PDVPc/jkHGmX
         kpCQL3sTSopIhAywknXIcbAG0S8gePv4VMMUdwS5RXkamgK2CQs3HefQcJbAdEhi2Obz
         5WyA==
X-Forwarded-Encrypted: i=1; AL+hErEWFT0TI6geLLqnpaAV7c20Yu6Evx19iJjST2XFWfrcbsM3+LB/WyDX+VBk3Stut+v7xLQxxp49i3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+f6aC9fWpVM/OyZJT+qcvYsaGr95SZcyVbbJkIvK7DYyDEyC69
	qFaJbXh7e9nJsZpNwkS5VKEthYWEfdN+3u44UzlLVfCJwRuwRtEJ50A3Cipc1sAz5mk=
X-Gm-Gg: AZFdTZc3fFTtfy2UpBFQwDjbFLkSlxUp4mHjFjq7J4z8IxAdNM6qBK/entOBAxz+FKq
	xpKLpmOX6yRsda7WESSfS2jiMbbqTXv+Gr6XMrkBxKyUwP2xyfKcIKJgYm3if9w5ZrcEu94c+ec
	PkUJGqhPoSnvJaWG4IbWFRAZqb6ZPiLvOZ4CRo6z/AWPzEKTGqMQSd9kWcRiXVpPonye9fiiFxi
	9/Nyfb6bEVDDygxK97sKp5vTK0fVuVjDfle720lGz8bu+C4MTPNJg1lwIajY2SYXatDAzBNERxz
	5Vh3a8fZCL4gXCQdZfXgmoI1JL9a3SNvmp/x0WWJ1KMFa0KlpZ71Cym5MKUsZS6+l9tszZ+8/TZ
	/OUw2us46ldTkHwGr5gN8BsqCSApqIvftv4mERNOEkrGPHhlAqIurlt6zHfrf/0yIBvc3nRVV5p
	XoKZJom07dxhOP5HnD6lWMUcOdr8FkOYxqN1u4P90GG+Bphlmd4NP0geGQe3WEagTRyW0ASV0+g
	g3vagwYncyHxFuGYVGVULl9iRsXgGUJugBfq0P6+k6lyCJ71tuYBzRS+3gwA3WYM9KB2X+x4Hq8
	p2s9ctqnj5BFDOo6ocoxRqAWDaHEQKqD9Bpicm/e+AR6kVdRrO3iLumb8bHVOzWRZe0HJ/B+SL5
	TIWlQrFGDUOJCxEotkv3RhIm+So9bpAAksvztpfv1k3T6e5hIcoRp0b9w0g==
X-Received: by 2002:a05:600c:1d06:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bc27b66887mr60062775e9.19.1797002389269;
        Fri, 11 Dec 2026 07:19:49 -0800 (PST)
Received: from localhost (p200300f65f125a08f20b099b6d8c11bb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:f20b:99b:6d8c:11bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm67297845e9.2.2026.12.11.07.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:19:48 -0800 (PST)
Date: Fri, 11 Dec 2026 16:19:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Maxwell Doose <maxwell@maxwelld.cc>
Cc: Guenter Roeck <linux@roeck-us.net>, Miao Tianzhong <3514767322@qq.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Aurelien Jarno <aurelien@aurel32.net>, 
	linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <axwUDVkSVeEq5LAk@monoceros>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
 <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="rxz7rizhol7gh62y"
Content-Disposition: inline
In-Reply-To: <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>


--rxz7rizhol7gh62y
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 07:45:23PM -0800, Guenter Roeck wrote:
> Actually, just for fun, I asked Gemini (using neon-high) to convert
> the driver to an iio driver. A few minutes later I had the code below.
> Feel free to use it (or not) as starting point.
> [...]
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/mod_devicetable.h> is not supposed to be included here. So if you
pick up this driver, drop <linux/mod_devicetable.h>. <linux/i2c.h>
already provides you with both of_device_id and i2c_device_id.

Best regards
Uwe

--rxz7rizhol7gh62y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmscFI4ACgkQj4D7WH0S
/k51IAgAsxCtaGfgXNt3ZpdG44lhCX+gtqbk1dRUTDcYUtELwZctY/OLrB1U2sOu
0NcsbIIJeM08/q6kwtnvh3Y4Rx2xXC/tQFR9/AyquRwmTgZl6OFfll/ZEPBIBya1
Nnp5XWowDFXoPGlZ0qulOIGK+jF8M8VD4xHrOublZE2qXcnkndA0Xd5113yjtPj2
fcYY3Wo1cZXF7LeXj+PGIUyip/5geASlfwH8mJIQY86oQvG7S3y0Pwn69YkCfrxT
A2uM1Y7XQM69BMQbtthKDRyvXzFcPrcIFTClXoNo5DvjsmYhCy31HN+Jb/Xp5dFi
SFKMUeYg6TSi/8vNxfOeuFJHU2In0w==
=qC4F
-----END PGP SIGNATURE-----

--rxz7rizhol7gh62y--
