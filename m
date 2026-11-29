Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795980198;
	b=jyg2Dd1tcc1s0uJd6oIL6G4EBTpd6xHPIkh3vu7CUoye9PvDObnIYB3snugrQALkgmnW
	 2rhh7IWtCCuNM7xxk7M6PUmyHjmBTjZzQATGR4q2GqaJP4/zphNDaWJJ1+K9vCVqkJ7dv
	 8NVGrrO4mM1Spuo5+rnQD8GtKr7NeZEwKxQ9hVxx36cMK2Hw4nfLNkUzJ8fcRH6G+0r4c
	 Pi6aisp3p0+zqJXg0Ha817OjFmKrwUlHKrgudB2YYbSBPfSrbp0cN/SlVxZsS5ijj5Qeu
	 u92D73mEgZ2DE3h70D2L+ZF6oRpv81m0D/zvid2U+qqiUEgDFZGhjGZkfIhWqwqW8kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J/kFtZRnGumH2CbT9nxvLDaU5bqGiwghP0U3TzGendQ=;
	b=AWxZxGIB6CePjWRMgt1KHreW2B5qI6dN9MIpFefzEW+lFXdBEK/INtmUEHj4ZoGEyboL
	 TPkoyukoccttkRLuq+81uO79B/XzylPb6Sd4br6uzLx4Wqj3cPeYBQTAG7hN+kzHJzzPF
	 q/IAgR/uhjUA5QYjIlNoL4jpS4cE5Se0AJcJVKfcKi6S32QeoZ8cIDNvLoeFkS+Ek8adM
	 QflifvCqBNCXpldxlRIDlEiB9Lwi92Rf9CZ7BMG1cIyu9DcsABnA4nv2wSiUG0JTG5kLL
	 QJewmG1rEUexLsIBHpoQUsvzqqCOsOhSc9Vl3PCU8PKqPVvDqbq6oOSQv/6L8GKYZ2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0V5vptA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6940D606A325
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 19:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6940D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0V5vptA
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b360828905so88374747b3.2
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 11:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795980197; cv=none;
        d=google.com; s=arc-20260327;
        b=GmbtLRGF2jlCW7S14lmaxdzrAspfH6xdQif6oVkFL3E9Zt6gFdUPoVFUO9JFk909x9
         AM/edSPwyDMCvN9EVyoG4RIfdU+74DyRsIjIm0xxIRvGztJKUHwlJ27BqGwtZ8h70lRE
         JqBjNAl7w0CdQxKNnaMgPoq5NbNz/bLgc93Fd6GVjQxg0oGyqF9Cd21iFTsb3gn2Lco6
         T/MM9AbPs5UjCuMkzMwG+Zfhzn3twdRqJHKS8YBt7WlONGp4IFqK1lu6N+AdPAqmcFhz
         jB4dJc67awfrKOYsXXfmcP+CVp/Ms2qYwBQ1sqQx8FyiANCauPOCaN2YZEtfADXnkHtt
         sJJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J/kFtZRnGumH2CbT9nxvLDaU5bqGiwghP0U3TzGendQ=;
        fh=ZfqxXZ3QUhEo2KqCwkUN29VBaOOPtsR/srydqDV9YKg=;
        b=B4GfJ1ATHAmQx1vyyxjPul2hwohGH/4rCzzAOfh3KeGFRp+uQ7aTN2lp8d5zDyPB3+
         vn8ShGI7ctir0RiqIAUbMI8LrOHpL2B8F82DrlX9fzXu54oG26Y3JcrncyrELdrEjXcP
         eQEPzdTqxj+CWWRy4GLbFrvTSO+17invzZ45E+3ynOvfSUME/va+Ne2Ppu56iPpZKWPG
         /K1znzeW50ewnYutEodtsL8uhOmfUtCtnV0sPzWhE60jR4Ogij8lh8g4V85oPOUW2aBS
         BVXlqRDYVi/1AyI0fbN8B7Uek9Bm4E51Lnj1UXmm4IDxf7PEwq1aYGnmclO9UJMbWcx2
         K4Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980197; x=1796584997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J/kFtZRnGumH2CbT9nxvLDaU5bqGiwghP0U3TzGendQ=;
        b=n0V5vptAQchMY1zLOgAiXMq+LDQr86w1BTjen3P847J4pzHhrJPlL8bMz8NlIIEMc9
         492YFvstBPSNsU42AzzNcwmEGxDGmIbzA889tlLWPavzWhxyRSisWsmJFL7BjzjtbUqI
         U1mLDMQBuNtaAzENNIEC9hWbFJM93nd2HbHl/YFy5ExyoAEdg7zkaKcuXMUgEMWq1rjA
         Uz7HhO91W0RXfwAkLeETzx+rMpqa3aR2Y8OEgPGK52+1Y9adSukTwsistyw41EdzaBNZ
         0e8Jpbhr4FsX8cSDB8oI64/eXxjqn39/atZZXBEvyAQuCi/GAyYczz9ICKcPy4ouW5/p
         Wq6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980197; x=1796584997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J/kFtZRnGumH2CbT9nxvLDaU5bqGiwghP0U3TzGendQ=;
        b=nf4GuBkBXCOsYXVIrMq795s7xFrPSDvL/reAo4/LQID3W9eDRU9bBkT4DYNwHO3sPZ
         XuCvoCPzXXSk6EMgzMlFxS1y3bef6gZfzZMkn128yD6qayAPrdlm8hE2nZxq5nxO5doE
         t/R2AEQpMagM7HTuUKQyNBPypSQzuY0a8rLQTv7+gyalXoHMDKqMb+5p4KimtMXQ9p0a
         s6LKVOSjHq6Nl71MOJ5SArZ5uHJE849JlwvYuXeqK9jDYMZQCnVDmeRh4lEQHH2Se+SI
         XmN6c1EMgRrnMxlpDyC7BZMPaNoQpr4FpDhbq/Q1VlUCJeg/LMH94xKyMbvbnrT/RXcW
         dHsQ==
