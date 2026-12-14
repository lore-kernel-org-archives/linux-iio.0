Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268892;
	b=q/K0S8xT/ONBSFKsQDwhZD7mGXfafvY2xjOMt5ETijgMICwN8/O3KSA2Dag0sVgYvgVS
	 qY0dD0mdorckoVBVofowqE5eeNmreyOez1zTlmdqRvybXgW/UBoX+wCfw7MzGiKZqH2M1
	 snOGlo4Gg9gesbVkOU2Wy9npTsljghMceyenpl2eF1rJujSsWHREOZjsShxMLd+XRkw9B
	 xiR6K6C2ky1FdBjxf2XM/a8MVIJvLn788neKWIQI7M/WjV6KzoQD+J7d/U2Nu9ac4239T
	 G7XJHw5t3Nu+I+Mn7O4Gx/ee+WgW0FSdH3oCT8+CPO/mjhV1FCdDB764tqtawHYbxIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U4WeowWp0b2f3cySWLGeZKmA9/izBIR2b8FBVRk8ztw=;
	b=kef2S2gj6xzSE5zLOdqRwv6gBQfNuLub+lHal1sL7SxdpYeinun4pBVOs6dXydz3FD05
	 1KwE8LbIL5XySyiXHEFPOtS3GwKyQrgFyyidd4ARJbP8fYZPAP+iVX/EHRmOpqyNh8HXl
	 xQcZY6D1QVShTiv14IYJfLuK1XKZfeKKDzEi0nqvNpuHpeR2dqMiNcUdrUU675XBeleYA
	 T7DvnV5N0bnStKEZGHE+G81D8Pw82qRnD8kwn2geU8adREEsaD02fSY5tjohECAtUPAAZ
	 95xOzB0+cpfEPIS0O9f0LWaMBIKARUrtUlHZl+G+Eh6M0t2447ZZV6q+QH4jY1USXeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrMMHRLK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727D1606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 17:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrMMHRLK
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4f4095a7aso35131767b3.0
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 09:21:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797268891; cv=none;
        d=google.com; s=arc-20260327;
        b=E020D8fX2ZcAshvRS9AFMPdoZOlG+Vjgwf41rn0fehwD04xQ9IMsrIWGXr4isjkMzs
         5ZsZ96ieiBAY0t3uAmX9yJWqb+K6h2ZH8PPTAo/4eZOPDjmsfAgpHcq9DSLVPVgJ5Ire
         6cl6kXsUEqiQqOypQjli9lopymGQnBP4ycUCJTB/y4SZyWIPybCmFdlLVtNb/MYei/9O
         qW2RwAHLnQWbf7Wn+UPlLulOxCfsvSwuJCBBaB7qL8/LMBpG2T+jR6DMvCTG8bcEbsNx
         v+43Ljd6zwpMjHxRbln9w6wnb/XPoEgI25iD2sSN5UWzS/TFQPuUEPY4bPQyQlhtPFDl
         GzYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U4WeowWp0b2f3cySWLGeZKmA9/izBIR2b8FBVRk8ztw=;
        fh=8g989TUJm6cktinur76/y7IBURqgjQk/yjAr7LMFtF0=;
        b=WcKvdW00yAXrdV9927C00R7JPWD4OospGe5EscaZbrIzk4Gq8c+U6tESSq/CK+TO1a
         rcCgk0DdSEQfK7jG2AsEBxze9Qx7PRzv1SPyI7Fwt/hEES8u/sKIKbgNfOUrv6lpdTBM
         KmkhwymvDjMfYYUsq3T3097tzl5FlCwMk4uQZ1/Gq9YTPFDDmT/8S9E/qjpv87xYRGr/
         nSYw2Uvkr58okHuuZE7lHY/hjJKS5bRKThs4quUbdQGTaWg7GTQCOQoiuoxUDjMSWWlp
         uJQ8KAM8SeKdoRIZr0/iRiUfR9fQpv0V0nY8iPxjg/tSg8C8jRuXWFSWQ98ukoeXhagO
         zUhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268891; x=1797873691; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U4WeowWp0b2f3cySWLGeZKmA9/izBIR2b8FBVRk8ztw=;
        b=nrMMHRLKyK5CQihHd1VaeDLP8euc7P7r4cFvFHzIT5PXC66sYo6klJTItzIIE+Cwa+
         ZZTsqJ2OrMWyMfChZu586qioMw03blOTKN+9OZe9TP9DYlgEme1sn5IE91JjlpwCEb+V
         oXMmCoegzhgBAzXVGmicOok6kI3o9R8XCc692kuVaia/I/Kytl60RtePPunfGi2GE/tp
         ACkfS9NWUeRk0hYwpWp1KIBs2cnRBgJJyvRE4O2MxKXcEtX0a0Q6NF655jJku8zCm16Q
         9FwWsAbWjS4gsCkBVen9dOLSfJtoJeQRUN48TiDaNhN9V01kFSBXaTGdslI/SjSKkKJx
         SS6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268891; x=1797873691;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4WeowWp0b2f3cySWLGeZKmA9/izBIR2b8FBVRk8ztw=;
        b=BjTH3B36Y0UearntCl1iIBWx9XLLNr+aoN+/3nT8NY1E+DQPgQveFuNDGlXE37Skd+
         jbAUNPJrEQ2UpPmw3Y9z66hAqsK2Zsp4moRrxn25ojBud9BZ6orbhti3mXqS6wzlmRru
         aTY24akcXW5QsLkjOv6Sf2d4CKLa8FHbYD/4j+7yXyaoI6KyhGX6GPD4iuj9PJGiGxGJ
         d1/a1T6YS15FMrB7mbJZdTWeVL8Fi2QkvRJQqs6x8VqrsO1+99v36W1aKvPX60d48Yql
         7z2sKbq7ZMGpw82INrSVouXurzf2f2sM23BiemP5cCy/oGjCe4BQ+LDJbAo4cLhCBPWB
         jXfw==
