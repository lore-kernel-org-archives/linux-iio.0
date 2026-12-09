Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846241;
	b=kttDNwCmT8LnQBfH6vNklJC7yZOBeB8a8F4p8SpUis20IvUDkS2sd2sfUUuaezZy2eSy
	 6hAVUHImWuVyiyNGlea6HuCNtqcDHq3A+9LYHEBKFp27YUTO2+XJcfr/VP96hNOfR0F+E
	 Es9uo4xdQApGvIFev6Xe8252RkG1k1pddonvMpt66XrP1QUDKGIWk5Uuc9if5cC4FnO4E
	 L/s1uSY3DI28N/UqxkLPa5nm64lOtBpaWGifzjfyzoFyVBvn2qxbQrsGmqQ9spvHvgJDt
	 UVXbke1eJ7bBjheFcsIUSrCzR+D+8nya+Kmd+62JImq5I12QKgFvVLi6ZyWaARAwyNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
	b=zw4p7yQB/vd8W8JV6va1IJ3QEEx76WL0OOOiSR+G8GahaknJ5UYZaEwB1KIP11g1ymj1
	 Q+Lui043ShANg14L3WvNFC6GgiKNCCmHztJVogBBlMwes7JgAF4agaBXc+42XoF56o+zO
	 iFKxyqmSPkQXZlvTDXlHB4SAf4JvQYYCmNpfe2CcbZBq5bzGDp0x22A1kpKyQ/zFgcLVW
	 t34/pZeXx/0Itb5ngwVE+4aZ+83zM6Y4+Y3yPrOQumBb+4NrgC1YM/R9TfPnyHEvYkwqN
	 haRUneQkRzM1ZO2Q/qtS1QSp71aQFlzX4pLp8JhxP72psL3j44kNwpPp0oOHDjl4B+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AJa7DusE;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E754D606A330
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 19:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E754D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AJa7DusE
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8380375e9.3
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 11:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796846239; x=1797451039; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
        b=AJa7DusEajj9i7H9G/wrdMYlkJcbBG99Hw0v+E5A7PNpijIO8gOOi03dMt2GDjMLDo
         SCbP7bTagAc8fAUa3nxURFeSgLw9bVsN85wmvRq+AcoZGgwnkqjtH+sQFyEnz9FuEM97
         Ve9Z+6YvkBRRTqvIcTuVE60YQZeaK1aOxXUszOCJHUwhkExsoydToBG/MlXJeuMrF93j
         8umgOvsVeuiVgB+GMzjUTuFOCkE2ASPZMw41SVD4tZh49EQMd8JLTkoF8VvHhzqiUnIZ
         EOv7V6tW6QmtcJtHjeXVvXAmnD3TF5opQ51lxsBsOCOcfcglD0AAJKgciHRUZXddzaIu
         DM5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846239; x=1797451039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zRJm5SNUhk2ALLZvaD0m1JHIQHp5tQde3twY0hXj8Xs=;
        b=F6FLQXToz5ZXqoqUbJqOlCTCIEKajyMa+xGey/2vJGppgnv+hCoedOyVPjMUcjcdbn
         2VCyGQkETozkbsnOQ4trDTOtque4ECJU5s+vtp4dHh+u3Y9Jcfet7Nj5G3B3mWfCvVO0
         cXkEe+fG3S5Z0p3SnSLhXW1Bu6q8SeQQdLGg2Nysq9u48+jSf5pWUVbOoheG+b/JlWeu
         FSe0n/KyTVj2Y3K0St48dYj0evMeFdZjHTDV6bLpi9QbzITQPAcu7lxpHFDehF3Ltix3
         +RomfLYJQgPnPkCx2dXM591vCj8617YaweSsqOECqKzyog83aF6rJpe6i7RBZG2a1gRT
         2trw==
X-Forwarded-Encrypted: i=1; AL+hErHzVrGbZG2xUmHSZK/8RCDWbOUZZGN1aQhPS8/0sLQI5VlIhmdiC3D3m2mPhnNoC28584Jfa5RYzbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DkT0Afin+p6I6j+R+cYMhZuYJGp7keQosIRhtqV6AwE6zWjsj
	Kos6OvpEOvM6maBinE6/nHGUGHwZr9ql8NKbL+35zDMmQcStkljnZXHDHYHaTvLRUJQ=