X-Forwarded-Encrypted: i=1; AL+hErEtMi8av1F2ZnjlBvFRFmbp3NCxHKRVQIsMAIEwDjTW4u1IpzrJl7QPzA203vgoq3Q0BwXP7IyXBTo=@vger.kernel.org
X-Gm-Message-State: APuU4Z86SGkk1Ygb+yAklp0tDTl06tVvuIaAlcWmjRGX9r15KhjYD8to
	ufLjTExA/4yEXUc9m8U6rR5vTaAkHSMCbdZvzoGOg3sTM1y+Fpnd3yma9ffQfSfpWHecaHLQ7ZT
	NsDU/8Cm4hosQAmmc17hXZSO/tQOE5EklVRtiJvk=
X-Gm-Gg: AZFdTZcWInkKqDKTwJoVhPmuG5Fr6il9p21djlvCGA3xs3Vj4X1epgXaqW32+tWxklg
	rmw0PSlvtDltdDeGm4JleNqW+zGMiekDX3AFyz0SNTIp682NtTzB2mI7BWUMzkJR95CqzD0dQRh
	KA78NplkEDnu8q7ylMKuim71n7iHFfEzEbL04d2cKezdTFFVhdiHYy6AP/4j4qXLRJrg9+WGn1M
	e1cvDNe3lyQAMj6UOJfW67mCKNOeLZlb2poKe80vkyxAXGvz+x4eyDYwqFWSLxbEYAMkuaL10Pa
	DgNfETLz3eKvRT99+t/tJu7vFG/QNJR0zLcyY9ODwz4sF0e9oCXJgWRlZdmYMz6mH4ISI2EPMcH
	evmbjfcyWoYNgbe6VAd6KZ7/SWMAoy4qkl9cQIF05Yc4f3XA+u2xWBCUKmo4OMthG8YOAB2metl
	bbl6fxnnpTcmajXHChE6M7WMeQKKUp9XrhzNupcYVoYM9TYz8=
X-Received: by 2002:a05:690c:300d:b0:8b4:deb1:4aee with SMTP id
 00721157ae682-8b52031b632mr114201967b3.14.1795980197324; Sun, 29 Nov 2026
 11:23:17 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109165805.31160-1-architanant5@gmail.com> <20261115001322.0cc599be@jic23-hlaptop>
In-Reply-To: <20261115001322.0cc599be@jic23-hlaptop>
From: Archit Anant <architanant5@gmail.com>
Date: Mon, 30 Nov 2026 00:53:05 +0530
X-Gm-Features: Aa3M54pdqt5JfRw3vhwHn-KXMz9wLV6W6iOzB5HAe7k73W5ut7QzSpwExr-hoK8
Message-ID: <CADJHxWA-gz0bgvaaUf5-honUN9X27jHk3cC__FEehWJDShS2rg@mail.gmail.com>
Subject: Re: [PATCH v6 06/11] iio: adc: ti-ads1015: Remove ads1015_set_power_state()
To: Jonathan Cameron <jic23@kernel.org>
Cc: dlechner@baylibre.com, andy@kernel.org, nuno.sa@analog.com, 
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, joshua.crofts1@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 15, 2026 at 5:43=E2=80=AFAM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Mon,  9 Nov 2026 22:28:00 +0530
> Archit Anant <architanant5@gmail.com> wrote:
>
> > Remove the unnecessary ads1015_set_power_state() helper and
> > use runtime PM helpers directly at the call sites.
> >
> > Use PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND() to manage the
> > runtime PM reference in __ads1015_read_info_raw(), ensuring
> > it is automatically released on function exit, including
> > error paths.
> >
> > For event configuration and buffer operations, retain
> > explicit reference management as the runtime PM reference
> > must remain held beyond the lifetime of the respective
> > function.
> >
> > Mark the device as last busy before putting it into
> > autosuspend.
>
> Glad you called this out as otherwise I might have not noticed.
> See comment below.  How this works changed a while back.
>
> >
> > Suggested-by: Jonathan Cameron <jic23@kernel.org>
> > Signed-off-by: Archit Anant <architanant5@gmail.com>
>
> >  static int ads1015_buffer_postdisable(struct iio_dev *indio_dev)
> >  {
> > -     return ads1015_set_power_state(iio_priv(indio_dev), false);
> > +     struct ads1015_data *data =3D iio_priv(indio_dev);
> > +     struct device *dev =3D regmap_get_device(data->regmap);
> > +
> > +     pm_runtime_mark_last_busy(dev);
>
> Take a look at what upstream pm_runtime_put_autosuspend() does.

Oh. I see pm_runtime_put_autosuspend() now handles the last access
update itself. I'll get rid of the pm_runtime_mark_last_busy() calls.

>
> > +     pm_runtime_put_autosuspend(dev);
> > +
> > +     return 0;
> >  }
> >
> >  static const struct iio_buffer_setup_ops ads1015_buffer_setup_ops =3D =
{
>


--=20
Sincerely,
Archit Anant
