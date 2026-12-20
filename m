Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759939;
	b=JFsIoBsDkstqWpFUkdmwqgbDo6+VDO4Hb4Aj1tgXOFA5enP0Qq+pBjl+tkO8pyLQPJcy
	 5nK1tlCrmUjv7NTHmbaOAW+4A+IYaMzG/Z6A0EF7SZfV8x7KhlSO38lEIUPO/EnFXV8NG
	 OQGyV7K8ui5EXnhS14Tvq01OtNZQOK8OlfTQ6Yqjl6YlXOXvRzrEBou07IJMvJXNB/pD2
	 TpONnUXNuZumoVf+T51vstDs3Z05X1C6BmtiQvHUTrUYOweBz1EGCWVZop8PETRU22yK5
	 K7/PHWJTaIWNwynXdhrei8V5Pl8/QcESFrLyjOapzyGxWiCF/k2AGmTge5fPdIGrEtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=LH3DBcn4ZqRrXUNt76dT4UClkvueC3QPGDlCd4qp0z0=;
	b=1vIt8yDXmh3DsjQCvdzckqIoqn1ijfszqsAb8Sb6Y4AGt9Ws/91YpjgVMX4tHG9rkxmu
	 a4vKwCrfG3ukNVKQDTt3DJlCuS5rReCJmSuX+1Tt8RSPVKVWPOkCjTLmftzPriHwiBgOf
	 Ns0UulyMTyltMJoH5cj3wmfb4K/M5wOcXAywgUvqY4POONJvPMfVbpv+J9L5oMmwaCHEF
	 /dXeQEnhi6GDNJtFV1y6WeXRiiS4wGj9q27wfEecLKsxWLhGMuTgeLM8zI7ExAoK3bCSv
	 9BUNK/xxC5sLBU7cjZi2fGzvDFn+jonALVaaHesPDwvVTFK29nEJWPlohwe5+j38ekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzKkzilo;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DEB606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 09:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzKkzilo
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so2158234f8f.3
        for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 01:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797759938; x=1798364738; darn=vger.kernel.org;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LH3DBcn4ZqRrXUNt76dT4UClkvueC3QPGDlCd4qp0z0=;
        b=gzKkziloi/Vw1JnhQrqxnE3n2kdl4mfDZFVDf+Hm5Q1wX4JYBJEETj5HQu4JD7OgOX
         Lx3rVH9UaTCsQATrF4wJ85AFyAzSKMe69fEhTzkHlsx2RK/lk1AyhUd8Qc6VClYOhm8e
         BTrELv+4h9ZuFQ/Z51/61KIPlGpVYeZN6tRPermqmUtnon2dbjrURvgV8TFYm7r2t/tD
         SaRVg89T+Vqxd5aZfCkHF0ejT5wBzlCSnKPJMgzqEb6ihwJjJoFH/wiYaispVSbk4C9I
         d8s5b+DzYPG7fZhoQOAQ1FYP/RFJB1EbNZyDX7SgDXfXnUykHPCDl8vwqXyDRgMEumbq
         WnTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759938; x=1798364738;
        h=in-reply-to:references:from:to:cc:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LH3DBcn4ZqRrXUNt76dT4UClkvueC3QPGDlCd4qp0z0=;
        b=nDCWqUc5Gou9YR2SSUMUDwedkpMg63gLqt1g4Ucka2MEyGGGEnpd4BvSNarnDdsLzJ
         o6lmF9rU9gnkfKwmFLS9lldK5LqGw+V2oFUwRYnrT1kcD6ixGSAXr/9/FvBFF3zhPnCI
         YGOoF6c5ALUQy0upwXoqI8yyr3BNWE4NvC1rTBAdYhx+/WP2j9RYMGaWxI6lVOYvUvB+
         lGdk0HUpnP5wluxoKkQCG7K1PImULSRIXxSbb9eYyKWvOPqEMnGShKNLQR7Q4bZ2QlW2
         kMnTftQZ9VpJH5txlYatrwi++OY0YWxjTbfK+IICw/dUcmBDsU9ZMJmx6nUUKyWJ/ERi
         dp4A==
X-Gm-Message-State: AB4q+uGbRXc0crGa8p8cOXrjXZODqgPuNXiEOQ2t+ESiFIY1EQ92Y4fF
	HducrWtxbMXYPdblOQnBDMXX2J1lXkwZcCD+b7MTjJSGhgM4I1JeMVjS
