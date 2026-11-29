Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795966814;
	b=c6xrjvekdg9CT9ugxmHfO1vx3/cI2ka7Jk6G6J+52Pr4tRPxaZbCoiKgA0Je2/uVI+Ox
	 FDpTIl5/dVkxXuxlTVCn4EdK9AhDTFYFdQEIooTZ4Qi+dBz9qmUSJ+nQNgEitCq/QjdOk
	 3opAuo/nRcbjmtGdqoQQea0yAiVeOqvy3w7uP3LqBE3AxGVY6RT6gEW5EQyKMP+15MYcf
	 SzICIy4XS2uwrHDPv+Yh2k07FA9kWNbRU3ySjZXLowFd3a4fKoj1TpKduwRWUoO6UY5DL
	 9yh37LSx5SEkyAr4F/VDCfMyhC5sB9VDqeDVJqbIqTEVtZ4YrJ2KSS75RvtRgpgr3fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
	b=coCEi9xh+/cRi1Pln5aMDwzBLt5e8XpuvC665igx6w3nTuMl4RSou7imf0Z+hhk8bwDf
	 zhW6H8rqobDwuIZcwHUhGWNYkdiq/Gg2pkPee/W5Z2oi45/0C9h2WyoAjRPh16DprU6Oj
	 NU61l7TOr51snHzuCC/Z8EFHikkvxk6au45W7sk+M0KFLw14Ib6dQu8gD8lI7ZbY6qLgy
	 lfR/98R6Hqqe1/Spa46n6ocnf6Fj2CG0ocyuP2xOYq70CgpcaqohShjASkUBm1TLGCy2A
	 1Wj31YM4CaDpJDGv17ikmU5zL2n9r+yavi4odQFo71UTgmyRM6YFIe1GWFYqw+S9YKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU5dOGzd;
	arc=fail smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B435606A325
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 15:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B435606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CU5dOGzd
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c10dc41270so9977982e87.2
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 07:40:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795966812; cv=none;
        d=google.com; s=arc-20260327;
        b=Mv1Sqd2WKtpml8vkrmg3mAvC5LYiUCPqOMCz1qbAa5Oeb0PYW0IdBm64ckgIYf7K+i
         BiiH1CGrx+TCQ4AjVnLXx6A6Kcyrha4r9iptp3d27OzSjEtQfDtDswih7TLOJ/aDPX90
         vqpJ0Ukbns4Ae8pGkQBMRmsH1bYPzULofpS/4maFztYSxbGWX/LdLriSW8AhftgKOwsi
         VdSjh/y6g0O/mZGaMFO8ps+1s1UECK3pkF0NMuZbcKdOR51gfpajt69FJz5KWSseV8AE
         hG2+oEzGEw9xfypBBmXoVFE3sRKv218cPxV+l0/khGgWve1zLgPo6DLnU5UKDVqTstJn
         npow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        fh=yu01duCjaz7Fpq6+BPsULWPfSMPOCuvBbXmXaZlhBnM=;
        b=loXbaSPIFB4y1RcaPqJUjtmhW3WRxE6g4j0Zl28Dd0Ry3q6halmmu5Qtri53oW40CJ
         rHFTjp6bg6SbrYvPXtS5W977tL2EpNAI628xMqIqePms3WvzVWPxi5nstVgF4cYGzYX0
         /ZoIZIp90yP1Gh/LI0vuME65kKr6oLmu8GUcMr0TctsrA2g7PV14tc+nU1fsDu8jY4ui
         uo3zjnX3axDmLAjxST0l4HKmRCHdir9VRa8GxTknx8KOOoqIcNF56uRboF74l8bAojag
         I7iO93zXQzUunJR0VXNF0f344i3IhoiL24WWIBGo7pX95ywlswNoOIIZPWQXsrwXm0A+
         NmRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966812; x=1796571612; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=CU5dOGzdBPToouiizxd3KxiULsa4i/8yxQwkJaa5puATr1x/GlfFVxUz81txlcSWeB
         5GvG642wx7xQHry06SZL+chd7CKXHjtDz4BQTU5sGIVjKXHAXIqw/Njnjlgy9+icoSHm
         TijUCbkJjcKl4I65QWeQ5EjuGPN94fklNFsFn7o35DAkUyL79coux+t7X2EnNQv71h6A
         ntkPW/h6weOWF4RUc7pWYB/Vg3N4wYGKFvkhusx8MZg8Ct5ooHyBc4x0V30MPAbU5XKt
         EYN1aZAICcThezDBaXPPnf0meX7deqFO61gW7BnsWX1oPdrmKtAFH2O5GtsmZNLhkUaw
         6Zxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966812; x=1796571612;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jPZunMo0SP7I9p6kc+2wfGYWLZkvykWoGV9vvG+pKhI=;
        b=Rz20yJjUAZIbj9V4f4VN07PSSBuUr3RGtiYkWJONswY2Kc8gbOUvLzqBDZyioz1tjY
         zcmfDae3URztvT1+8wmj76yEHQojAH4/8BHO9ZfIqNys2ik9vwGFDJqT5qG1ELQzNJG4
         pYBlu4tb5f5+UuJSQmD53ZEa5fZbalbgGqEGOJ8NdXcwuoU7sfh9PYi8NToW3t9f+q4b
         NvnoUUttVKNXLHuLSNg6ZwxC+n8zxH1aEO5FU10sdUdh5aBdL9EOFXA6wA5vuQZKA5j1
         aP+lYy9e2QAxKaqw8/5MtI2v0ZnUuO6Kp29nXUj2GCZCXEO/9PS1kTAMZ8DmYUZ/OsvG
         JgJQ==
