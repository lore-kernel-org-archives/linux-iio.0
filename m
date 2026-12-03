Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299290;
	b=rBE9psQtPiRuz+JK1S3hJS2PXaT0zO3A6cFoSNYlUxalbFMg1KVjZpJg79MYFdD1nnRB
	 2x3oIVU9n6aIF8reQdQx4KNgWJX23WdntAa6FYcY40ktyqwf1keFLeTlRUlsJmZ5T5Uga
	 kMMlshrmCew3zD4nogs00OmGryAywaxqphu2mfnoEBcleurhHA/wz6fyfa2ajb/5hJ8qH
	 zo9gufqGsFxP3dRsBtfCEzwJUQpxT3yVhFyPD9zafOwrGCKZv2s+7T6sbsyU75yLxMzgI
	 3LduT+t++JBMuYkuSkrtQwKHjRxM8IdHxipvp9RtQCKz+ZV+pS/mxVaYECe5+WjkPVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
	b=qTIZ7X4UIlInIu1N+wSSHj3meGo2tWt5d/vlCx5nH3QndzIv11P+jQyCfg5yN0dCyyA7
	 w3cuGdZPIa2mmREszaGVU3bzODvm9VGBA5WdpunrODMgzHGpP3Ph+KqGn44JL8eYY9Yhz
	 qZNSYOGo6gVEj9e4vQSXKPBl5Ml+XvSz8htqFS71st4stTqV7l5rzAx9Q1RcTKG/qU30b
	 K8QoWzk/SVQ08hKVS5c9qelBZjVnU0bMadYl0aei9xOBo7fV8/TEaniiMfaiq6Pypr3N+
	 U63aCPuq4YR7D2sgmICdsOj5fKeILFQJOrwhy9lErZFhNTMP+0rvUuSJKFRKdwbEnJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXKEAeXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4140606A32F
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 12:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4140606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dXKEAeXy
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3aff9070f0dso193941fa.2
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 04:01:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299288; cv=none;
        d=google.com; s=arc-20260327;
        b=MAMW85+FcJKljhz/8HA2nKig1kdH+ZRy3KXlKp1nDPOidQpr0vu/xVf/WBd4DhGtjT
         t5LMft8uwJBt5QhJcJNYLsQFv2BG43aJGW5+GDCPOzK7sFMRpj2z/qmrG41RixH0bzwu
         jT+Np0tk3IB1K/c2OqiXRu7x2IXPCdrHO+jZu++09rDSoioTG1hGXBLoV9ARSuX8GHyC
         MrPNeCo/PjiGcK2uFuQ/mNDtPg9KYy3skjIfrKDOVL4UW7k8/dM6bsLhz00QctE5RoJb
         t0KUOLAMPlePVyGpv7Dq5EMMa00WWJnbP1b3Eklx3YA3sLSWYIiPHJkI2vR5NR2ntiAQ
         uHzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        fh=npcFTs01IFQfXgJN3EKQuCecso3QsVYfpGs1TGOfFHg=;
        b=YPeVu/+w6QzGW4F6EEg7CknhRdIGMOfBo/FRRsVAHJmX82PGlSk2n3zelrifOskdcI
         1iJmHXXTHNh8d25OktebgPGojA4qn4cG5g5bvv5C4RSdF8J2G4Ggsr298yAQO9F0gfWY
         0zBFz3wkZ9mP3ClI84HiuK/tatLiH4lYr8q8CmVVcnIF3J023VpN6J/2aEV9Kt8+Kvpq
         WPKpjddV/pVkD8KpsWwiaxkCPKGlerxIkBflvSKwOssIuU4tHngXHsi8eIJ49VcO1hOa
         A8EolHRgPC/+IAkBpvJgnLmYr/V9U7NQLVpvIqfXdkZMWQtYsyDskGTWn+/znCUcJZ9h
         lREQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299288; x=1796904088; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=dXKEAeXy9hb3BAN+zCHC1L5s02KaVRiNhfJq5phN9IDQoGrg8BvQMlJ4ShoFcOrJzz
         J6M0X2cSx9QPdHwEusSGbMZATmrdFs4hos9qb3gmelIRAtJKrP1DkRmInELYI49EaTu2
         7T1DD3miYwOakVNzAGNU9i2DhoHr3ja5Efs0F2pEvhw53y60Y6N+tzHnmBzh+sDmeX3C
         EDH5qs1ivNLlbAdSA9lKZoHWKzQIffvJQFdBhYwR34yWEOZ+RiZERFsHbAPWNNPD2iWi
         UKCGewhIzTu/tVZ+1dDjGvPfoZEEl0l1dLMXrGq4tbaBh5nbZEqHPogfOGaA5kGUD/l9
         HMmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299288; x=1796904088;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=odP0+AFfVMk5ZNc14iNrAUVSLJ5NSi15a91F3X7Ek/I=;
        b=RQ3wMrUXWuMU4CgqHiJxAjUZBMNV21hohPEUzgc4KjV9hT07xmIgezr3KweeYn8Kjp
         UorbbGTXj8ji/nsJqqgvZMXsufe/073GiD0iMbyHA4YOxxcv7ok1YudZE1k6alEzlkxG
         qM/ptbfVIQ8Tq7yi6u2VS1W9Eh/c8wthRieGiDw3tW5Vsfew0Jm/wjEiSl3zvnPZkhOD
         5Yr/uE5Xb4pbtsyikMcPJ4/ZE/xGbOlNnO7MV68zK8FIFEWJEPdaXmY/fcPkGL0ZhkSa
         QgUokJUadHBn4Puh28GffsYcz+IslikPXNFPE1gE856RsCLChE0Q6bRwdIYcVRs423aD
         GMFA==
