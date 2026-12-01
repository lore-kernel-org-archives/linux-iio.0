Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144991;
	b=tP0jce2apCYPu2lqg14B4LyRaoWfEJjw70780UPihrha3WZ6YzgRTP8ciRgimO2j5kn4
	 yRJLVgmllUXUy3PEQuUd19BueTd5TDJGMlJM+rbgFZ0qIOREzxw+8gvGI2raon6zA5KpS
	 r4ux/oToKNncjxoQ71aPSpRZwnXwJ6OdEvUo7L7vf0ct6bP1fMW0RcR4+XQ+KTXkCmCyK
	 qqhmavyjiTXAOS8LB02tiwcslBaA6PJm+knJiHR2kdSgGp3VZxkNvxQrild/8x1jd2cuz
	 ZyoY2qlXUdn6WRlD7ybw+nPEmUDnBPyp0svFxtfJL0xwiEb5C0qkrmmp6cwBN7oINvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
	b=UGgLSfoe6i0RdQZeez0SYoPdVaNYtlRRNqYOGHOLLQszZbN5O6W7gCRwrOaBz7M2ZtRN
	 +Rz+lUzyc2Ke0rqVPpPqgeIFgLw2vIG7Y8i6ZELpF3RM03jwZPM8JHmwJSeRvbFiFYXtt
	 W8FoGn1HnFAd3DxljYtCC89tzHJYKMgmAIcZIkk8qGG9vwVa8EWbfQGu56fC1TqPR6m+X
	 rVCeFMXdSNGUnhbXWsKU3b8XGh/aSkyG+Mjt3kKbw6A/JmFwl+SKxqLoS6qjWEG+/dHiX
	 XIq4XQ/KEw5/PmF1zX2JnBrkZ71MeAqKRHT6PjbxaKUMRwqXaiy6a5StxbiikCH4gSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2NoJ2bl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9712606A32C
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 17:09:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9712606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2NoJ2bl
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c335ff461aso2695146e87.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 09:09:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144989; cv=none;
        d=google.com; s=arc-20260327;
        b=mi6EWTb2gMhK0xNx0s9cBLFq4eYo95AwxBYLQAZVQm/8KLGB2HT/F4FKu0QLdKnKJS
         577pAqPg1sH+OzolcQjJZeB12zex6wrkgc13CTfDVisPmZnIWC4EDj7ugbL2Ks7jM+Cb
         RCkKel0lQh2mhQ5I5enTMbSHFM5uaBSay7pQTngVyhxdP1/tPKofupUz+EA0i3TO0A08
         e+QvdhTIHMdFANanHE9HuXLlq10DNd8+ZAEnnW+7bwGl74lYHYgCWKxWVuUO/uNQQ0hO
         n7AWs281H0YWKTvj0eAnHLMPbcMKPGbs/B0V4g3sJlkeu0i4Ll5fBdStsgB8zcHGvCuY
         +zYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        fh=C9Ufr80O7mbS+dmThi6JVoTt6H+EvwVD5ttxnzunhaM=;
        b=sZHbtAkmZY2ttABVFRnS9EA0+oLr+nB+pXwgiSmJqRhS5J2n7d1tB9gw3VbUqqtt9Y
         PNmA7KdLZfdqlbNzAXVkxcmBXmyjWIpnzJDdRxCh5d5Wha4KBBTRLPHSP8jU9H+hDWHc
         UiekISQUTqB+9OXokGOettB0BLflZSfJsOJZzClD90LUgdamOzop4FRNBxFqH/dxKE+N
         PbUjO8tWRQ8TRM620lDNlmA368F6jq7qylgmM1NJcSnXniGQcESTtQwrtRj6v8XsytMJ
         6elkz+xxKKblOHWgv1fihAp3Yf48RGCIqN7l7ahnQuyVAUJeOTn5CTIiLZEcqRO3MoP2
         UuwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144989; x=1796749789; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=V2NoJ2blKFCgnidm1NAmp1qI9vC9ohy+sy8SzCov3aZ0eq44NpOnuclimRUEo/krnU
         oeGrkGIjHc9MRPPwEIsMdCfit/WTaTk8ryuO6Jquwn5scdYK14uWyt4SUecs8yU2NY2e
         yx3PV7fsPr9fyIPcL12XkvwQ07abNA9ppP+/xPli/eWQTShSEGmFewkbFyt7cMIGogtT
         Pc917o2piUoyqPtg5gc0BGPcNQ5xaRk7KVRVkjICHGffkMtmcnbW+p3K404Smqnj6XYM
         9MjW5AOE797f8mDusP99bZRkdGhNCiUS6JWHb7s+5i2GP35A3e8yAI19GUui/EXvT8xN
         ixJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144989; x=1796749789;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ncSIIapfceSvajJH6/9wE7gyTcJL8O97pcQ9FCBxRB8=;
        b=WmCYJ8jccXMhnKp6jAc07y+TIN5XI+N+AyEGk45YjVVsrJ6tXL+IfGbFUExVwuhGil
         xh/ggevrDx5hCPbE1wSn0Jc8LGmTSMauABz/MfTk+d2ltbbNLg+KqlB4iwf1PIaCUuB/
         PjWORbbE1JznF1vjXe7nrt4jKAo1n1qSulFhNCjBoCnjoTlxss9xPoYIBB9bh3HJb0dX
         d85dZj//1dlvHHyUGAyB28X9GqbuCgPLuKnrwmjDRDzqMYhnOK3aLxPhFLPMX2HPJ+Hr
         Hc5yfloSQukd3+8qv5A/7xOHQPt60ZyBW7aagjfhGJC/ypGvSZpbR2HnvoN39cz7RdSS
         bd7Q==