X-Forwarded-Encrypted: i=1; AL+hErGuPkuTCmtwXlPnVrBq7kMQqnR8brm5W+i5Tm7tXHlAz1ETABZJ+MNAWrI6QFnAsHVjVXsRMBqZpnI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MP64zE988Ob8hK/DRE3pU6L/AV9n3fHn8eVfz7dHpDin4YsdU
	M9Dit4ljRG6vBKEr1JwkWJYJteG5m9kJ6U16No2TjmJRaY1NOntpQ4q1vLyIUvONNXyHsIu2Cqv
	0OcSLcQnMr48pNiF6T1dBREAzWiEyjVw=
X-Gm-Gg: AZFdTZd6/jkNyaFLXtNKorPZJYqj7SED5CC66FU72h27LuO0g7SQoziCULFM8lgSLMH
	CcXx/LRIaw/5poZ/t7l83FbVircO5ulsv49MXRaWE6RHU0ySIYQYQhGu8R48XXMx58fOrmelTsO
	IBmUhsaBgXQR483RBHDb1mKRsCKgPkFzllk6ENixHO+bKO4DiHdFiQDW3sjIZ5HXvwTbPm3FMA7
	FrD7G7HzyT1PHVYkYU+bcVhwqfg3iJIQMlE6vjfzD8SHhG1SMyMzViIL4GzvdCLM+ET66wRaLu/
	WRbCu6tO8FYOboagIJGt5GuDAK9lKpJ/YSx4/lo+nwC8wXfVMXZxPCAfgcCJCPtko9D5vUjYa49
	YkUcI5cimBpwQHuAJuRImVyojQBTiEjRyXlqfh18=
X-Received: by 2002:a05:6512:3da5:b0:5ba:3fbc:272d with SMTP id
 2adb3069b0e04-5c1bc7d651fmr8765916e87.33.1795966811993; Sun, 29 Nov 2026
 07:40:11 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <20261128235858.39e8e5f6@jic23-hlaptop>
In-Reply-To: <20261128235858.39e8e5f6@jic23-hlaptop>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Sun, 29 Nov 2026 22:40:00 +0700
X-Gm-Features: Aa3M54pzSeN5nM5KeBLPKa-AMsmJPMHC_gN7W7JI7OUfQLL7k80ZVyN7LKllOYw
Message-ID: <CAO26r3T-2uY8QoxucKTPaFz75-Un1968+QR66zGZCXsOcfYDxg@mail.gmail.com>
Subject: Re: [RFC PATCH v7 0/4] iio: position: add Rust driver for ams AS5600
To: Jonathan Cameron <jic23@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Igor Korotin <igor.korotin@linux.dev>, 
	Danilo Krummrich <dakr@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Alice Ryhl <aliceryhl@google.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Mark Brown <broonie@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, Shuai Liu <847807867@qq.com>, 
	linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 06:59, Jonathan Cameron <jic23@kernel.org> wrote:
>
> > This series adds a Rust driver for the ams AS5600 12-bit magnetic rotary
> > position sensor. It also adds fallible I/O, SMBus access, and the IIO
> > abstractions needed by the driver. The driver exposes raw angle and scale
> > through IIO sysfs.
> >
> > Feedback on the I2C and IIO lifetimes, locking, and device teardown would
> > be appreciated.
> >
> > The Region-based view models byte-addressed registers and is not a
> > general model for command-indexed 16-bit registers. The standalone
> > word-read helpers accept any SMBus command byte.
> >
> > The current interface is intentionally limited while a Rust regmap
> > abstraction is unavailable. Feedback on whether this is an appropriate
> > interim approach, or whether the work should wait for regmap, would be
> > appreciated.
>
> Do we have any like timescale on regmap support?
>
> Long term I think things should go that way simply to avoid duplication.
> Given the rust bindings we have here are very strongly assuming a register
> interface regmap should in most cases probably replaces these.
>
> The irony is that I'd be much happier seeing an i2c only binding if it
> was for the many i2c devices that don't present a simple register interface.
>
> Note though that this stuff is effectively internal to the kernel so
> I wouldn't mind going forward with I2C register interface now and
> then flipping over to regmap and deprecating the I2C register interface
> later.
>

Hi Jonathan,

Thanks for allowing the interim I2C register interface for now. I agree
that regmap is the right direction long term, and I'm happy to migrate
AS5600 once Rust regmap support is available. I'll link this discussion
in the v8 cover letter as well.

Thanks,
Coirul

> Jonathan
