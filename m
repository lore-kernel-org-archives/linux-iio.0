Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660205;
	b=tW/EEsAFFqetaWWH2napyPOFuuUrCfNyOTeBYWPhM2+I3XlqoJtxoK5tkq5R/TUnVFaf
	 lMZ0F+yela448lXtxPKVcWZRR2i+MPo4+XP8uTJ93YhconRir6l0QZRHAGgOpcOhUM4AW
	 QpjHCWprZzWXAEgQHtR6WyNcahPViUJlz5CqyCHtPLaxdm8hIt3k9cbkce7td2gk8GZYf
	 aYBqtPR+6NB3+BMBadAppYEsUtzWZB5U3Cn8yHzj9LoKM7/f+5PEl0ag0vKWzYqQkSEiR
	 7mkhrDycatoBd1FImKc2D4SJvbKKfo1wzQgtFz4aEOIB9cNRyWsICEH0FQk7pwZTHKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
	b=kNgGT/aF5sDWQc4i/oEanrIvO2mZTBC5CQPKoq+xlaipUNtXCn9y6DxMiRSCRICGT7Cq
	 gzAaBDZb89ETQIbjMwFx6q6GIVCEjfkEQ7L+wcwEzVWBP8yzmvyNN1wB6VncJl+CLpUO9
	 5qBReLski/HOATvVjlP9gW1jO6mZpopViI6mMVZqxo669Tbk0OgdcuA3v61Wgf9LmwGhS
	 kPX3pIx6a6uTRxtADDX9mN9umHr1t/aH4LPpqocUvp4Q9LGJIsE3dZetOkOGYAqE5TzZ3
	 HsBaGhsXQPUSdW1QKBu+Hczfu0F8SgNnfMedkm73cyDsediRPzEGV6/gnvXvEQ8n4RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtha7gQD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B477C606A33B
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 16:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B477C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtha7gQD
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a2d841d2so607900e87.3
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 08:16:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660203; cv=none;
        d=google.com; s=arc-20260327;
        b=e4vMB51+njgXPJ6O3mdX0C2nKZtfG85F8ySTYIc+x760Bcw0iYeriwwLLw6v9RMEX9
         R3otRxppQucoGHjYWF3+1uwwGXuOZeE5W+YobHVBhFTtYYvfS76Ba37iLJIMb9fBxlyz
         EdGKhMS2GuSP/0pkm0CDLEwDHzQnd3oZJ+L1rZfD53bdYao1ZDG9rAfrOa+WAPSCqwN2
         1eQCb3FjKWBAeDQQ02JftxO+QL9HQ9savvC0hoxQJLwE2bwM/C8PeibhOoZgy7h+i4xw
         CFSCZ80i8OfDaE2BDQApUOLyera8mTWMHWJ4KKHtsTiCAglgmiHxNHS054ndJAwTwG12
         WZnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        fh=qT9uk+hc3L2YhmKgEpyYDiWEakgfCwRQ3NUP5tRQpXI=;
        b=bb1w5fMoFQmUIe3Chj2/PKBozdn8q1kbvDayX/4lDEb3NcXZhhWQLUml43GfKHxmLc
         NIJ9oqEGyH3xuLA2O6BSEazXrd8WWtYA+HHuOaEMZjXYMZagakQFYPCCGKb8SI9uNsZk
         tLHA0B6/S0WhAyJ/28wW0W4mk3+npYhxpYy+zRa1ZiTItssqf2UpRwI41Z083/g2AbO8
         pREmbTpLgfh30eSN9crg/Vgnz94LYbTfXDns90SQZnfMKZiaVee+cPrSDNiUD44EOwiu
         7eHHreZGNIc+B/fQ8G1cAfTgd9m2vTGyiNkNGAyXJiBzD84OHr5L89hMPUwAWjChmHtJ
         EKFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660203; x=1797265003; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=rtha7gQDajOzjML7750GFHPiDTAKAn31rkVZW7LLEWE+lX1DRQ9lAqbaDaDWKyWj8O
         tc9ZpKxze7hTPQI/+OjqaGnxQJ6L2xZdK5RhHS7LDPDLf5P2Ul+6bbg3C3OSXoOzb4gY
         vVKHR9fHOe4c5lRtGfR6WiZ4NVQRhYo1VWoxZgUfod96Cz8MEDvEOEdYtmgpmRkWr4IU
         m69a5Fp9TfIZS4zx2EahLzul3qEi/jXeEDykaLV7dzm+Z6aT0dBZuc8Y3itLE3m4eRzo
         4ocG1Enp0D6wNF9Gcp4EGQ6aqzNYuxixVutr8ATkIZihgEYg9AWQUfz7eWekPNmaZIGS
         qJYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660203; x=1797265003;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GkZBsrnC7WDkcx/dGwiL1ZUL+o5ELm7BSwMHlIAmBV4=;
        b=1HxT5x9l+AKcYDCO0K57ay/wrMW+Sd5a+mythwhsc5eW8sOi5NkjqrRWmKfLWhwT0p
         5dLGKH7fUELN9A6dHj3OaO68sTdRjGyhLBM0sHvCgFuJfrseXId+WT49CSQqS3fUtpLc
         CXBd+INWhC3BBpNwnA5K0fYjnAgSw+ZR6M9mDV4QPByK3hDx/FUKlsWJ43e2+XE5B3eg
         zZJa7i1Aex+gQYeFYkTN+GLc1Ti5FAdGOfaH9+Ug3sI1W5Q3KiIC8aFYaXCtc5JpQA2A
         v9B5EMJb7Jd9maXKll7MkTXE9gYVaBqvDTX9EYFuXevuzCUjcrOHh0t2Ban9U+nLTRWq
         qobQ==