X-Gm-Gg: AZFdTZfWEK6CRnD5BX5ZLoyTaMWxiHmvZhzhXuoVdCP7GclGc8LcemLANFploaCzjmA
	6MMzY2oRGLzZxIO2OcLFJUQbdoY+PNkjmDjpCdQIDfSShE+rej/Unuo/T6J7vNbaxQT6BpYJL79
	6WN2h+fpc1tNis4ifbI+1ff6jbRGlbGN8ADt01H4zzVgkX3pCThMfi5b7sGJjZG85sGHx2pDXUO
	tk+h3XvWVOWhOa7kcyg40ybMWotihPHjU1IwNtef54g+55DP1YTOlwc8qqfSGd0FJyuTeUG5bY6
	uemcjecwJU6/EaAaiHxekLbEAgJ4SH7SEk0IrWnMriivAd+Vp90Ka0RDz/jEOOv/6xT7ZjV8Mk8
	ANVFxCDPH8Yh8LwkN21uLLr6FTA3J7AMN+MymAAGN0rkuLNB/65wjQmeNR2TvODdzyATy1O/4gH
	Lro8X0yxfSzodEVQvLg2vUd6u9Smm8+Spv/QrQqaAX4Tm7o6IJ4w2fNs4P/uhfAF+9S00JTuI+6
	q1dVCsv72A/r0iQUGgeilLnbVZa7+7rl8XrKLsRRLoDml/eD47ydQaQa6IXAqYdUPoBlPwWgJf4
	smQufgibwqsGNXV/QTwmjbVnY3pNcvTp
X-Received: by 2002:a05:600c:4f4e:b0:4a2:a9:ed5a with SMTP id 5b1f17b1804b1-4bc0ed12526mr80981815e9.8.1796846239357;
        Wed, 09 Dec 2026 11:57:19 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e02a338d12sm8198839f8f.56.2026.12.09.11.57.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:57:18 -0800 (PST)
Date: Wed, 9 Dec 2026 20:57:16 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Petr =?utf-8?Q?=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH 2/2] iio: pressure: add driver for InvenSense ICP-20100
Message-ID: <axmyIM96pUjpxp6i@monoceros>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261209165318.3819642-3-ynezz@true.cz>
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
	protocol="application/pgp-signature"; boundary="3b54tjgun6qdocpx"
Content-Disposition: inline
In-Reply-To: <20261209165318.3819642-3-ynezz@true.cz>


--3b54tjgun6qdocpx
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 2/2] iio: pressure: add driver for InvenSense ICP-20100
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 05:53:18PM +0100, Petr =C5=A0tetiar wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

<linux/i2c.h> already provides i2c_device_id and of_device_id, so there
is no need to also include <linux/mod_devicetable.h>. The latter pulls
in a bunch of (here unneeded) other *_device_id so it actively hurts.
Further I want to remove <linux/mod_devicetable.h> so by not adding new
users you also help me.

Best regards
Uwe

--3b54tjgun6qdocpx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZspgACgkQj4D7WH0S
/k4vOwgAlxYfsaPkwPm8n7TxIgdV7dZ9gJO499qcQN+k4Rdiy484c5JaCvu7YPTG
44ItG1GLxwGn8N+d5a5Tk+B0E1iFQqv5uqDgQ/AK0r5CchPy4p6jg6tSn2RV++82
vo1+T9R0dYxkSHUG/NAawEdZWJR5MUwm3L4TwqnbRfGd1cICZJkNrji82Yr6DOaO
JlAVarZ42QoWF5GKIxPNx4ccQW84HyhDPBM+qez3Kfr+/UMeOxrOaVkdNsec52Zu
fQpB5tomFvIMTXgpvkRWU48DpvQK3Tqw/svpw4i2dJLecyVgdQuYP3SiT6UOz+Ix
Jm02OfvxyORNg2qjcvfrkMUrbXK66A==
=PmW1
-----END PGP SIGNATURE-----

--3b54tjgun6qdocpx--