X-Forwarded-Encrypted: i=1; AL+hErEY13bsqahUDwfOa3cJN/kDPQq20SEOHZ5HPwJAP2YW64/sEj8LSEuNJG4RxUbptjBp9+CDqw3swiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzlG435KmbUnqF+35d8VYVAph/qexcOa1Rc0bcfV1vfo5z0tv0
	Q/pxxTG/tAP4HrpGa5xZFPrq4Aa96SkIjQhJZhxt99XqRZXlV86wM1F0KUv88sf1f1etC5SmL+L
	PG+P1iLjqra26T+9j9gvMv+JW+46pRgE=
X-Gm-Gg: AZFdTZeyp+RMjC+MeBoKZupVnS7y4U6Vqv1sOGaARm8iITPKLUmqi4NFqzS1l6OyP0i
	Ljl9F8VlA2h1qO54DNib4W2dMOEAUFt/spfItbdSvNXK622N8cLEKAXZKoVjd+mXjwV0ZomoZdM
	uIZ9ivZw/bG5C67PyD1Xu2lxwxbPoOFesbAAhDD5CqzW8K1/t9puPEn1+UkdUPebUyP16TotaGu
	O5THuuNUxGwl4gkTHYlDgjMP3x8F0OdHieMUdrZDGnSWHMakL6a26hWkv8JjnR0yehPOiNv7hPm
	zjQrFA37X5i/ZM8wdkdDjYL5PaosnFu5CsuqvauZ9IRZ5mDDgWuaZ5ykPY8mP85E7iR1eeGkkn3
	9K/0k6GH8A3S8w3fCgAxg9IDwBxqN2SsB9kCGxYPGqT0hxYctXLgXmyFqN573lISqapcoy/0Fuh
	R+MHXjYlIof/WAoheojzuZHS2OP2zdaJlF+QslgbvWE/yC3YdMpRAWN8zslJ3PUZgDDDRRqZ2sT
	XTaR/845MDsAJhywhEVlkxC7GEnmlhxm07e0AhbHWeHxeiFquAiafNkbhHwew==
X-Received: by 2002:a05:690e:4783:20b0:67d:eac4:653d with SMTP id
 956f58d0204a3-680644cd742mr2329705d50.58.1797268891480; Mon, 14 Dec 2026
 09:21:31 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
 <20261214-ti-ads1018-attrs-while-buffering-v2-1-6be7052d51d9@baylibre.com>
In-Reply-To: <20261214-ti-ads1018-attrs-while-buffering-v2-1-6be7052d51d9@baylibre.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:20:54 +0200
X-Gm-Features: Aa3M54rzwSBcWh-q08Ovvwh4rkPiD6R-9-AOhS-d4I1bjCU98HFmiu-QtI2U1vI
Message-ID: <CAHp75VfEyeWGNwKRwhF66Ni15-PsVU6uJXe4c9BfqWStbWCzDA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] iio: adc: ti-ads1018: add a lock for chan_data
To: "David Lechner (TI)" <dlechner@baylibre.com>
Cc: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
	Patrick Edwards <pedwards@ti.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:18=E2=80=AFPM David Lechner (TI)
<dlechner@baylibre.com> wrote:
>
> Add a mutex to protect chan_data instead of relying on the lock taken
> by iio_device_claim_direct().
>
> This is in preparation for reading scale and sampling_frequency without
> claiming direct mode.

Why don't you want to use scoped_guard()? I looked briefly at the code
and found nothing big there that might uglify the code much.

--=20
With Best Regards,
Andy Shevchenko
