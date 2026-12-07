Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660428;
	b=uUOOTj/IQvVRVEW5t7BYbjPOYU3eHpWCPhZL7EJ/ohS8rYeEP1eJG8LjiSILY5YTRyNM
	 BPAwmZG9KXxMo+LM4CKpFxrbpEdbbXnOlGHUXslbO7asyBb7zcuKcE/muT38CiwL7kwg9
	 LiZOe98ddMXsbSkEeajIlNsVsmEry28JKWDystPkmp4jd9pxxGtF+WlNsUNFZdXlpCVcl
	 pvApozmB71IXzAXDbHX48wBd3ty11lrNDFzdtZ01Dq1nkilVx8b3l4QYl3fCLGKVPHGF3
	 XUnUS726ltHCTUVzVM/aqIeDtF3wKoXUQNiHgi5PeDTDibQVi74pi8rSk2Cy2tVmGqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
	b=ll5TowBeUzvCz4Unh6v83SUzi+2mF24qGO3/++JEXCgY09hfQryIV0WSruZ3Zc84VOeT
	 vrvCqofVu53LncWDS5Sl4ZgKAKm14C3Ck8c9/z2Jq9BCUQRsOn9vKtrPGqm9JeTeN4/or
	 XO+6md36zB6m2XW1nw5HozDwywAhKZN1NTHb3SbBLJDa1v0He63TBr1w3WIFtcYydiuRy
	 F1gzypx9Zh+zCc7nON6fvwCEyU1AO+2C0Npu38OuLszEVzWljOPrC7VCzBiy6ePGiErxf
	 WFG32LKUP58buJzSKlwqq1qpfDhQLf94ipcCXCxo/F8EpjST5qgOjyoMatLdenn0SwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syoUP+w9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F195606A324
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 16:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F195606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=syoUP+w9
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so24930651fa.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 08:20:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660427; cv=none;
        d=google.com; s=arc-20260327;
        b=G37kSHdUbY7vz5KNkfbR4E9LuC5i6LsLMOyIi4KKgbVGR66VdsryUQafQJiLZDN7pv
         BxGd01CX98sRFDV+YRcrWmhqFhGJSvhq7zb1icElyJA9PcNlGoD5MhET/KXB7TF2FxSD
         KKe9SavPcp0OP2TMPruW/8YcoAr6s/VD0f0shFudR82atcsiT6JKXb+cS0ImsEdVG0gA
         GQ7t9kl95IDl6OurOD+AmNAAmCIO7cvxuWP59iLrVNQ3nIr8/mV8rCEZNqb4wLg1tgvl
         b1QIvJOj6Uoz4q29JArYOSWc+T4GWXPFtqCgL3dENwbFURwo67yBPYIF/fNoUsGrknVN
         +INA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        fh=UUy8sJMtbA9W5UrJrjPEPcYCbvBQl55MifVdrNPmBno=;
        b=E5dmBxyFzFjDdAdWV18/0kjI0xNBF/znIUnzFwDJui2gMSK6PMIJQBagKJzTDgiAcr
         tnM69unWPwGCm/rKmlDoGootTpnuEGd+TlUmiZMVvbLHtbZy46dNJKajYk3/kWhLLM6N
         YVID/mFWnZ6TlL+ZUgDC1Vqz00dmxIOUJfuRQT5nZ7h9J56usMt/+XV/LMjciKmfj3Oh
         pyLSit4r/oLuD37hnGQix9JBwjDi7VQ3TzKORZtZMipNzGuZdltik4R9SlV7aAV4vkso
         kpzOWp6QihDuZtgPrpqs88hHbLWtYMmUiGt/lQNeDNIr7+rCH886HItzvsFElxdkKk1f
         EqEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660427; x=1797265227; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=syoUP+w9LxcmNGJwxstv3/vCtQ5mM5UB8XlCURGvvz8Nefq48NiBh5KiKi1Nb0anpI
         1BuqP4wfHOlPWR90mpxgz8hQ51LY2RaQurvsYkvcYAa9aFUrwJPXmm5VPI2s6ZqtDucg
         OBCqUXqLpmqlG6XMPEEGSjlqz2WlxAcmy5NB5RAiymciKvT+63Ab+Eux/eHrPqlX4BOo
         ZPwMkD8o2PZkouzWFfe2GRwMYG7nbzeOef+cQmUuTNeHg5K67+Yg8lf4IZ/W6Oi8S0pg
         Me6Deimgzk+jfD/i+smNomZvhU56QD2f57rI5yuBWKWPr6whZ6FfWr0U6e/z6NvmyxzE
         DGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660427; x=1797265227;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IPGAsqsT0s96t9qobbHARlb9JY+SY2p2sS6v4VjZKXg=;
        b=0uW8gV2A8Uc26w52L0smLHoFpQOqHL3WaMiVNcQCsCLDOlT29j2r2JbijPWE6b7dxC
         1QdZuZE/EVhl1Wq9dkRljey2aW3tlKdxcfD8nEI+s1s+q797WCZBCIzYpwr8UTvgY3Va
         /jxY3NWXBr5T3zEagrK4tDS92qi1XW8SmwgSfjXilneHM7MILeMfjpvDuo6a5W2o7ra8
         1ABixpacpiEphWSFmBjE1p3lmV2DxOeQu2a0o+1RL1iuphFTlXRhnzaKQIeKcf2sAyEh
         qycJB0W4WmFoisKPGl6rLGCWzSJ02VUJVNjAn6cILfEnmNXN7I0TUD1Gl197uxyiUwYg
         qunw==
