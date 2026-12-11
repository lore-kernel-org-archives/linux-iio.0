Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002697;
	b=dXvmoNVMQG2sJ+nZfVt7BM5+j3sCyEwqg+DZjYD1d0FxeYAi2KxzfC1BlZbhFzwHe+k7
	 WYhT+VuibsgGcEBKgYEz4TKSKLJt/vJF1hpiN3RuapowEFl9NjbWdPkZN/Z8e1UTM6gtB
	 3kE8N72llxkdVsg5sz0Mj6v+PrLZcXNdG31AtiZ36rSUvoyxbvAPARl/CHciQ3Y+pW0Wd
	 OGak3E2bI33blk2609DIrrczD7gStFhiE2nLBDs50/Vi2apmjNhEbJxO3Nd6hwxU/bwj9
	 4CA2ylXZ2Bc67kWA1wOKPEB2Wds9c0uoRDpuKLtxbdKJ9dgD1bR72xVYgHYpfy0Vqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=X0yFR9h/JNhCkNNA7/6Fa7v1LzK+xysOQgUqi/pGkg0=;
	b=t4RE4uc1raSqgi+IfmyODlgrBV7WM7tjzZjXLdWwJLaNpw1I1C+rTcLyD892aONQa/0/
	 m+WT9wo3T2ewx+MQZnKVKTgB0UM7LXpXhiypj6rv4MLSEy9noaUqSiq3u+GZa1iawGeWW
	 ZTr1xIfDkVYxENJSTDMA8OG+iFMQIgx17mZT5EFptie/pgAtqUj/5BkMsaluJbmEjdqBT
	 8sZaExsZNaTedXLLlgSfi5C+rPk3rrfR/gVhFvwlH4GT5C10KwXyMhG7S7AvLM2n994GT
	 kwjNKnKGkHeQ4WCNaaFY5pA7OY0JFspmCwB8ovWXIhbEyDZscTj319XOYX70C4xKw1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GJUBNvY+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F01A606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 15:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F01A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GJUBNvY+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso350692f8f.2
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 07:24:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797002695; x=1797607495; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X0yFR9h/JNhCkNNA7/6Fa7v1LzK+xysOQgUqi/pGkg0=;
        b=GJUBNvY+H7vCbvdqbs6jjet6+Xsa/9QrrpnrByi5wpXKOJ2ljiSrv+BZmIn9UYBiMx
         oCBcxk5XjwtMQXDn8e6Wjrt+B0/dPL0qNpD4BZVOpUQbxSpj7XHE5PoS3Gb4MhAoAh2c
         wP8yilaMhRwqNarsOGGk9KVVJSJ568XTMPWhBMQeWjSDyqKgHx0tiVBUYwivGYLauhxh
         gHWbg5HaM0wGrkYRuYkXIZGEKshW70jLawLaAgfhN7IMU3gTESsUO7SKJMvsJf/ILDaG
         ZWBsF4c6xddc5xFBpW7xrdLlFwk/Pr70MJEfYKa23qdkrWG2bekUqAT6Ru4N1JQtxX2X
         pdxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002695; x=1797607495;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X0yFR9h/JNhCkNNA7/6Fa7v1LzK+xysOQgUqi/pGkg0=;
        b=wK/wHoN2AiQTjwq0Mekvx+y/sWtQIFfv9uPQW4zqcUmV9ckBGvwbgKScTuStsOs4KG
         7b20KWsvNIiZbRkZCpexQYjBLTgNaNxqvqSgfmNcWlzdiWrsuMcwCqRZG3/mjIMnMDQ1
         9O3x65Y2o3IrJMkKYJVnCHhcIgCibn6oyF0f5nsvaYW5PlxBbpXoBv1aFlMVAr/R4Ifx
         1CS7TnkFautJGOtfkCQdmMrAm9xVCwc06hPUlMo9huBMW843/AssmR4zJCt6siUz7DcZ
         SZ/gllMZZAgLWVIjyvHBPS6idQsKbOdjXYf5DbyYXvQiMRUNZgVZoVe/lscOIYsMYqrV
         cVrA==
X-Forwarded-Encrypted: i=1; AL+hErHk45rIki9OlB/msg4d2BCy+N5jee9KkR4UGzm9S21f8NFWOY23EBduho+B4/IxXcfjDqQw/ZISLmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHplSf6kK2QFKRit+a1Sp7+YcAYeTUjUEvnxI26VZN3buX1bcnR
	l4LHkxvk+ou1UMPCrUNds4DFQDNnaev+gK22jOOuGgz2LMkcBkYrJeaZ/gdpq5HQFTo=
