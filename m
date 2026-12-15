Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797342963;
	b=NqGCWWnQaNKMvkof0b6o0/uRCFOxUvt6z6q4/m8ZG0cQgl8y/IC2sbYM1KreqVMjs+qn
	 o4lC8wolAt2oVU+J4+nasvP7HwFpx4snDr++vX3IOJXRYwje+CfjF5gUuMOcJpOCYnczQ
	 XGp9yLBNMlI9dFodbMAPS3IUJd/tDW5ugJ0x4QZwDJ+/xY4/uYobollgo0ukNcaFEEdKr
	 RhkwBPrP2Vw2Ge4soisn+3Fm1G0ebm1HBy+pQJZ9zZbW3vxuuGOIweeRp1H5Dwj/5Ksl4
	 9L1U88gygk99b/JnWFFX0jDDCrQ/3jZmo6+l1ZNSegwYvVBp+0bpBRd+vy4eV6eTmTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
	b=aNknrI+H/C1t3Elh/w5LEFo7n/j+ruZN44CRwDkx9Pc0CfMYjelU25WYqfZ9uE8eCy9E
	 RV+AkM4AnsIbk8/3zsu4hb6anFrWN+MMXOz8y+bm4rAXEWALzxeB6qGB3N5OzdCtcCYdf
	 7NmDi0rchRAa2vFA+7G64pxvBLE1JKm0iQjGlwlNInuC0Ydh7DuThVB9wBFxCCTEgscZ/
	 P54QlA/8ljZ15ezxRjDA+qf21g4TBTCyPvuTHZfwmY3Uvd7+JhnX0xYUuEaiyoNL+rYeJ
	 2C9NHj5q/KkSHEEx3dM+7xmenoNxev68X1IsVVR5G2HNEzRA3L5qX3R7z+rL1oLh9Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTw80rib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E415A606A32E
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 13:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E415A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tTw80rib
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d26094beso7830507b3.1
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 05:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797342962; cv=none;
        d=google.com; s=arc-20260327;
        b=X10lkXsDsN02TroBoGHdZUhy0KO0+C8mn7entTtk1rcA3SKQtqMvIB0toU1GsghPLi
         U5c+QWefcqc5XTry6m9hmsNExinsG6DAGnetQK3gNJ3yOcdKGfEy/6bofXnld8DznmRw
         cZ94j19U1Ik2Hwf74mUxXdQ30B+HzzIxGCSwrd6HHEtkozSaFdhqdaEMKmHW0TMQYHLd
         e6U32CUgeDYTy4qWQPLPQ1TgZ00n0lqt3uISKRYCxEHvQMbSe7whK0dIhuOxL/3vqpfG
         EVK5+miru+K5NVORtACwEeCTcfmDox7gw/0cux0RifV5w07XXQ+gYOYK7GSOk2ES0L9A
         j0zQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        fh=iNL74TDoOkcjHTARQESIzqL39o6uoF4Q1qas42MtA5c=;
        b=B8g9Zp5reoUcgVYrugY2TR9KB5iaLzAGIBIKYKi2RtLzr18jkGJoan8HrU5OB68nG/
         yxVRnyXO+smm18CAStnuQV2SvNPM3Ig+H5FS6BBnwsPvgzQdFfhg65ZbagDzHBweHbAE
         bmV9ov8H31QbChYSlDoTqXUckHQqOSnkDX1qFad1iGVy6BX0tBhSucXFo0ZNxpeH+EUy
         nTednKteJ9fDPvCkG300vUR/K68FWekoIUY91HDhHP0rYNWBT4/Us+DhTyKFOtpveSAp
         4kghx+t9ZRztb87GF+YFCw+BT6sWc5ZpTjED7SmE4aztGMzUDclpcEKgLdpbPSgP+X3B
         vIVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342962; x=1797947762; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        b=tTw80ribm3Fp8E4s3uowsFEZX8dTczuv3kHwn1k9uVinTK/yP5jBDnJeQlOS2uNpbs
         PgPfCOe2ioQf4/fuIWLy2NmogfZCRTTaA4PEIAubgI1jSxt79yxYOE6q2Yece7SMulcX
         8YFVAVR4H7IyBQFizIxcgk/dUYG3AcCZgQt6rPQ7u/KPd2laGMVRjmyuQktU5lzcyqfF
         PVUg8oxXi09/bSGn4ob5kAxAh8YjNj+z86U/SNI/8tWPsw1GHYHawySZN9fw/UKq4/Ca
         vk6kUc7cNfyVMGmz8eZnSE3GNCBrMrdKrZQUnJYWEHzxKiwUeVpUX1Vp3t1fWy1A3Z6V
         cwtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342962; x=1797947762;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Luhy9tfMFtfFgLZ2vHP3OCw+YC86Gu1ry7GVZmQ8WNQ=;
        b=IO43sWi5cRXV4fF5d7FcsgFD52raZzg6xMtX0Ml5k59Jo2Ut4vA2hDhOH6uOkH0m1l
         Dybz2WfVsgxUCmdLlzC8Y5xcFvwer9yZuBLM1KfUQjK3W9S92PNgzkVh0+iHG5Gg8SEK
         ghNuwbnQ0IEazqQcaNDlXgdZTttXLkbo274XvD5G5iiixvoGixPmRyV0yoff588pJsZf
         sjoOWlDKw+A0FfadzwApIaNgtGl5OqmGhFyeE9uDqdzveweBfp9+BkFGyrFc0IaXJ0i9
         cKULkyJEIiHmP+yQpQGwZhM0qi2BXOgbc6YLXXHzHRFbv4uJZo29UAkGMggAkEtTnd+0
         IIDQ==
