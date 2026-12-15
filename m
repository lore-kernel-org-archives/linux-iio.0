Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295314;
	b=q0dPDk5tOzVu9la8tqDu2+T/XUcsJvQnMwLqwKy8uvPw1oyUJBgxN7iDG6A8UznAxW8a
	 1zAZW3jJVc/XQwEoyKoW4dPYKGuXx4YypyJ+sCv0oHoWo+Y7kpl5htoVWdO6bwrLI1Rsa
	 MbwzQIEPkXi21b9g9XLZhFAs6YHQUQ5t0MwE2GpfTPIKue42ep+4obvEqJXCCeelmsVcR
	 T0/5fWcg8yAk2nr3qLN976wpIUj4LMTAagJz62hJmgqtBH2uTk4M0NlTL01Y+0egL5LGG
	 MovTWJy/62N2JNxg+kwxIaMD1iFk/mGWw/gtF5vMVm5qtiBAoWDVdBneHH5va1VNiyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=a7nNCnap/Csfx8Oea3C4l32tDcWi8mo4BQQ76AfSw/s=;
	b=4lfdjI9bO83JnKjBD1rHXhLojQSksBvFowXYJmXXHzgW5BVno/ans+YS2kQwTCjtn5Vh
	 Hf49ueGlKtUBql5hOFiUM+E0pUpSDWVR0XZy6Xsna+Ekw6d3jHCTMZ3YaVy/ORcd9qj1o
	 IUTj0x+BmY5CSELSLjmTh4PQ2uhrBKIyMrxyax68rBn7zF1SqMjcRSBFRlcyrxxfuQy/9
	 Yiw57E5hoVyhGuVE/ibz1vIWQpaGbRTB3bCXLG7H4el5syQ+ArPTHZa7yLyuUa89jRFMi
	 eMzLhIS/2x8QvxUSiO3cvFAdz339QdWC1JYA6uDUqsEFSf2ERe3Vp1Vy+wVGxx1x7Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpA0QOPz;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C4F606A31F
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 00:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpA0QOPz
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4d6981c67so1879297b3.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797295313; x=1797900113; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a7nNCnap/Csfx8Oea3C4l32tDcWi8mo4BQQ76AfSw/s=;
        b=tpA0QOPz6QUjM92o0LbdmH+8D7Yzwv7iW+Mcp2cNv5obdLA1G1O91P02FfLctwZLR+
         dRlQRA6l7bS2b/T6kIztSxtT/kFrz1hSJ19HwNHhtQ7HLiJJUnjMx+60kwZXRwa0eBT8
         zdwwUkx//VJuraTP21o+eLBh3SL9UAf8yXOt0SH5bgO6cGcTqMbdmI6HJA94zoUlvoyT
         saRNqgOitGgk0kGKEOtuAkaIMgW38M9G7QqW5AtAOmkbHimQ1CkO60pvg94uBMhyVMQH
         StEYAxozpWHQHji6RmBnL5+88epFTROxaq8mtJXI5HQhe3bTt7YabIlhFSKnsyIWTGLO
         yX/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295313; x=1797900113;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a7nNCnap/Csfx8Oea3C4l32tDcWi8mo4BQQ76AfSw/s=;
        b=PG2nU5UdDG/PNo1xCEG+Jj/auTWy1n9O7rlTFexjsXOfZks5EMBGAGvCR28r7xt3+X
         iPp5m6PxI6DdjXbbr6BPc4bUN22bn1K1zpjaNbUvEwgphifS3KIOcwimNt544CLbHuDS
         gnMS/IP9LlTgKHIG2Y6T8SW50Qvzw0rqPPHHdY1CrDY719LHC3n0GbyWigNcLSywtGCk
         KruRbohjfbKq2JSqGea9Gj2Q2csBRdKgOGe5AFz05fbnl/hrUXcfWwo3sYPjOjU4SA2d
         FQiqlp8+Z4h7zjFIiMj5f+VXq05D9K4g2MHurSr7sy7UtLaCuptmh1kUko1FkWRDNE82
         QeUg==
X-Gm-Message-State: AB4q+uGidXbdzH8eX3MMoHPaxA/i0cHsWLxUhdTtd2n7mIEZqvujzTDp
	BO0cXtW01qLTdFuoUloAzKcXeGeOXxPtDVzdqpWXUnSYAuvEU7xzTLeg