X-Forwarded-Encrypted: i=1; AL+hErEKSySuB5YqW2ecDKeSg/mc6H5LdJX02AuKns0UhnAbkc39E3XByIl6PAqG2CRAMiGDE453dqOqqRM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaJwB+eCXqp4zAbuwthKRlo7gWEqW+tzHZdldYunyg91vjzLch
	LlW9gGw9SP6UWgPwZ8pXe8cRaY4CgbIiqGvLa2xBL1gS9Y4CLIyWsJdF0jRVUcw7xo89lh+RfR5
	iAb1OL9FNhGDjidmRUlyCG8y7N4I2r8A=
X-Gm-Gg: AZFdTZfUznADHHooS6jL3PyxtiJS4uVQflF4OLIhMot1oXMEWWSfXpfnRJWifZUqGx3
	9/Eb3LYR0SbXrllYC4vBQnIjVdUzoaBdDvZNr9B2LdNIERe2K2YcrRzl5AE6zUXowRVLBgBih97
	iRn590Twrcw7umtpmAhzzeCz31ih/pk26mYUY5NkuYaiT9pHy+PcXTiu8HZxJq0xMTcnkgRImzF
	1tiLBsMUKBzSIasU8yCPJL67rL2D4+2afv+oIAVTK3nVeeN4ccIeJgSBshAiQA6UUo5R52IVyt+
	srRxrA224k2MSn2Ce70kEJ3HW/kuVmnIOVTmqwVRvn/SgR9NgufFQoV4YGSUelsLw1BBnl3jEtK
	7vrdSehzUu0GDokH9SEGrcptSPSs9PjY9PwQ=
X-Received: by 2002:a05:651c:1994:b0:3ae:6302:e232 with SMTP id
 38308e7fff4ca-3b004046949mr23904111fa.1.1796660426626; Mon, 07 Dec 2026
 08:20:26 -0800 (PST)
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
 <20261201165508.39336-4-muchamadcoirulanwar@gmail.com> <axFKLYzOloxb9FOO@ashevche-desk.local>
In-Reply-To: <axFKLYzOloxb9FOO@ashevche-desk.local>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:20:14 +0700
X-Gm-Features: Aa3M54p8GlABBGYsQCcylFNNlt_iEkZ7YFapNg3lBzYboS218gUzpiVh_c4hlCI
Message-ID: <CAO26r3T4n2gEB0o3du4rpD8f=PXQOhU=SQmXEGgMeTRPA_C6uw@mail.gmail.com>
Subject: Re: [RFC PATCH v8 3/4] rust: add minimal IIO subsystem abstractions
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

On Thu, 3 Dec 2026 at 17:53, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> > --- a/rust/bindings/bindings_helper.h
> > +++ b/rust/bindings/bindings_helper.h
> > @@ -64,6 +64,8 @@
> >  #include <linux/fwctl.h>
> >  #include <linux/fs.h>
> >  #include <linux/i2c.h>
>
> > +#include <linux/iio/iio.h>
>
> > +#include <linux/iio/types.h>
>
> No need, this is separated header, but it's rarely needed standalone. iio.h
> guarantees that it will provide necessary types.


Ack, I'll drop <linux/iio/types.h> from bindings_helper.h in v9.

> >  #include <linux/interrupt.h>
> >  #include <linux/io-pgtable.h>
> >  #include <linux/ioport.h>
>
> I would like somebody to revisit this rather cumbersome list of headers here
> and try to balance them for not including implied ones (yes, this is more
> a guesswork, but feel free to Cc Joshua Crofts and me on the discussion mail
> you can start with this matter).

Noted. Revisiting this carefully would take separate time, as telling
guaranteed contracts apart from accidental includes looks tricky.


> With Best Regards,
> Andy Shevchenko
>

Thanks,
Coirul