X-Forwarded-Encrypted: i=1; AL+hErG2NF8t1ln4H6M23MRLdzPRtE6oDAqwgOGtICv4rN4PXbHh0jltq2728tJ2NemutW8K4RV2fzqC7aQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFntqekcd2cyjdIuoYVfa0KcQYR6wzRPvqT68I0bXTKFNHdSZWN
	ctvLPtbZT/Q3ik43FO+UmyD6BkMc55b3nnTjKnw4oOWCJyhkTh+H5uBIgrMoN7EmamxuA86v9Ov
	4KFb8z32lRuageBKcC7xcs86dbnSdzwA=
X-Gm-Gg: AZFdTZeot8gBW9zzUyOxVFO1kembwFhJv6aNFgWn6K67lh/Jlu+ZkVu9hk7u+EPP8eN
	4C74jGYj+OR8kNXKRuDj7GQbQbMyHmX4FUHLiRbJTXp6aCxvIfoMFCk8tyI2V2cs/tTTmeHoA0Q
	JYRetJQ42fgHXAfZRhvmUp5HVdjCFT8bmh5mGPFL4i2LgKa8Yri+SupsAN9Jsd70IGBrO70SF8y
	OQns7XK4M+maK/7Q1yZ7Ljdb4J3AcHFyb0Kn9dqJ7Fj6R1+FMjSq60v2gWaAyUYL872mQceK+Q1
	HYSj99PjbmJ37gvvHNkLWmvH2B30fWdRmN7sn/3T+MMpVsILgDTx609qrytZAH4U4bOEtYs/ytX
	RB8HJ+9PWyCDNFgTlQQDS2ri5QB1rN8WmALAlCbd2G0nv7uzl3LuMaNuCTA==
X-Received: by 2002:a05:690c:78f:b0:8b3:416:b198 with SMTP id
 00721157ae682-8b7a543a947mr11877347b3.21.1797342961859; Tue, 15 Dec 2026
 05:56:01 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
 <20261215130347.3369-1-work.ashmitkumar@gmail.com> <ayFARL0flO3H7UMH@ashevche-desk.local>
In-Reply-To: <ayFARL0flO3H7UMH@ashevche-desk.local>
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
Date: Tue, 15 Dec 2026 19:25:49 +0530
X-Gm-Features: Aa3M54rRqxrZONtNXzx7ctPoQea7bZIWtyTCsOGJ4ClY49KNdEBREwBBfLC5AMk
Message-ID: <CAPDQrT8aM_coLxodM71pACwcqthjAcnXS+5dQLPyMx-r8iWYag@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe
 SPI transfers
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Dan Carpenter <error27@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux@analog.com, linux-iio@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

Im sorry about that, I didn't mean to ignore your comment. I rushed v3
instead of replying to your question on v2 first, and I'll stop using
AI to draft responses.

I checked include/linux/iio/imu/adis.h (where tx has
__aligned(IIO_DMA_MINALIGN) and rx right after it does not) and saw
that rx_buf doesn't need its own alignment here either, since tx_buf
already separates the DMA area from spi and lock, and everything is
serialized by st->lock.

I'll drop __aligned(IIO_DMA_MINALIGN) from rx_buf in v4 (unless we go
with the regmap conversion you asked about in the other mail).

regards,
Ashmit

On Tue, Dec 15, 2026 at 6:57=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> On Tue, Dec 15, 2026 at 01:03:44PM +0000, Ashmit Kumar wrote:
> > This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
> > adt7316-spi.c and removes the remaining spi_write_then_read() call in
> > favor of a per-device DMA-safe buffer.
> >
> > Changes in v3:
> > - Split the change into two logically isolated patches:
> >   1. Fix DMA-unsafe stack buffers in spi_write() using a per-device
> >      struct adt7316_spi_state with devm_kzalloc(), IIO_DMA_MINALIGN,
> >      and a per-device mutex (keeping Suggested-by: Andy Shevchenko on
> >      this patch).
> >   2. Replace the remaining spi_write_then_read() call with
> >      spi_sync_transfer() and explain why rx_buf is cacheline-aligned.
> > - Drop the unrelated #include <linux/interrupt.h> reordering.
> > - Add the missing blank line after st->spi =3D spi_dev in probe.
>
> You ignored at least one of my comments. There is nothing in the above
> changelog about that. What's going on?
>
> P.S. I suggest you to limit use of AI.
>
> --
> With Best Regards,
> Andy Shevchenko
>
>