X-Gm-Gg: AZFdTZcekrecJYrp1H77Y+GjKNjK9wOLhFgIuXAz9htT3/QEnVTg9ZFeOlnl4T7dyqu
	DmbUmYF071ELBD0jMBpyYyK3WasPtbgSKLIOVXe39BijvrP5V92E4CSc+WVQWNfv+w9y0YtRXIp
	AmsUS10bSGBlXKRfMhhqVIdzAh+uRlFcY8mdotCSjsoo8/FlX+syz4Orf3KeH/wLknVdNkpXWVY
	zrEktQoj4znonvKkxJwfWpW6DvVBIIDoJfmOMtA04LXQXimLC1pMSIerCm7jfqlAEoo/r46+ewS
	2SJHEIL49gzGiVk56EwrPBnBU6l9U3VRUtHUYtIOSKpNm/fy6oVNfu1HypXnKjq4kYj8wn8ibKi
	QnnN+wOBxun1S3o8huXArYjVVolR7s0xb8+gvhuxUZbp42THLaB9jQ4I9UpUQunuPfNUzXrhQS1
	OiwsHMId6YFFSJRF5y6/qyKZ4s+dxJUb0dtw2TkMJd47/w5UTLQKhV3SJCYTGOZMjZrBD2/UY8M
	+LGTdm2h1LP9m3DoHHAmtmrSCY2YXd+v83KvsKAwxTwihVUJAEl+JApEzLpJrGFZ+IM9l2xEdbB
	DlhfHvYjx8Y0tG8VPd99qLw2ToshIQ6NKiVl2UaanyhqjwMLxEHUUmnN+bF1zbipyb0GKmMqpH8
	NKy+K4kw3BZ8eEou46WAuLs8xWrtrlxcbloe07YhIy5RHSPW/FmdhZ9Iq/wtLl0Au304BIPRvTF
	mKPvFosmRKqEybkP0CGqaH/KDBA92pXGTR62cauYkimYXU6XPa5O1Yuw==
X-Received: by 2002:a05:6000:2601:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4eee17f5840mr7059618f8f.23.1797759937449;
        Sun, 20 Dec 2026 01:45:37 -0800 (PST)
Received: from localhost (85.251.193.142.dyn.user.ono.com. [85.251.193.142])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de514sm9330597f8f.35.2026.12.20.01.45.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:45:36 -0800 (PST)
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
Date: Sun, 20 Dec 2026 10:45:35 +0100
Message-Id: <DNPGPL4OQHIE.34JJE1HAW3G9I@gmail.com>
Subject: Re: [PATCH] iio: light: veml6030: Mark interrupt status register
 volatile
Cc: <linux-iio@vger.kernel.org>, "David Lechner" <dlechner@baylibre.com>,
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, "Andy Shevchenko"
 <andy@kernel.org>, "Rishi Gupta" <gupt21@gmail.com>
To: "Md. Istiaq" <istiaqmahbub84@gmail.com>, "Javier Carrasco"
 <javier.carrasco.cruz@gmail.com>, "Jonathan Cameron" <jic23@kernel.org>
From: "Javier Carrasco" <javier.carrasco.cruz@gmail.com>
X-Mailer: aerc 0.21.0
References: <20261219124125.40401-1-istiaqmahbub84@gmail.com>
In-Reply-To: <20261219124125.40401-1-istiaqmahbub84@gmail.com>

On Sat Dec 19, 2026 at 1:40 PM CET, Md. Istiaq wrote:
> The driver reads VEML6030_REG_ALS_INT during initialization. Because
> the volatile range ends at VEML6030_REG_WH_DATA, regmap caches the
> first successful status read. The interrupt handler then sees stale
> flags. If the cached value is zero, it returns IRQ_NONE even when a
> threshold is crossed. If a flag was set, it keeps reporting the same
> event on subsequent interrupts.
>
> Extend the volatile range through VEML6030_REG_ALS_INT so the handler
> reads the current threshold flags from the device.
>
> Fixes: 46e288675404 ("iio: light: veml6030: extend regmap to support cach=
ing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
> ---
> Built for arm64 with W=3D1 and loaded the full driver in QEMU using
> a mock I2C adapter and software-generated interrupts. With an initial
> status of zero, the original driver delivered no events. With the high
> flag initially set, every interrupt produced a rising event. With the
> fix, userspace received rising and falling events for high and low
> flags respectively on both emulated VEML6030 and VEML6035 devices.
> The emulated VEML7700 also probed without an event interface.
>
> No physical hardware was tested. Each IRQ was injected separately.
> The test does not establish whether reading ALS_INT clears flags on
> silicon or whether an asserted interrupt line retriggers the handler.
>
> A regmap debugfs register dump now reads ALS_INT from the bus. Can
> anyone with hardware confirm whether this consumes a pending event
> and whether ALS_INT should also be marked precious?
>
>  drivers/iio/light/veml6030.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/iio/light/veml6030.c b/drivers/iio/light/veml6030.c
> index ec9c127e7..e508b6a00 100644
> --- a/drivers/iio/light/veml6030.c
> +++ b/drivers/iio/light/veml6030.c
> @@ -370,7 +370,7 @@ static const struct regmap_access_table veml6030_writ=
able_table =3D {
>  };
>
>  static const struct regmap_range veml6030_volatile_ranges[] =3D {
> -	regmap_reg_range(VEML6030_REG_ALS_DATA, VEML6030_REG_WH_DATA),
> +	regmap_reg_range(VEML6030_REG_ALS_DATA, VEML6030_REG_ALS_INT),
>  };
>
>  static const struct regmap_access_table veml6030_volatile_table =3D {
>
> base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023

Hi, thanks for your patch.

The fix is right. Regarding you question: yes, reading ALS_INT
does clear the flags, so it needs to be precious too. Actually, that is
what I have been using downstream on real hardware, and for some reason
it never went upstream. My bad! Could you please send a v2 to make it
precious as well?

Best regards,
Javier
