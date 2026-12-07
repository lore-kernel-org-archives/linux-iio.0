Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660941;
	b=H062OBkZ3YyEi3s9bkyqL3ugEL6QTZOZzZj9L+dKCk0nZR7bRKFAAW2rjENjqgsrcJ/t
	 rdF67LiWyy50jIryqDjgI+AZi9yVh19gitYC65t7ppdRxt4ZnWdzArv9gbI5QdIv6g5gb
	 mk/JAjyZV0rOmn5qnu/x2ZksJLjFKUWnKSm0sYneJNWI62ZFvwKjLulqofJlWy7Zj5how
	 9O1ynbaSF+2MV6HH7M/bcm2uapHlM/6RLCpmybyesxQpdfmV+OAjr6dlXh9xywgXhdht1
	 Uv+Yy2EeTaDkGrARsDH8U+UoxkSpkn6KjltKQXHKO13JSNadJEi2Uu1dLw+aLoOj3yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
	b=vbu2ch2f/6W61uSn/SiCpb3OR6zxADVUG9WSFZW0PdpDXBjBGUDhEQBsZpIC5AegkYwt
	 ns1Yb6JhutDdm5x1NrfycGgFCseBVdIjbZvE9jNAZZrt5fAlph/zzKM7uZjK7R2kKfD15
	 c1WJLDImVrkPBFAeGULDeXilmjV9aL2EjEiR6p9vYbJdQLsf97dWr/0IJDfruIMLrZMDa
	 scAYH+hU9ILXXZP0XvISy3ymb7CE31kF0A/9v2CpKIdTcPDLkwVnlYpetnYjM01n8QbJ+
	 9IE4vha7vZ8wlGvGCa2DpUA9hlrGqA5jXb4WICaJC6eZtxVsoYf5sVHC9D26Pl7Lrpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzEGMEUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F72606A337
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 16:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F72606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzEGMEUO
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b01cbdd3c5so13726451fa.2
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 08:29:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660939; cv=none;
        d=google.com; s=arc-20260327;
        b=oWOSyz5KKwhGXhq3ZoyVkyt0ATMH8YenHXjTT28D4bwvkt/uYY1jzGXfusintLEr0/
         ki+PCPZZJYd/MotdzX88YvHCoqVyFX7UfS9oVrIQFQoCi5Q63mvPANyepxM5BtZOonZF
         HtHx8Casg54n5mRF3yVHMMkKnWTyuR+qJtbmFBzWjo0smHoAVo4XnmWXjGUxI1bcqIjc
         6twBbHIryk8VC9P01XcuE5Pl5/8TQ60QM+txAkTdsBwC3grfzZOcggCcL3NVQKTuYXye
         PUAKaDOq9/fAPSZNEgh5D4qlz3obfT9j2gshkLhLwRLRHjpxk8To4cCBewCsnvtjMdj4
         1Apg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        fh=kYdM4Ofz7TxnoRLHj0qqcxMCDmQjw69pVntWNH7F6rA=;
        b=OjcVaMLN9R353q0J9ICB5EHiZRrrAs+HDbODvvIR7CIJORpb+Knm+bsxULhtU8rpAJ
         Dqsg+Dv0wyJycK0ChqHNu64057z8Zd7qiJIEYeMHQX4Y+nCj62gJOfgzlOLO61PMAagv
         sB3ecdGWG9p2LdztdHpXdwICXSvi1oaCVK59kMPOitI2oNYKZIGJx353gBVlDy+H3LBg
         6WS/qhRdRxjmIG6poh+V6sk4xlM/rEMiROZsfQ4eInjnGKye758tWw/cDYUDeRuILALV
         vP7qNtfCwEGpl+me2nMzjaIc07CHNZF8k3rbXR4k/M9bwwNGLJv5sxkVw4cM/xWngUhm
         45UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660939; x=1797265739; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=ZzEGMEUOXlB2o8q/dCEMv0x7nL5JrNuvTWBNRhxdkz+PQmcwa/IGOi3qW6GNT61Xc/
         CDH/14BJKYkhY5+noCR9d3EYN+IqztY3dnjhrhuiE5OwXbaiHs0qX5CChQiMUop5h0lL
         71BwypRvYurcuHVj1j51pyRA72/FvUsV6rLy857UIkfFE3Q9EYs7+Vp5kKWtqi6awC2o
         eDokRndDFRH3X9SpUQSJENdH8tkpdHYr8+sU1qW17B1+3rQr/dwzTGP9G8iJxZfNQXC6
         xrx1lj+Ci+hixo+oHTRzy13b7pXOR7oBSNMUYCRLZkeRvIeZuqlIkG1TMvx2fCGyGJEf
         zRVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660939; x=1797265739;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gk5o/OYa83FvDMNgG7T1Xd9Hc11gWrh1+NIpfqXg5co=;
        b=GrPzGjPboiQLke3Z3ET0gaMxAUNwWgGxqJVuVKP8ACRvS7fZXckQ/Lf33/byUjAgdA
         ed1o8jkgNVd58fstp+72eSqiTu12GTl8AOEpGP18TTknK7fVOJ3fqGqto7XnBz+PIVa+
         gqEQQxmAzVw+m63nvHHb4hpudUcLbHQ0qiPlidLV4iZVY+RpZ1h60Aa7sOCZJwPTxiyY
         YJaaBkCVgbhHOMoAqY4BdRuJnpnSkaoaXlmD/BfqMeG9i3hZgPtBZ8wyo1x6K/KcMh3b
         tU1lG+jTwObWDjCi7rM88d+qOxqmX1icBGiWJGbLBeRKlW7Gx8nLAum5u5Mtpvq2irSh
         vUag==