X-Gm-Gg: AZFdTZcOS5k/UwGwCXIQBmljWwQ5bfCiaVyVQaainfT2NcueZxhn0m7olBtyn5HvOaF
	TZspwMFOasteV8BXLxsm8xPN4xspfLqKqHpZqwNZOf/d+Av1Xbg/XAFAEJWLz5vX6vL5AIY+PE2
	denM2ZbecqqYHC6QOe+LZtBGzzZ6f3ECytKuR7rfngYA9niqrfc46mhPeWCyATPJYu6BdsRCS7k
	s9Ch2fIS1fQu/iWLFSpNYO+VK/LP3/2ZGA8F38YHvDYJqKGAXNIwjCBKrE9bu7zFSZK1tFBvWyJ
	0BTs9EKxX6fM+rnQWbGMrWCeP1B/ReI18h+fxgLtJhpoK0zaRduCgybKsV2d0c70xr0ZO+Gqaaw
	/iGFiiSb2fWvSBHtnag60Pv+tPm3MUzJpik7R4V0CciIc7deNFxGa09mQX4sILty8EpxpR5q9/g
	odhiUHIxaTy//Itz+qH40DZ31JHU8iDlmfCw+fwALe4LH30HHuZZCXTX49EoFiAiU8OmBJ7decl
	TOZ7qqTbDJcvyeI2rghmsOBxHWCvsg8VEyCKwnS1T/1+hpRsgRp+0t3/GyB+QvJNx7Fn6YwZfVj
	gOOEicfjMPeJ8CmRvUTOgr4=
X-Received: by 2002:a05:690c:c3a2:b0:8b4:f46c:cc71 with SMTP id 00721157ae682-8b7a5a15ba9mr2503937b3.33.1797295312698;
        Mon, 14 Dec 2026 16:41:52 -0800 (PST)
Received: from localhost ([2800:bf0:458c:48a:6bb8:e2bf:2c5:d7fa])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433958sm1375087b3.11.2026.12.14.16.41.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:41:52 -0800 (PST)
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
Date: Mon, 14 Dec 2026 21:41:50 -0300
Message-Id: <DNKW0JDH9E10.9SY5EV3ZXAHK@gmail.com>
Cc: <linux-iio@vger.kernel.org>, "Chris Hall" <c-hall@ti.com>, "Patrick
 Edwards" <pedwards@ti.com>, "Joshua Crofts" <crofts@kernel.org>
Subject: Re: [PATCH v2] iio: adc: ti-ads1018: enable vdd supply
From: "Kurt Borja" <kuurtb@gmail.com>
To: "David Lechner (TI)" <dlechner@baylibre.com>, "Kurt Borja"
 <kuurtb@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261214-ti-ads1018-vdd-supply-v2-1-214c636f3c92@baylibre.com>
In-Reply-To: <20261214-ti-ads1018-vdd-supply-v2-1-214c636f3c92@baylibre.com>

On Mon Dec 14, 2026 at 1:37 PM -03, David Lechner (TI) wrote:
> Get and enable the vdd supply in probe, and wait for the power-up reset.
>
> The devicetree binding requires vdd-supply, but the driver never enabled
> it, so the chip only worked if the regulator happened to be on already.
> The datasheet says to wait about 50 us after VDD is stable before
> communicating with the chip.
>
> Reviewed-by: Joshua Crofts <crofts@kernel.org>
> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>

Reviewed-by: Kurt Borja <kuurtb@gmail.com>

> ---
> Changes in v2:
> - Cite datasheet section 10.1 in the power-up reset comment.
> - Picked up Joshua's Reviewed-by.
> - Link to v1: https://patch.msgid.link/20261210-ti-ads1018-vdd-supply-v1-=
1-6c982ca730c6@baylibre.com
> ---
>  drivers/iio/adc/ti-ads1018.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
> index 8f2d03eee77b6..252be5ede7b6c 100644
> --- a/drivers/iio/adc/ti-ads1018.c
> +++ b/drivers/iio/adc/ti-ads1018.c
> @@ -8,11 +8,13 @@
>  #include <linux/array_size.h>
>  #include <linux/bitfield.h>
>  #include <linux/bitmap.h>
> +#include <linux/delay.h>
>  #include <linux/dev_printk.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/interrupt.h>
>  #include <linux/math.h>
>  #include <linux/module.h>
> +#include <linux/regulator/consumer.h>
>  #include <linux/spi/spi.h>
>  #include <linux/types.h>
>  #include <linux/units.h>
> @@ -634,6 +636,13 @@ static int ads1018_spi_probe(struct spi_device *spi)
>  	if (!info)
>  		return -ENODATA;
> =20
> +	ret =3D devm_regulator_get_enable(dev, "vdd");
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
> +
> +	/* Power-up reset time, datasheet section 10.1 */
> +	fsleep(50);
> +
>  	indio_dev =3D devm_iio_device_alloc(dev, sizeof(*ads1018));
>  	if (!indio_dev)
>  		return -ENOMEM;
>
> ---
> base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git to=
greg
> change-id: 20261210-ti-ads1018-vdd-supply-5056ff5fa922
>
> Best regards,
> -- =20
> David Lechner (TI) <dlechner@baylibre.com>



--=20
Thanks,
 ~ Kurt