X-Forwarded-Encrypted: i=1; AL+hErGpVqRsiQsG6W9gZYbmxHH+7OgVmVDl0SGtzOQxV1T01Q4o2osi783OQ0LPrmBxXgmKxds9BI8TQA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXw7ngxxoeML2S2TYJp2XTFKepEMEAjtjAyCzE+b8LUU4VdhKw
	UOjVItSHddnsUuBhtlDg7dHMuhw2L8GUC5wR8lDT9nIa8QH5pSCovxHPyLxDxKgmM9QJdbsN4aI
	Ud83ClcdtTqpkUSlOxim+ZQBXxvP+Qn4=
X-Gm-Gg: AZFdTZc2DzkY3CxKMyh3AmRKlUaHRRg+RRQBX2/pNmNmiMFhUPamTmEpwyROqlKNZJ5
	gh5yBHNNwZ0xAii1yMw24zowcwSg6AEBfmGCf8AqOpit3VB8rG1hCgyqZS6cdm0nURdPiBaSQHC
	s8yDMmV0434Z3OOFOqtWlwVMAZnbiiKxunBJ6qpdyWekkulNEdbutUuYKT8MDWsSN9b0KuGcW8X
	VpkCyTITmqtHHhxQIkj+A90Llh7C5H6yn6G6iOTR0HrGqvEIO8gSsUZMTdKEXN4kZ8cl/RuyvxW
	6HHIhQIRGGEODFIFp20leOP4VHbqTqJQcajBvzGUZL7dPzqfV77O8fHZDBS7+9IFrif0a6imf6g
	kVlkynRZSwo9GZhONz9XNknKlDip+YrVjJUw=
X-Received: by 2002:a05:6512:3a8d:b0:5c1:4bbc:45cf with SMTP id
 2adb3069b0e04-5c3861bb0bfmr3301803e87.48.1796660202657; Mon, 07 Dec 2026
 08:16:42 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
 <20261201165508.39336-5-muchamadcoirulanwar@gmail.com> <axFMTvsIz1CbQJuF@ashevche-desk.local>
In-Reply-To: <axFMTvsIz1CbQJuF@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:16:30 +0700
X-Gm-Features: Aa3M54r-G3qvALLhVH8hVYVpV8fCcimwwR3Jyfv97iKtlSFRB9RFhw6ok8Ezv34
Message-ID: <CAO26r3S2PP1kHS53no18A3vOfBbQ4oVgMUwTqzgDzvi1fUA9uA@mail.gmail.com>
Subject: Re: [RFC PATCH v8 4/4] iio: position: add Rust driver for ams AS5600
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andy, thanks for the review.

On Thu, 3 Dec 2026 at 18:02, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > Suggested-by: Shuai Liu <847807867@qq.com>
> > Link: https://lore.kernel.org/all/tencent_173B7731E90B9624F9F82613DC3031B70907@qq.com/
> > Link: https://lore.kernel.org/all/179286358623.55649.5397316745104390556@linux.dev/
>
> Again, do not put unreferred Link tags.

Sure, I'll fix how I write Link tags in v9.


> > +     tristate "ams AS5600 magnetic rotary position sensor"
>
> Make this line to be the same or very similar to the top comment in the file.
> (or other way around)
>
> > +//! Driver for ams AS5600 12-bit magnetic rotary position sensor.
>
> > +    description: "I2C Driver for ams OSRAM AS5600 Magnetic Rotary Position Sensor",
>
> Same for these.

I'll clean up and align the Kconfig and driver descriptions in
v9.


> > +     depends on IIO=y && I2C=y && RUST
>
> Huh?!

I followed the `i2c.rs` pattern of gating on `=y`, even though `iio.rs`
currently has no non-generic methods that trigger `vmlinux` linkage and
could still work with `=m`.

In v9, I won't force `IIO=y` and will allow modular `IIO` again like in
v6 (while keeping `I2C=y`, since `i2c.rs` still requires it).


> > +     help
> > +       Support for the ams OSRAM AS5600 12-bit magnetic rotary
> > +       position sensor. Provides in_angl_raw (0-4095) and
> > +       in_angl_scale (radians per LSB) via sysfs.
>
> Unneeded details, what we need is something like top level parameters (12-bit,
> for example, that's already mentioned). Sysfs and related Linux kernel pieces
> are usually not being interested to the users here.

Ack, I'll drop the sysfs details and keep the help text focused on the
top-level sensor parameters in v9.


> > +       To compile this driver as a module, choose M here: the
> > +       module will be called as5600.
>
> ...
>
> > +            // Scale factor: radians per LSB = 2*pi / 4096 ~= 0.001533981
> > +            IioChanInfo::Scale => Ok(IioVal::IntPlusNano(0, 1533981)),
>
> Please try to provide calculations based on the proper constants,
> use PI constant (for now open coded) with desired precision and
> shift it right by log2(2048). I believe you want 9-sign (yes,
> 9 in the fraction part) PI == 3141592654 (or ...53 if mentioned
> in the datasheet).

Ack, I'll try using that 9-fractional-digit PI constant (`u32` should be
sufficient for nano precision) in v9.

Thanks,
Coirul