X-Forwarded-Encrypted: i=1; AL+hErHU7DhM8HMhTGHoJX3sR6Mjm7wI0ecxrq80py+4rGplBojQz6/vfL06dZ5K8McuFSmUNWX5KJ3okwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+YdWYb7lEVFCNmGwnhnxAldEFsTQt78v+V4e/0qYd+U4P9sCa
	rG5gkTsIAnKf63Pf3Tjdl0Xx3AzFblw2aIGbWb1gsKWzotH+P37PmoEgUSJUiI57KfnlP8l3b1k
	ouSbol6ar6i9DQQGByhXZVR/ZEmf6gxk=
X-Gm-Gg: AZFdTZc3q8nvjAgzQ6pJUVxcq3NI7x3HG30RYxGEFa43SAQHJwFUUgSwN5DLkMlUzbI
	pK0Kqet6G5XDWXqyNccuj7MtC1ZGTqpwrbU+NkqSviTa1kyBCBVSF9iPdCb27WuWjDjhr3iMXm3
	GQtHXM7xNFjyTrN7ajPeQfuAOPFHMxXzAB0K/o4CdPAoYiMWs0ysUBaDJbqz/CHWF71awe+MpTp
	vK++qR099B+21gy96d4qw4g9pmZvkvSO87m+pvHAmp+FCtFi/igyo5gMl9q8CbshUzHQLFhxrOL
	gUw4zg0YJEeWvm0UqhdVRB+0v08pGo5FB1SEdRSnOw3bePr85Cl/ikxMs79yMYvpfJIng5LA8uf
	LfWngbw3ntz3tmpDm4F1FWjNSzwGQHbE+z1U=
X-Received: by 2002:a05:651c:a152:b0:3a8:380c:9fb6 with SMTP id
 38308e7fff4ca-3b0044f8906mr25296781fa.28.1796660939263; Mon, 07 Dec 2026
 08:28:59 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com>
 <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org> <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
 <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
In-Reply-To: <877eb91f-6116-4c25-b61b-5896e892b445@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Mon, 7 Dec 2026 23:28:47 +0700
X-Gm-Features: Aa3M54rk71W5JCA260aeQiQBd1oEeQKC9kEvUM7WWvgXlFOMagI6YqIiY_qth-s
Message-ID: <CAO26r3R2NtHBcc-m42XLvhxucXufDne=hd1mS_b8wNbh-=6+UQ@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Joshua Crofts <crofts@kernel.org>
Cc: Jonathan Cameron <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Alice Ryhl <aliceryhl@google.com>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Mark Brown <broonie@kernel.org>, 
	Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, linux-iio@vger.kernel.org, 
	linux-i2c@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 17:01, Joshua Crofts <crofts@kernel.org> wrote:
> >> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> >> Would be good for you to get Cc'd on Rust related stuff for IIO.
> >
> > Hi Joshua,
> >
> > That sounds interesting, and I am available to maintain the Rust IIO
> > abstractions and the AS5600 driver, though I am not sure where to add
> > them in MAINTAINERS.
> >
> > What do the other IIO maintainers think? Maybe they could give some
> > guidance on whether these entries should go under the existing IIO entry
> > or a separate [RUST] section, and whether I should list myself as M: or
> > R:.
>
> For the bindings and Rust drivers I'd do something like (only a suggestion):
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 02015eaec312..9f4f09dff554 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12983,6 +12983,12 @@ S:     Maintained
>  F:     Documentation/devicetree/bindings/iio/multiplexer/io-channel-mux.yaml
>  F:     drivers/iio/multiplexer/iio-mux.c
>
> +IIO RUST SUPPORT
> +M:     Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
> +S:     Maintained
> +F:     drivers/iio/*/*.rs
> +F:     rust/kernel/iio.rs
> +
>  IIO SCMI BASED DRIVER
>  M:     Jyoti Bhayana <jbhayana@google.com>
>  L:     linux-iio@vger.kernel.org
> @@ -13007,6 +13013,7 @@ F:      drivers/iio/
>  F:     drivers/staging/iio/
>  F:     include/dt-bindings/iio/
>  F:     include/linux/iio/
> +F:     rust/kernel/iio.rs
>  F:     tools/iio/
>
> Shame I don't know Rust, I'd offer to help with maintaining/reviewing this!


Thank you for your trust.
It is an honor for me, and also a great responsibility.
I'll update MAINTAINERS in v9.

Cheers,
Coirul

> Kind regards,
> Joshua Crofts