X-Forwarded-Encrypted: i=1; AL+hErHFKk9Xz7IsJ0AVO9u4pdO+XcJKnB/eOEYKBvaiAYOtpb2H2x0aql1PwQ/AaAEQsqIy8UdHXRVUgcw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ssGFNjyRuugdafAiZrecUT4vBYvYMa7pm+2tk5Tvvapa6LOvk
	EedKW+YiZQwzZDrebvxi/TxBoSLxKaxpM7MgQFjOMkW455SrgNmEpGwJhjNSG5kE/2u6GmOxbas
	LJant0VQtMzzB6MspvpMWRf6CMm43/e4=
X-Gm-Gg: AZFdTZcDnQa2RoThW2lyZUyIRPJ2r/2BMm5tJsDPlopMmAIsQCzaVnBa/sxnkFdeuKu
	sAbOIkQd/oGjwYuRJQBBrE23wuRjCyc2YdDnNuhA0HZQ/1UExSfZnaK1KGBxsG2TWXqUO2K8jvJ
	Wk9MoXWaKegb3DASwCD6IEyFfVBzRtihjTztJxizjK+s9O1J+y/XH6A/ae2G7H9nvuQaXXS2VXG
	0O0On4Pq5WfKVRw2YjBS5T4g7hz05oH46IR3F7AxksAAdkj9jsi7IBVI4EgzbwtgW46RNz0Y5dm
	Om9R6hs0/UaAA6Y1iwRPlsBBUW3CeoJ/J1YdU8Co+7XyUWniM4im9yn210k7trHJV7mLFqcmGpM
	pLfP0Yyiu13/3jxBriCv1uVtXwy+RD93FZ8qJ
X-Received: by 2002:a05:6512:3054:b0:5c3:4bd9:3910 with SMTP id
 2adb3069b0e04-5c34bd939c7mr3191831e87.44.1796144988778; Tue, 01 Dec 2026
 09:09:48 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109155743.83740-1-muchamadcoirulanwar@gmail.com> <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
In-Reply-To: <d644f5de-42e4-481e-a2d6-799f5bd1fb3d@kernel.org>
From: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
Date: Wed, 2 Dec 2026 00:09:36 +0700
X-Gm-Features: Aa3M54ou8Jekbr048mk-L1KbZkRTYM1R8WaIZBEMfwKN1Wzl1ieFrKImazr32ek
Message-ID: <CAO26r3TC6E=Fp41r+EkwCdxSj+Hf77Tj0qTOM9Vztg=D4F5Nfw@mail.gmail.com>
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

On Mon, 30 Nov 2026 at 18:42, Joshua Crofts <crofts@kernel.org> wrote:
>
> On 09-Nov-26 16:57, Muchamad Coirul Anwar wrote:
> >  create mode 100644 drivers/iio/position/as5600.rs
> >  create mode 100644 rust/kernel/iio.rs
>
> How about adding entries to MAINTAINERS for the driver and for the abstraction?
> Would be good for you to get Cc'd on Rust related stuff for IIO.

Hi Joshua,

That sounds interesting, and I am available to maintain the Rust IIO
abstractions and the AS5600 driver, though I am not sure where to add
them in MAINTAINERS.

What do the other IIO maintainers think? Maybe they could give some
guidance on whether these entries should go under the existing IIO entry
or a separate [RUST] section, and whether I should list myself as M: or
R:.

I've also Cc'd you on v8.

Thanks,
Coirul

> Kind regards,
> Joshua Crofts
>