X-Forwarded-Encrypted: i=1; AL+hErHSAxxsBMCjEX5Xyw+U3bpszv/KhP05BBilaOemOi2ZiI6KcqrdGCuJDvO/L8LMFQeUQqtujrDmiOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mONYfLl/0YBcM+L/hv8f9xVgs0JsidONfa1IxmOC78ZB27LiJ
	1lqBE3zHCG9xBT2khR3GlmPnxJI9ikt6yzVbcf5IO25gl56VXHeMoOnNmgcTX8tynpwrnbwnzBT
	vU7AxCjccxnEA2PEEgyIslZF4ctqlz8Q=
X-Gm-Gg: AZFdTZdJ5BkN7hvPvoeRMBQ1ZaSAIVoASDGDeeTYO58aZ0lCoCfRjOZu9avYL2W9wkf
	EJbB1SQRExQmeMN54Zo4OooU0QFPUk55nLM6hrJJadUwBSRIiHaIwFOyLYThxUnlFDO92YfPDIm
	JKraBRY/g70vfYjbjAKiP+WPR7dApzkuwa7kZaiNhH+FdGSDpRhIPbkGmb7bwgInXdcPq4IaHP8
	EjrZqAbZtgCNYTFKB2CfCIUznN+Cam7p4OhFEkvODmH9iGCx9sVwLvNFSCOgLtN14RNz6Awq2yR
	MwA6FYdaJthimp2cCOLlwDSszspXi7Mpnsyupxt85phwnuV9Ew61UkBbXGH2nZ7MCySE2y+7mFR
	SuR+yLeT3lQA73TgMCj6Sg2VXBKUnC0lSIm9pYcSwnGWuqaPQrpTicFa/5OVn0R2gwc00SJOKY8
	J+PTaJm6zIa1D3/ANkk9pcDtqLDtl16JaLBKtBSiauPVnfjqdRXzjLqc0Gi7dByhMwlGk4xFV07
	rFxWfby2fF4Xc8zR5GLZcjfiGt3Gj2aKZhbE0mYJlf8kyS9jMjhXeSJb4J+NRiMlEmUf0VA/ZbW
	FcbaTRQn4ewWghgP4Sw=
X-Received: by 2002:ac2:51cf:0:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c37afa9cd9mr631991e87.2.1796299287666; Thu, 03 Dec 2026
 04:01:27 -0800 (PST)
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
 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com> <axFJKXaMzzkLcdXv@ashevche-desk.local>
 <CANiq72kgrHE1v62+Oh7=Eja67+sbpTnT83zQPey6x5UY5xmS5Q@mail.gmail.com> <axFUz_LkQH-VHc8N@ashevche-desk.local>
In-Reply-To: <axFUz_LkQH-VHc8N@ashevche-desk.local>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 13:01:13 +0100
X-Gm-Features: Aa3M54p1o2XI7CtpM4yrIGw5XrbZ9R1HK51Oaht-zslwxQ2Q7ZsZAwMRpqD8E3M
Message-ID: <CANiq72kCGQvmjEBu9E9rF4FeT3n9n=5JwOAMD6XVDEYGyXNMfw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Alice Ryhl <aliceryhl@google.com>, 
	Mark Brown <broonie@kernel.org>, Joshua Crofts <crofts@kernel.org>, 
	Markus Probst <markus.probst@posteo.de>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:39=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
>
> IIRC Linus T. is grumpy about unreferred links (links that are need to be
> clicked and time potentially wasted to understand why the commit message
> contains them).

I didn't understand Linus' emails back then to say we shouldn't have
unreferred links at all anymore and thus to have to put extra
sentences in the commit. From what I recall, it was about having Links
that do not add information (in particular about the msgid ones
because they could be located in other ways), and the one here in the
patch does add context.

In any case, it is not really unreferred here -- if I see Link after
Suggested-by, then I usually understand it is the Link to the
suggestion, just like a Link after Reported-by is about the report.
But, yeah, the order should be swapped.

And, of course, links should be referred when possible, i.e. I am not
saying we shouldn't add references like [1] -- I try to do that all
the time, but I don't see why we would want to add sentences to many
commits just to re-state what the tags already say...

> Yes, it can, but there is an assumption that any Suggested-by has to be
> accompanied with Acked-by (or Reviewed-by) the person who suggested somet=
hing.

Not that I am aware of, i.e. someone can suggest something, and then
someone else implement it, and then a maintainer applies it.

Cheers,
Miguel