X-Gm-Gg: AZFdTZegeD2WaF5PanoWx/B1CnGDDvYhD/q2i9omTfNKn6DR43sHT5dczTcDZRTiERF
	Gld9agtWS42bZxw0wz/g8xxKX557YqOH/Z+63hcoZcZ3pjBPosyf+JgLclZPu+zX8ke4wBow3ZF
	sy/jkbdwK6v4xAQ66pTXr6vftdROUH9Q+pNOgeBVv4GgkR26FD41PphgshV0qATERfSvWlphycC
	mhAhjWVVK0V0Xk9VAuhBfbkMxo0qzrVq9jyR//6Kzu45+0BzVhOPtW0F559eFKRyaQoE0Alf55D
	zUcmbnDZ51Nq72ohBFQ6sZYVKBK7pOHC+pxRJtfVr8VHN1St/Ik0UOSAIEgsDW39awU+BVdJmYx
	Y3BV7gskbXBnmZ0d8Po7IZUXPw9439/IIiSNPn+mpnQpkQVpatPSB5eSrZf4GAWEC7h4rhlEHNS
	SuGtOHbSNqdWv0bUCU90AiCoAUQHzsz/0g+pYazge0+lQarVTSa2bcLN1Du02gtyJY5KY9tZq05
	w0KdsLOBr93NM9i6tVqqV/pTPUwCEuHQfE6KdFkbfdxkS/O/udfgLBEELbOlvYY7iZJOJMg0fP2
	hSWlb9M1hYZO9h7Es0JyDJPqlZ6BORuQOJ2lxGRqr8EhghGAa4e4kPSIYiWjYABrCLpbc7UgCqg
	H6fz7vjTDvrHWoY7cbNGIMWQwvJ2WogP9J3us
X-Received: by 2002:a05:6000:2483:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4e33d35bbebmr4678101f8f.29.1797002694374;
        Fri, 11 Dec 2026 07:24:54 -0800 (PST)
Received: from localhost (p200300f65f125a08f20b099b6d8c11bb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:f20b:99b:6d8c:11bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm7446427f8f.36.2026.12.11.07.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:24:53 -0800 (PST)
Date: Fri, 11 Dec 2026 16:24:50 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 3/6] iio: potentiometer: max5481: Follow IWYU
 principle for header includes
Message-ID: <axwU2y5s9KDp8wio@monoceros>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
 <20261210-b4-max5481-cleanups-v1-3-3a00f695be41@gmail.com>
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
	protocol="application/pgp-signature"; boundary="sptnewr3tins4fxc"
Content-Disposition: inline
In-Reply-To: <20261210-b4-max5481-cleanups-v1-3-3a00f695be41@gmail.com>


--sptnewr3tins4fxc
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v3 3/6] iio: potentiometer: max5481: Follow IWYU
 principle for header includes
MIME-Version: 1.0

Hello,

On Thu, Dec 10, 2026 at 09:28:20PM +0000, Oscar Alejandro S=E1nchez Lucero =
wrote:
> Add explicit headers for directly used symbols (ARRAY_SIZE, BIT, device
> APIs, error codes, device ID tables, and fixed-width integer types) and
> drop the unused <linux/iio/sysfs.h> include.

Fine in general, but adding <linux/mod_devicetable.h> is not. If you
don't want to rely on <linux/spi/spi.h> for of_device_id and
spi_device_id (which is my usual recommendation), please use
<linux/device-id/of.h> and <linux/device-id/spi.h> instead.

Best regards
Uwe

--sptnewr3tins4fxc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmscFb8ACgkQj4D7WH0S
/k6IMggAnp6C3Gy5nqxt6Rg4V4eyZvIUl2aRxYxEwoWTeVySrksL31oa2d2/02ZB
PglHX1IL9nVsIHfvkJ7zLjjNORqDeuxqnTgYFoPWNIWiy4o5Kd8t/cUvrqta/nTF
lY8dTWPZt6H6nJR1gaXdNZedu6AzTvAITVHEZGnCjhPd4n2F6UMYIm3gGL/MEp6d
/eUjs9A6MPu/W1/0bJQ0M4nkM6EqW2VMD2jYog90AFFs0O9ZuEDWuK+vmi+mrT2v
HbWsUgUdeDziFs0a6oe6S0KHkukAKzCfBqo4W8el4OFnzSgtnUVtZm6oZwmxByAa
GvCTk2giT6QFqW8prrDhi/aYkn2vyg==
=bw5N
-----END PGP SIGNATURE-----

--sptnewr3tins4fxc--
